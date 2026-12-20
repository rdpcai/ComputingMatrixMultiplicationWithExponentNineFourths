import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointPredecessor

theorem leftStagePositionValue (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound _v2_position))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_position)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v3_motiveBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_motivePosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_motiveBound)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_motiveBound) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v3_motiveBound _v4_motivePosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_motiveBound
    _v4_motivePosition))) (fun (_v5_zeroBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rfl) (fun (_v6_successorBound
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_previousPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_successorBound)) => (fun (_v8_induction :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_successorBound) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v6_successorBound _v7_previousPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v6_successorBound
    _v7_previousPosition))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_successorBound) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    _v6_successorBound _v7_previousPosition)) (fun (_v9_transportValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_successorBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v6_successorBound
    _v7_previousPosition))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_transportValue))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v6_successorBound _v7_previousPosition) _v8_induction)))) _v1_bound
    _v2_position)

def finitePredecessorSupportData (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)))
    (_v3_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) (_v4_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position))) (_v6_supported : ((∀ (_v5_supportedPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_bound) _v5_supportedPosition)) → ((_v3_weights _v5_supportedPosition) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) : (PSigma (fun (_v7_predecessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v7_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v7_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position)) ((∀ (_v8_laterPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v7_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_bound) _v8_laterPosition)) → ((_v3_weights _v8_laterPosition) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    Prop)) : Prop))))) :=
  (xmlSumElim% ((fun (_v9_zeroEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_bound) = _v2_position)) =>
    (@False.elim (PSigma (fun (_v10_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v10_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v10_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v2_position)) ((∀ (_v11_laterPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v10_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v11_laterPosition)) → ((_v3_weights _v11_laterPosition) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)) _v2_position (fun (_v12_zeroTransportPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v12_zeroTransportPosition))) _v4_positive (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_bound) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_bound) (fun (_v13_symmetric :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))
    _v13_symmetric (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_bound))) rfl _v2_position _v9_zeroEquality)))))))
    ((fun (_v15_successorView : (PSigma (fun (_v14_viewPrevious : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_bound _v14_viewPrevious) = _v2_position)))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)) (And.intro (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v1_bound (PSigma.fst _v15_successorView)) (fun (_v16_successorTransportPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v16_successorTransportPosition))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView))) (fun (_v17_includedValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_includedValue))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound (PSigma.fst _v15_successorView)) (leftStagePositionValue
    _v1_bound (PSigma.fst _v15_successorView))) _v2_position (PSigma.snd _v15_successorView)) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (fun (_v18_strictCurrentValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) _v18_strictCurrentValue)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v2_position) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_bound (PSigma.fst _v15_successorView)) (fun
    (_v19_successorTransportPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v19_successorTransportPosition))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView))) (fun (_v20_includedValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_includedValue))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound (PSigma.fst _v15_successorView)) (leftStagePositionValue
    _v1_bound (PSigma.fst _v15_successorView))) _v2_position (PSigma.snd _v15_successorView))) (fun (_v21_laterPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (fun
    (_v22_afterPredecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v21_laterPosition))) => (_v6_supported _v21_laterPosition
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (fun (_v23_supportCurrentValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v23_supportCurrentValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v21_laterPosition))) _v22_afterPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v2_position) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_bound (PSigma.fst _v15_successorView)) (fun
    (_v24_successorTransportPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v24_successorTransportPosition))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView))) (fun (_v25_includedValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition _v1_bound (PSigma.fst
    _v15_successorView)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_includedValue))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound (PSigma.fst _v15_successorView)) (leftStagePositionValue
    _v1_bound (PSigma.fst _v15_successorView))) _v2_position (PSigma.snd _v15_successorView)))))))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_bound _v2_position)))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointPredecessor

end
