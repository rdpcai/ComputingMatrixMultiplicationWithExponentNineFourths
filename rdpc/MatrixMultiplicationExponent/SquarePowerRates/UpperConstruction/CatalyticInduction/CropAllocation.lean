import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointPredecessor
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation

def moveRowCopies (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_current :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound) :=
  (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))

theorem moveRowCopies_allocation (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound))
    (_v4_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v5_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v6_earlierBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v4_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current))) (_v7_totalEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound _v5_weights) = _v2_total)) (_v9_supported : ((∀ (_v8_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v8_later)) → ((_v5_weights _v8_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) : (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_bound (moveRowCopies _v1_bound _v3_current _v4_earlier _v5_weights))
    = _v2_total) ((∀ (_v10_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_later)) → (((moveRowCopies _v1_bound
    _v3_current _v4_earlier _v5_weights) _v10_later) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop))
    :=
(rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.tripling_allocation_preserved
    _v1_bound _v2_total _v3_current _v4_earlier _v5_weights _v6_earlierBound _v7_totalEquality _v9_supported)

def moveRowCopiesPredecessorData (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_current : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) (_v4_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)))
    (_v5_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) (_v6_earlierBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v4_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v3_current))) (_v7_totalEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v5_weights) = _v2_total)) (_v9_supported : ((∀ (_v8_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v3_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v8_later)) → ((_v5_weights _v8_later) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) : (PSigma
    (fun (_v10_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v10_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v3_current)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v10_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v3_current)) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) (moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v3_current _v4_earlier _v5_weights)) = _v2_total) ((∀
    (_v11_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_bound))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v10_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v11_later)) → (((moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v3_current _v4_earlier
    _v5_weights) _v11_later) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))) :=
  ((fun (_v14_predecessorWithEvidence : (PSigma (fun (_v12_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v12_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v3_current)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v12_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v3_current)) ((∀ (_v13_later : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v12_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v13_later)) → (((moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v3_current _v4_earlier _v5_weights) _v13_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))) => (PSigma.mk (PSigma.fst
    _v14_predecessorWithEvidence) (And.intro (And.left (PSigma.snd _v14_predecessorWithEvidence)) (And.intro (And.left (And.right
    (PSigma.snd _v14_predecessorWithEvidence))) (And.intro (And.left (moveRowCopies_allocation
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v2_total _v3_current _v4_earlier _v5_weights
    _v6_earlierBound _v7_totalEquality _v9_supported)) (And.right (And.right (PSigma.snd _v14_predecessorWithEvidence))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointPredecessor.finitePredecessorSupportData
    _v1_bound _v3_current (moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v3_current _v4_earlier
    _v5_weights) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound)
    _v4_earlier)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_bound) _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v4_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v4_earlier))) _v6_earlierBound) (And.right
    (moveRowCopies_allocation (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) _v2_total _v3_current _v4_earlier
    _v5_weights _v6_earlierBound _v7_totalEquality _v9_supported))))

theorem moveRowCopies_balance (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_current :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.add ((moveRowCopies _v1_bound _v2_current _v3_earlier
    _v4_weights) _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_weights
    _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v7_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_endpoint)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_weights
    _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_weights
    _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_right_swap
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_weights
    _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v4_weights _v5_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_weights _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (_v4_weights _v5_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.erasure_pointwise_restore
    _v1_bound _v2_current _v4_weights _v5_index)))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation

end
