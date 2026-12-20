import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part30

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem theExactTriplingSecondWidthDeterminesItsWholeThirdWidth (_v1_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_secondWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    _v3_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor))) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor)) (fun
    (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) _v5_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)) (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v6_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) _v7_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v8_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) _v9_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v10_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (fun
    (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor
    _v3_shortSecondLength _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength))) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) _v12_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v13_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_shortSecondLength _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength))) (fun (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v14_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v15_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) _v3_shortSecondLength) (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v16_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) _v3_shortSecondLength) (fun
    (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) _v3_shortSecondLength))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_shortSecondLength
    _v1_firstPredecessor _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (fun
    (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) _v3_shortSecondLength)
    _v18_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_rewriteNatural
    _v3_shortSecondLength))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_shortSecondLength _v1_firstPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor
    _v3_shortSecondLength _v3_shortSecondLength)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v20_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    _v21_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_shortSecondLength _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    _v23_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_shortSecondLength _v1_firstPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v25_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    _v3_shortSecondLength)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)))) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    _v3_shortSecondLength)) _v26_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (fun
    (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v27_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    _v28_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v29_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor _v3_shortSecondLength _v3_shortSecondLength))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength))) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v30_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun
    (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength))) _v31_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v32_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v3_shortSecondLength _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)) (fun (_v33_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    _v33_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v1_firstPredecessor) (fun (_v34_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength _v3_shortSecondLength)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_shortSecondLength _v1_firstPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_firstPredecessor _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength _v3_shortSecondLength))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v35_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) _v4_secondWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_firstPredecessor
    _v2_longSecondPredecessor))

opaque eachTriplingSectorHasItsExactThirdAxisAddress (_v1_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_longSecondPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shortSecondLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor))) (_v5_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v5_sector))) : (PSigma (fun
    (_v7_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_longSecondPredecessor)))) => (PSigma (fun
    (_v8_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_longSecondPredecessor)) _v7_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) _v7_axisCoordinate))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_longSecondPredecessor)) _v7_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v5_sector _v6_localCoordinate)))))) :=
  (PSigma.mk (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate)))) (PSigma.mk (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))))) _v9_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))))) _v10_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) _v11_rewriteNatural (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) _v11_rewriteNatural)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v5_sector
    _v6_localCoordinate))) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))) rfl)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector) (PSigma.fst (PSigma.snd
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_longSecondPredecessor)) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v2_longSecondPredecessor))
    (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor _v2_longSecondPredecessor _v3_shortSecondLength
    _v4_actualLongWidth) (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v5_sector
    _v6_localCoordinate))))) _v12_rewriteNatural)) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v2_longSecondPredecessor)) (theExactTriplingSecondWidthDeterminesItsWholeThirdWidth _v1_firstPredecessor
    _v2_longSecondPredecessor _v3_shortSecondLength _v4_actualLongWidth) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))
    (theRawTriplingSectorAddressIsItsExactIntervalOffset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v5_sector _v6_localCoordinate) (PSigma.snd (PSigma.snd
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v5_sector _v6_localCoordinate))))))

def theActualSelectedWordReadsOnePhysicalThirdCoordinate (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) (_v9_wordPasses : (((theTriplingWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_sectorCounts)
    _v8_word) = true)) (_v12_readPayload : (∀ (_v10_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀
    (_v11_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_sectorCounts _v10_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v10_sector)))))
    (_v13_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength))
    _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor)))
    (_v14_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : (PSigma (fun (_v15_axisCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)))) => (PSigma (fun
    (_v16_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) _v15_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v15_axisCoordinate))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) _v15_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (_v12_readPayload (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_sectorCounts _v8_word _v9_wordPasses
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition))))) _v14_wordPosition
    (anExactSymbolEqualityPassesTheTriplingPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) rfl))))))))) :=
  (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v13_actualLongWidth (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (_v12_readPayload (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_sectorCounts _v8_word _v9_wordPasses
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition))))) _v14_wordPosition
    (anExactSymbolEqualityPassesTheTriplingPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) rfl))))

def theActualSelectedWordsInstallTheGroupedThirdCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_actualWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_payloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_readOldPayload : (∀ (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_payloadSize)), (∀ (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v13_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v12_sector))))))
    (_v15_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength))
    _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) :=
  (fun (_v16_chargedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))) => (fun
    (_v17_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize))) _v16_chargedCoordinate)))
    ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_actualWordCount))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v16_chargedCoordinate))) (_v14_readOldPayload (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))
    _v16_chargedCoordinate))))) _v15_longWidth _v17_wordPosition))))

def theExactChargedCoefficientAtExplicitGroupAndPayloadCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v9_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v11_firstPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts)))) (_v12_secondPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts)))) (_v13_thirdPayload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts)))) (_v14_firstGroup :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) (_v15_secondGroup : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v16_thirdGroup :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) : _v1_K :=
  (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_wordLength) (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v6_wordLength (fun (_v17_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_wordLength)) => (theActualSelectedWordReadsOnePhysicalFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength
    _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount)) _v14_firstGroup) ((PSigma.fst (PSigma.snd
    (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount))) _v14_firstGroup) (fun (_v18_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v19_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v18_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v11_firstPayload
    _v18_sector _v19_rank))) _v10_longWidth _v17_position)) (fun (_v20_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v15_secondGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v15_secondGroup) (fun (_v21_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v22_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v21_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v12_secondPayload
    _v21_sector _v22_rank))) _v10_longWidth _v20_position))) (fun (_v23_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v16_thirdGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v16_thirdGroup) (fun (_v24_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v25_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v24_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v13_thirdPayload
    _v24_sector _v25_rank))) _v10_longWidth _v23_position))))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v6_wordLength (fun (_v26_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_wordLength)) => (theActualSelectedWordReadsOnePhysicalFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength
    _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount)) _v14_firstGroup) ((PSigma.fst (PSigma.snd
    (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount))) _v14_firstGroup) (fun (_v27_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v28_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v27_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v11_firstPayload
    _v27_sector _v28_rank))) _v10_longWidth _v26_position)) (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v15_secondGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v15_secondGroup) (fun (_v30_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v31_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v30_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v12_secondPayload
    _v30_sector _v31_rank))) _v10_longWidth _v29_position))) (fun (_v32_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v16_thirdGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v16_thirdGroup) (fun (_v33_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v34_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v33_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v13_thirdPayload
    _v33_sector _v34_rank))) _v10_longWidth _v32_position)))))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v6_wordLength (fun (_v35_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_wordLength)) => (theActualSelectedWordReadsOnePhysicalFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength
    _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount)) _v14_firstGroup) ((PSigma.fst (PSigma.snd
    (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount))) _v14_firstGroup) (fun (_v36_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v37_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v36_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v11_firstPayload
    _v36_sector _v37_rank))) _v10_longWidth _v35_position)) (fun (_v38_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v15_secondGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v15_secondGroup) (fun (_v39_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v40_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v39_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v12_secondPayload
    _v39_sector _v40_rank))) _v10_longWidth _v38_position))) (fun (_v41_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength _v8_sectorCounts
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount)) _v16_thirdGroup) ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount))) _v16_thirdGroup) (fun (_v42_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v43_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v42_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts _v13_thirdPayload
    _v42_sector _v43_rank))) _v10_longWidth _v41_position)))))))

theorem theGroupedSecondCoordinatesCarryTheirExactSelectedWordLabels (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_actualWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_payloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_readOldPayload : (∀ (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_payloadSize)), (∀ (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v13_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    _v12_sector)))))) (_v15_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength)) _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor))) : ((∀ (_v16_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))), ((∀ (_v17_wordPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)), ((theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))
    (theActualSelectedWordsInstallTheGroupedSecondCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount _v10_payloadSize
    _v14_readOldPayload _v15_longWidth _v16_outputCoordinate _v17_wordPosition)) (triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))
    (theActualSelectedWordsInstallTheGroupedSecondCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount _v10_payloadSize
    _v14_readOldPayload _v15_longWidth _v16_outputCoordinate _v17_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_actualWordCount)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v16_outputCoordinate))) _v17_wordPosition)))) : Prop)) : Prop) :=
  (fun (_v18_chargedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))) => (fun
    (_v19_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst (PSigma.snd
    (theActualSelectedWordReadsOnePhysicalSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize))) _v18_chargedCoordinate)))
    ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_actualWordCount))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v18_chargedCoordinate))) (_v14_readOldPayload (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))
    _v18_chargedCoordinate))))) _v15_longWidth _v19_wordPosition)))))

theorem theGroupedThirdCoordinatesCarryTheirExactSelectedWordLabels (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_actualWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_payloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_readOldPayload : (∀ (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_payloadSize)), (∀ (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v13_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v12_sector))))))
    (_v15_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength))
    _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) : ((∀
    (_v16_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)))), ((∀ (_v17_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_wordLength)), ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (theActualSelectedWordsInstallTheGroupedThirdCoordinates _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount
    _v10_payloadSize _v14_readOldPayload _v15_longWidth _v16_outputCoordinate _v17_wordPosition))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))
    (theActualSelectedWordsInstallTheGroupedThirdCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount _v10_payloadSize
    _v14_readOldPayload _v15_longWidth _v16_outputCoordinate _v17_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_actualWordCount)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v16_outputCoordinate))) _v17_wordPosition)))) : Prop)) : Prop) :=
  (fun (_v18_chargedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))) => (fun
    (_v19_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst (PSigma.snd
    (theActualSelectedWordReadsOnePhysicalThirdCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize))) _v18_chargedCoordinate)))
    ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_actualWordCount))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v18_chargedCoordinate))) (_v14_readOldPayload (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))
    _v18_chargedCoordinate))))) _v15_longWidth _v19_wordPosition)))))

theorem theExactTriplingConvolutionCoefficientDependsOnlyOnTheSupportEquation (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_largeInputSum :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_largeOutput : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_smallInputSum : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_smallOutput :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_forward : (∀ (_v7_largeMatches : (_v3_largeInputSum =
    _v4_largeOutput)), (_v5_smallInputSum = _v6_smallOutput))) (_v10_backward : (∀ (_v9_smallMatches : (_v5_smallInputSum =
    _v6_smallOutput)), (_v3_largeInputSum = _v4_largeOutput))) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v3_largeInputSum _v4_largeOutput) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput)) :=
  (xmlSumElim% ((fun (_v11_leftCase : (_v3_largeInputSum = _v4_largeOutput)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v3_largeInputSum _v4_largeOutput) _v12_replaceCoordinate)) (xmlSumRec% ((fun (_v15_sectorDecision : (xmlCoproduct%
    ((_v3_largeInputSum = _v4_largeOutput)) ((((_v3_largeInputSum = _v4_largeOutput) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v16_leftCase : (_v3_largeInputSum = _v4_largeOutput)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((fun (_v17_rightCase : (((_v3_largeInputSum = _v4_largeOutput) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v15_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_largeInputSum _v4_largeOutput)) ((fun
    (_v13_insideSector : (_v3_largeInputSum = _v4_largeOutput)) => rfl)) ((fun (_v14_outsideSector : (((_v3_largeInputSum =
    _v4_largeOutput) → False) : Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (_v14_outsideSector _v11_leftCase)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K _v18_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumRec%
    ((fun (_v21_sectorDecision : (xmlCoproduct% ((_v5_smallInputSum = _v6_smallOutput)) ((((_v5_smallInputSum = _v6_smallOutput) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v22_leftCase : (_v5_smallInputSum = _v6_smallOutput)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v23_rightCase : (((_v5_smallInputSum =
    _v6_smallOutput) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (_v21_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v5_smallInputSum _v6_smallOutput)) ((fun
    (_v19_insideSector : (_v5_smallInputSum = _v6_smallOutput)) => rfl)) ((fun (_v20_outsideSector : (((_v5_smallInputSum =
    _v6_smallOutput) → False) : Prop)) => (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (_v20_outsideSector (_v8_forward _v11_leftCase))))))))))
    ((fun (_v24_rightCase : (((_v3_largeInputSum = _v4_largeOutput) → False) : Prop)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v3_largeInputSum _v4_largeOutput) _v25_replaceCoordinate)) (xmlSumRec% ((fun (_v28_sectorDecision : (xmlCoproduct%
    ((_v3_largeInputSum = _v4_largeOutput)) ((((_v3_largeInputSum = _v4_largeOutput) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v29_leftCase : (_v3_largeInputSum = _v4_largeOutput)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((fun (_v30_rightCase : (((_v3_largeInputSum = _v4_largeOutput) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v28_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_largeInputSum _v4_largeOutput)) ((fun
    (_v26_insideSector : (_v3_largeInputSum = _v4_largeOutput)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (_v24_rightCase _v26_insideSector)))) ((fun (_v27_outsideSector : (((_v3_largeInputSum = _v4_largeOutput) →
    False) : Prop)) => rfl)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput) (fun (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K _v31_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v5_smallInputSum _v6_smallOutput))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (xmlSumRec%
    ((fun (_v35_sectorDecision : (xmlCoproduct% ((_v5_smallInputSum = _v6_smallOutput)) ((((_v5_smallInputSum = _v6_smallOutput) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v36_leftCase : (_v5_smallInputSum = _v6_smallOutput)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v37_rightCase : (((_v5_smallInputSum =
    _v6_smallOutput) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (_v35_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v5_smallInputSum _v6_smallOutput)) ((fun
    (_v32_insideSector : (_v5_smallInputSum = _v6_smallOutput)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) ((fun (_v33_matchesOriginal : (_v5_smallInputSum = _v6_smallOutput)) => (_v24_rightCase (_v10_backward
    _v33_matchesOriginal))) _v32_insideSector)))) ((fun (_v34_outsideSector : (((_v5_smallInputSum = _v6_smallOutput) → False) :
    Prop)) => rfl))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_largeInputSum _v4_largeOutput)))

theorem theActualTriplingLeftSectorHasTheShortConvolutionKernel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v7_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) (_v8_shortSecondCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v9_shortThirdCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) _v10_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (fun (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) _v11_replaceCoordinate)) (theActualTriplingSectorCoefficientIsTheMatchedThreeBlockTensor _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) _v12_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))))) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v13_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) _v14_rewriteNatural)) (PSigma.fst (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) (fun (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewriteNatural (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (theExactTriplingConvolutionCoefficientDependsOnlyOnTheSupportEquation
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun
    (_v16_longSupport : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (fun (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    _v17_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    _v18_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v19_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) _v16_longSupport) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (PSigma.snd (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (fun (_v21_shortSupport :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) _v22_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) _v23_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))) (fun (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v24_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) _v21_shortSupport)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))) (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v25_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v9_shortThirdCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (PSigma.snd (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))))

theorem theActualTriplingMiddleSectorHasTheShortConvolutionKernel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v7_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) (_v8_shortSecondCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v9_shortThirdCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) (fun (_v10_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) _v10_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) (fun (_v11_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) _v11_replaceCoordinate))
    (theActualTriplingSectorCoefficientIsTheMatchedThreeBlockTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) (fun (_v12_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) _v12_replaceCoordinate)) (@Eq.ndrec
    _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))) (fun (_v13_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v13_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) _v14_rewriteNatural)) (PSigma.fst
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewriteNatural
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (theExactTriplingConvolutionCoefficientDependsOnlyOnTheSupportEquation
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun (_v16_longSupport :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (thePhaseBalanceCancelsItsCommonNaturalSummand
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) _v18_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    _v19_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) _v20_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) _v21_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    _v22_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (fun
    (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    _v24_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    _v25_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    _v27_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v28_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    _v30_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v31_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (PSigma.snd (PSigma.snd
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) _v16_longSupport)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (PSigma.snd (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_firstPredecessor (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v32_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))) (fun
    (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))))) rfl
    _v3_firstPredecessor (PSigma.snd (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v34_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v34_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v35_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v35_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v36_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v37_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v38_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v39_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v40_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v41_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v41_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v42_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    _v42_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v43_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v43_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v44_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun
    (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v45_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))
    _v46_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v48_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v48_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (fun (_v49_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v49_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v50_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v50_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    _v51_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v52_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v53_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v54_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    _v55_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (fun (_v56_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v56_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))))))))) (fun (_v57_shortSupport :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v58_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) _v58_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v59_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) _v59_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) _v60_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) _v61_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (fun
    (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) _v62_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (fun (_v63_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    _v63_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) _v64_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    _v65_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun (_v67_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    _v67_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v68_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v69_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun
    (_v70_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) _v70_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v71_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v71_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)
    _v57_shortSupport))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v72_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v72_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun
    (_v73_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v73_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v74_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v75_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v75_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v76_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun
    (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v77_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v79_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v80_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v80_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    _v81_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v82_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v82_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v83_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v83_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (fun
    (_v84_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v84_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v85_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))
    _v85_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v86_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v86_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v87_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v87_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (fun (_v88_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v88_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v89_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v89_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (fun (_v90_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    _v90_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun
    (_v91_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v91_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v92_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v92_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v93_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v93_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v94_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    _v94_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (fun (_v95_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v95_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate)))) (fun
    (_v96_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst
    (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor _v7_firstCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v96_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    _v3_firstPredecessor (PSigma.snd (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v3_firstPredecessor
    _v7_firstCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (fun (_v97_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v97_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (PSigma.snd (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate))))))))

theorem theActualTriplingRightSectorHasTheShortConvolutionKernel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v7_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) (_v8_shortSecondCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (_v9_shortThirdCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) (fun (_v10_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) _v10_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (fun (_v11_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v7_firstCoordinate (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v6_longWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_shortSecondCoordinate)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) _v11_replaceCoordinate))
    (theActualTriplingSectorCoefficientIsTheMatchedThreeBlockTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate) _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (fun (_v12_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) _v12_replaceCoordinate)) (@Eq.ndrec
    _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))) (fun (_v13_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v13_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))))
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) _v14_rewriteNatural)) (PSigma.fst
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewriteNatural
    (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (theExactTriplingConvolutionCoefficientDependsOnlyOnTheSupportEquation
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (fun (_v16_longSupport :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) =>
    (thePhaseBalanceCancelsItsCommonNaturalSummand (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v17_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v18_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v19_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v21_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v23_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (fun
    (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) _v25_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) _v27_rewriteNatural)) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v28_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) _v16_longSupport)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate)))))) (fun (_v29_shortSupport :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (fun
    (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) _v30_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) _v31_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))) _v32_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) (fun (_v33_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate) _v33_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate))) _v34_rewriteNatural)) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_shortSecondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (fun (_v35_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v35_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) _v36_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) _v38_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (fun
    (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v39_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v7_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_shortSecondCoordinate)) (fun
    (_v40_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v7_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v8_shortSecondCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v40_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)
    _v29_shortSupport)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))) (fun (_v41_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v41_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v9_shortThirdCoordinate)) (PSigma.snd
    (PSigma.snd (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_shortThirdCoordinate))))))))

def theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_firstGroupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts)))) (_v7_secondGroupedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts))))
    (_v8_thirdGroupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts)))) (_v9_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v10_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v5_sectorCounts _v9_sector))) : _v1_K :=
  ((xmlSumElim% ((fun (_v11_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v9_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v12_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v13_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v12_replaceCoordinate))), _v1_K)) (fun (_v14_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => ((fun (_v15_factor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_firstGroupedCoordinate)))) _v15_factor) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v7_secondGroupedCoordinate)))) _v15_factor) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_thirdGroupedCoordinate)))) _v15_factor))) _v14_rank)) _v9_sector _v11_firstIndex))) ((fun (_v17_laterIndex : (PSigma (fun
    (_v16_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v16_tailOrdinal) = _v9_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v17_laterIndex)) (fun (_v18_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀
    (_v19_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v18_replaceCoordinate))), _v1_K))
    (xmlSumElim% ((fun (_v20_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v17_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v21_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v22_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v21_replaceCoordinate)))), _v1_K)) (fun (_v23_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => ((fun
    (_v24_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_firstGroupedCoordinate)))) _v24_factor) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v7_secondGroupedCoordinate)))) _v24_factor) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_thirdGroupedCoordinate)))) _v24_factor))) _v23_rank)) (PSigma.fst _v17_laterIndex) _v20_firstIndex))) ((fun
    (_v26_laterIndex : (PSigma (fun (_v25_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v25_tailOrdinal) = (PSigma.fst _v17_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v26_laterIndex)) (fun (_v27_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v28_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate)))), _v1_K)) (xmlSumElim% ((fun (_v29_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v26_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v31_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate))))), _v1_K)) (fun (_v32_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => ((fun
    (_v33_factor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_firstGroupedCoordinate)) _v33_factor) (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v7_secondGroupedCoordinate)) _v33_factor) (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_thirdGroupedCoordinate)) _v33_factor))) _v32_rank)) (PSigma.fst _v26_laterIndex) _v29_firstIndex))) ((fun (_v35_laterIndex
    : (PSigma (fun (_v34_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v34_tailOrdinal) = (PSigma.fst _v26_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v35_laterIndex)) (fun (_v36_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v37_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v36_replaceCoordinate))))), _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v38_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v35_laterIndex))))))), _v1_K) (PSigma.fst _v35_laterIndex)) (PSigma.fst _v26_laterIndex) (PSigma.snd _v35_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v26_laterIndex)))) (PSigma.fst _v17_laterIndex) (PSigma.snd _v26_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v17_laterIndex)))) _v9_sector (PSigma.snd
    _v17_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_sector))) _v10_rank)

theorem eachActualWordSectorFactorIsItsExactGroupedShortConvolutionEntry (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v7_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v8_firstGroupedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts))))
    (_v9_secondGroupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts))))
    (_v10_thirdGroupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts))))
    (_v11_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v12_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_sectorCounts _v11_sector))) : ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor _v11_sector
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v11_sector _v12_rank)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    _v11_sector (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate _v11_sector _v12_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v7_longWidth _v11_sector (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate _v11_sector _v12_rank)))) = (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    _v6_sectorCounts _v8_firstGroupedCoordinate _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate _v11_sector _v12_rank)) :=
  ((xmlSumElim% ((fun (_v13_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v11_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v14_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v15_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts _v14_replaceCoordinate))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor _v14_replaceCoordinate
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v14_replaceCoordinate _v15_rank)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    _v14_replaceCoordinate (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate _v14_replaceCoordinate _v15_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v7_longWidth _v14_replaceCoordinate (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    _v6_sectorCounts _v10_thirdGroupedCoordinate _v14_replaceCoordinate _v15_rank)))) =
    (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate _v14_replaceCoordinate _v15_rank)))) (fun (_v16_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (theActualTriplingLeftSectorHasTheShortConvolutionKernel _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondPredecessor _v7_longWidth
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_rank)
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_rank) (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    _v6_sectorCounts _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_rank))) _v11_sector _v13_firstIndex))) ((fun (_v18_laterIndex :
    (PSigma (fun (_v17_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_tailOrdinal) = _v11_sector)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v18_laterIndex)) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v20_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts _v19_replaceCoordinate))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor _v19_replaceCoordinate
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v19_replaceCoordinate _v20_rank)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    _v19_replaceCoordinate (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate _v19_replaceCoordinate _v20_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor) _v7_longWidth _v19_replaceCoordinate (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload
    _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    _v6_sectorCounts _v10_thirdGroupedCoordinate _v19_replaceCoordinate _v20_rank)))) =
    (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate _v19_replaceCoordinate _v20_rank)))) (xmlSumElim% ((fun
    (_v21_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v18_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v22_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v23_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_replaceCoordinate)))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v22_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v22_replaceCoordinate) _v23_rank)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v22_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_replaceCoordinate) _v23_rank))) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v22_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_replaceCoordinate) _v23_rank)))) =
    (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_replaceCoordinate) _v23_rank)))) (fun (_v24_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (theActualTriplingMiddleSectorHasTheShortConvolutionKernel _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondPredecessor _v7_longWidth (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v8_firstGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v24_rank)
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v24_rank)
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v24_rank)))
    (PSigma.fst _v18_laterIndex) _v21_firstIndex))) ((fun (_v26_laterIndex : (PSigma (fun (_v25_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v25_tailOrdinal) = (PSigma.fst _v18_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v26_laterIndex)) (fun (_v27_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v28_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_replaceCoordinate)))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate) _v28_rank)) (PSigma.fst (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_replaceCoordinate) _v28_rank))) (PSigma.fst
    (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v27_replaceCoordinate) (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_replaceCoordinate) _v28_rank)))) =
    (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_replaceCoordinate) _v28_rank)))) (xmlSumElim% ((fun
    (_v29_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v26_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v31_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v30_replaceCoordinate))))), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate)) _v31_rank)) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v30_replaceCoordinate)) _v31_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v30_replaceCoordinate)) _v31_rank)))) = (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v8_firstGroupedCoordinate _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v30_replaceCoordinate)) _v31_rank)))) (fun (_v32_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (theActualTriplingRightSectorHasTheShortConvolutionKernel _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondPredecessor _v7_longWidth (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v8_firstGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v32_rank)
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v32_rank)
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v32_rank)))
    (PSigma.fst _v26_laterIndex) _v29_firstIndex))) ((fun (_v34_laterIndex : (PSigma (fun (_v33_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v33_tailOrdinal) = (PSigma.fst _v26_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v34_laterIndex)) (fun (_v35_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v36_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate))))),
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)) (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate)) _v36_rank)) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v35_replaceCoordinate)) _v36_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate))
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v35_replaceCoordinate)) _v36_rank)))) = (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v8_firstGroupedCoordinate _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v35_replaceCoordinate)) _v36_rank))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v37_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v34_laterIndex))))))), ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))
    (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v34_laterIndex))))
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts _v8_firstGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v34_laterIndex)))) _v37_rank)) (PSigma.fst
    (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v34_laterIndex))))
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v9_secondGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v34_laterIndex)))) _v37_rank))) (PSigma.fst (eachTriplingSectorHasItsExactThirdAxisAddress _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v7_longWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v34_laterIndex))))
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v10_thirdGroupedCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v34_laterIndex)))) _v37_rank)))) = (theThreeActualGroupedBlocksExposeTheirShortConvolutionFactors _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_sectorCounts
    _v8_firstGroupedCoordinate _v9_secondGroupedCoordinate _v10_thirdGroupedCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v34_laterIndex)))) _v37_rank))) (PSigma.fst
    _v34_laterIndex)) (PSigma.fst _v26_laterIndex) (PSigma.snd _v34_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v26_laterIndex)))) (PSigma.fst _v18_laterIndex) (PSigma.snd _v26_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v18_laterIndex)))) _v11_sector (PSigma.snd
    _v18_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_sector))) _v12_rank)

theorem passingTheTriplingPositionTestRecoversItsExactSymbol (_v1_atPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v2_symbol
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v5_passes : ((xmlSumElim% ((fun (_v3_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol))) => true)) ((fun (_v4_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))) = true)) : (_v1_atPosition = _v2_symbol) :=
  ((xmlSumRec% ((fun (_v12_sectorDecision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) → False) : Prop)))) => ((((xmlSumElim% ((fun
    (_v13_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))
    => true)) ((fun (_v14_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) →
    False) : Prop)) => false)) (_v12_sectorDecision)) = true) → (_v1_atPosition = _v2_symbol)) : Prop)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol))) ((fun (_v6_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol))) => (fun (_v7_passes : (true = true)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition _v2_symbol _v6_insideSector)))) ((fun
    (_v8_outsideSector : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) →
    False) : Prop)) => (fun (_v9_passes : (false = true)) => (@False.elim (_v1_atPosition = _v2_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    Bool false (fun (_v11_replaceCoordinate : Bool) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (XMLPrimitives.ifThenElse false (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (XMLPrimitives.ifThenElse _v11_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl true
    _v9_passes)))))))) _v5_passes)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
