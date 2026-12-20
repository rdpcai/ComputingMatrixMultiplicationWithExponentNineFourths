import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra

abbrev TwoNodeGrids (_v1_F : Type) (_v2_ground : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstLast
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondLast : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type
    _ :=
  (PSigma (fun (_v5_carrier : Type) => (PSigma (fun (_v6_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v5_carrier)) => (PSigma (fun (_v7_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v5_carrier
    _v2_ground _v6_ring)) => (PSigma (fun (_v8_projection :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v5_carrier _v2_ground _v6_ring
    _v7_embedding)) => (PSigma (fun (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v10_coordinates : (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v5_carrier
    _v2_ground _v6_ring _v7_embedding _v9_degree)) => (PSigma (fun (_v11_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstLast))) => (PSigma (fun (_v14_distinctUnits : (∀ (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstLast))), (∀ (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstLast))),
    (((_v12_first = _v13_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v5_carrier _v6_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v11_nodes _v13_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v11_nodes _v12_first)))))))) => (PSigma (fun
    (_v15_interpolationNodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))) => (PSigma (fun (_v17_interpolationUnits : (∀
    (_v16_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_secondLast))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v5_carrier _v6_ring (_v15_interpolationNodes
    _v16_position)))) => (∀ (_v18_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))), (∀ (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))),
    (((_v18_first = _v19_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v5_carrier _v6_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v15_interpolationNodes _v18_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v15_interpolationNodes
    _v19_second)))))))))))))))))))))))))))

def nodeDegreeMinusTwo (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v3_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previous)
    _v4_degree))) _v1_bound)

theorem triangularNumberCoversBound (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_bound (nodeDegreeMinusTwo _v1_bound)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_index (nodeDegreeMinusTwo _v2_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v3_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_induction :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_previous (nodeDegreeMinusTwo _v3_previous))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previous) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (nodeDegreeMinusTwo _v3_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (nodeDegreeMinusTwo _v3_previous))))) _v1_bound)

theorem nodeIndexBound (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound))) (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_size)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_size _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v1_bound)))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_size _v4_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v1_bound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_size _v4_index)) _v2_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    _v2_size _v4_index) _v3_within) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v1_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v1_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_bound (nodeDegreeMinusTwo _v1_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v1_bound)) (triangularNumberCoversBound _v1_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (nodeDegreeMinusTwo _v1_bound) (nodeDegreeMinusTwo _v1_bound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (nodeDegreeMinusTwo _v1_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

def basisNode (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_bound))) (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index) (nodeIndexBound
    _v3_bound _v4_size _v5_within _v6_index)))

theorem lowBasisHasZeroFinalEntry (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)) (fun (_v5_changed : _v1_F) => (@Eq
    _v1_F _v5_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))) (fun (_v6_equalIndices :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v7_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v8_changed) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo) _v4_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.wideningRetainsColumnOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)) (fun (_v11_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v11_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index) _v6_equalIndices))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v12_changed : _v1_F) => (@Eq _v1_F
    _v12_changed (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVectorRead _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v4_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))

def correctedShift (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_correction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CyclicShift _v1_F _v2_ring
    _v3_dimensionMinusTwo) :=
  (PSigma.mk (fun (_v5_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (And.intro (fun (_v6_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (fun (_v7_second :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v8_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v9_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v10_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)) (fun (_v11_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v11_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPreservesAddition
    _v1_F _v2_ring _v3_dimensionMinusTwo _v6_first _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v12_changed : _v1_F) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction _v12_changed)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAddRead _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) (fun (_v13_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second)) _v13_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScalarAdditionDistributes
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_interchange
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v7_second)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v6_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v7_second
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))))) (And.intro (fun (_v14_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (fun (_v15_scalar : _v1_F) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v15_scalar)) (fun (_v16_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v16_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (fun (_v17_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v17_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) (fun (_v18_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v18_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)) (fun (_v19_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v19_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPreservesScaling
    _v1_F _v2_ring _v3_dimensionMinusTwo _v14_first _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v20_changed : _v1_F) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction _v20_changed)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScaleRead _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v15_scalar)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) (fun (_v21_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar) _v21_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScalarsCompose _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction _v15_scalar
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v15_scalar) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v15_scalar) (fun (_v22_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v22_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v15_scalar))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first) _v15_scalar)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v15_scalar))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScalarDistributesAcrossAddition
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_first)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v14_first
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v15_scalar))))) (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))) (fun (_v24_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v24_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnZero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (fun (_v25_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v25_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun
    (_v26_changed : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v26_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v27_changed : _v1_F) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction _v27_changed)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (lowBasisHasZeroFinalEntry _v1_F _v2_ring _v3_dimensionMinusTwo _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnZero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v28_changed : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))) _v28_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnZero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.zeroScalesColumn _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.widenColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo) _v23_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftAdvancesNonfinalBasis
    _v1_F _v2_ring _v3_dimensionMinusTwo _v23_index))))))

def factorColumn (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)) (fun (_v6_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_partial :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) _v7_partial)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v7_partial)))) _v4_bound)

def nodeCorrection (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))))

def nodeShift (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CyclicShift _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound)) :=
  (correctedShift _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeCorrection _v1_F _v2_ring _v3_bound))

theorem basisNodeIsPower (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_bound))) (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)) = (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_index)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_size _v6_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))))) (fun (_v7_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)) _v7_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicGeneratorPowersAreItsOrbit
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_index)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicOrbitGivesEveryBasisVector
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index) (nodeIndexBound
    _v3_bound _v4_size _v5_within _v6_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index) (nodeIndexBound
    _v3_bound _v4_size _v5_within _v6_index))))

def shiftedGapInverse (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_generator
    : _v1_F) (_v4_start : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_baseUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_F _v2_ring _v3_generator)) (_v7_gapUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (fun (_v8_changed : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v8_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.explicitCompanionUnitsMultiply
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.explicitCompanionUnitPower _v1_F
    _v2_ring _v3_generator _v6_baseUnit _v4_start) _v7_gapUnit) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start))) (fun (_v9_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) _v9_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (fun (_v10_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) _v10_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (fun (_v11_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) _v11_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun (_v12_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap)) _v12_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v13_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v13_changed)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_generator _v4_start)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_start))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (fun (_v14_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v14_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap)) (fun (_v15_changed : _v1_F) => (@Eq _v1_F _v15_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_start _v5_gap)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_start) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_gap))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_F _v2_ring _v3_generator _v4_start _v5_gap)))))

def increasingGapInverse (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_generator : _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_baseUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v3_generator)) (_v9_gapUnits : (∀ (_v6_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_gap)), (∀
    (_v8_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_gap _v4_bound)),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v6_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))))))) (_v10_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_strict
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v10_lower _v11_upper)) (_v13_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_upper _v4_bound)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v11_upper) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v10_lower)))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v14_changed)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v10_lower))))) (shiftedGapInverse _v1_F _v2_ring _v3_generator _v10_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v5_baseUnit (_v9_gapUnits
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v11_upper _v4_bound (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v15_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v10_lower) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v16_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_lower (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v10_lower)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v10_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) _v10_lower)) _v11_upper
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_upper (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_changed
    _v11_upper)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) (fun (_v18_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_upper
    _v18_changed)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v10_lower (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))))) _v13_within))) _v11_upper
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_upper (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_changed
    _v11_upper)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))) (fun (_v20_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_upper
    _v20_changed)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v10_lower (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.naturalColumnOrdinalSplitData
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_lower) _v11_upper _v12_strict))))))

def unitAfterReversingDifference (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_first : _v1_F) (_v4_second : _v1_F) (_v5_inverse : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second)))) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_first))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))) (fun (_v6_changed : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v6_changed)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (PSigma.fst _v5_inverse)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_inverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))) (fun (_v7_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (PSigma.fst _v5_inverse)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second)))) _v7_changed))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul_neg _v1_F _v2_ring (PSigma.fst _v5_inverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (PSigma.snd _v5_inverse)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_first)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v3_first) _v4_second) (fun (_v8_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))) _v8_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v3_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))) (fun (_v9_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v3_first (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))) _v9_changed))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add_distrib _v1_F _v2_ring _v3_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v3_first) _v4_second) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second)) (fun (_v10_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v3_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v4_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v3_first) _v10_changed))) rfl _v4_second (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_neg _v1_F _v2_ring
    _v4_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_second
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring _v3_first) _v4_second)))

def inverseOfDistinctPowerDifference (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_generator : _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_baseUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v3_generator)) (_v9_gapUnits : (∀ (_v6_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_gap)), (∀
    (_v8_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_gap _v4_bound)),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v6_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))))))) (_v10_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (_v12_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_size)) (_v13_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v10_size)) (_v14_distinct : (((_v12_first = _v13_second) → False) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))))) :=
  (xmlSumElim% ((fun (_v15_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))) => (xmlSumElim% ((fun (_v16_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second))) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))))) (_v14_distinct
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v10_size _v12_first _v13_second
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second) _v16_within _v15_within)))))) ((fun
    (_v17_exceeds : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v10_size _v13_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))) =>
    (unitAfterReversingDifference _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second)) (increasingGapInverse _v1_F _v2_ring
    _v3_generator _v4_bound _v5_baseUnit _v9_gapUnits (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v13_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first) _v17_exceeds
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first) _v4_bound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first)) _v10_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v10_size _v12_first) _v11_within))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v10_size _v12_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second)))))) ((fun (_v18_exceeds :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second))) => (increasingGapInverse _v1_F
    _v2_ring _v3_generator _v4_bound _v5_baseUnit _v9_gapUnits (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v12_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v13_second) _v18_exceeds
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v13_second) _v4_bound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size
    _v13_second)) _v10_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v10_size _v13_second) _v11_within)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v10_size _v13_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_size _v12_first))))

def nodeFactors (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_generator :
    _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_F :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    _v1_F) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_product : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_product))) _v4_bound)

def rightFactorInverse (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_left :
    _v1_F) (_v4_right : _v1_F) (_v5_inverse : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_left _v4_right))) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v4_right) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_inverse) _v3_left) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst _v5_inverse)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v3_left _v4_right)) (fun (_v6_changed : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.fst _v5_inverse) _v3_left) _v4_right) _v6_changed))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring (PSigma.fst _v5_inverse) _v3_left _v4_right)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (PSigma.snd _v5_inverse)))

def inverseFromFactorList (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_generator : _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (∀ (_v5_inverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring (nodeFactors _v1_F _v2_ring _v3_generator
    _v4_bound))), (∀ (_v6_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_gap)), (∀ (_v8_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_gap _v4_bound)),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v6_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))))))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (∀ (_v10_inverse : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring (nodeFactors _v1_F _v2_ring
    _v3_generator _v9_index))), (∀ (_v11_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v12_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_gap)), (∀ (_v13_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_gap _v9_index)),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v11_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))))))) (fun (_v14_inverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring (nodeFactors _v1_F _v2_ring _v3_generator
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v15_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v16_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_gap)) =>
    (fun (_v17_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_gap
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v15_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_gap
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_positive _v17_within))))))) (fun (_v18_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_induction : (∀ (_v19_inverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring (nodeFactors _v1_F _v2_ring _v3_generator
    _v18_previous))), (∀ (_v20_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v21_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v20_gap)), (∀ (_v22_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_gap _v18_previous)),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v20_gap) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))))))) => (fun (_v24_inverse :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring (nodeFactors _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)))) => (fun (_v25_gap :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v26_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v25_gap)) =>
    (fun (_v27_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v25_gap
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous))) => (xmlSumElim% ((fun (_v28_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v25_gap _v18_previous)) => (_v23_induction (rightFactorInverse _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (nodeFactors _v1_F _v2_ring
    _v3_generator _v18_previous) _v24_inverse) _v25_gap _v26_positive _v28_within))) ((fun (_v29_exceeds :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v18_previous _v25_gap)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous) (fun
    (_v30_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v30_changed) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) (rightFactorInverse _v1_F _v2_ring (nodeFactors _v1_F
    _v2_ring _v3_generator _v18_previous) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (nodeFactors _v1_F _v2_ring
    _v3_generator _v18_previous)) (fun (_v31_changed : _v1_F) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_F _v2_ring _v31_changed)) _v24_inverse (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (nodeFactors
    _v1_F _v2_ring _v3_generator _v18_previous) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (nodeFactors _v1_F _v2_ring
    _v3_generator _v18_previous)))) _v25_gap (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previous) _v25_gap _v29_exceeds _v27_within))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare _v25_gap _v18_previous))))))))) _v4_bound)

theorem actualInterpolationCorrectionReadsTheCompanionNegative (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)))))) :=
  rfl

theorem interpolationCyclicUnitDoesNotDependOnTheShift (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_givenShift :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CyclicShift _v1_F _v2_ring
    _v3_degree)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_degree)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_degree _v4_givenShift))) :=
  rfl

theorem actualInterpolationUnitReadsTheSame (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)))) :=
  (interpolationCyclicUnitDoesNotDependOnTheShift _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))

theorem addingTheCorrectionGivesOne (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_term : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_term
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_term))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v4_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v3_term (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring _v3_term))) _v4_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v3_term (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_term))) (fun (_v5_changed :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_term
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_term))) _v5_changed))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_comm _v1_F _v2_ring _v3_term
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring _v3_term)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_term
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_term)) (fun (_v6_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v3_term
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v3_term)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v6_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg _v1_F _v2_ring _v3_term)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))

theorem leadingPowerAddsCorrection (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_correction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v4_correction)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v4_correction) (fun (_v5_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v5_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v4_correction) (fun (_v6_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v6_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun
    (_v7_changed : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v7_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) ((PSigma.fst (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v8_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v9_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicGeneratorPowersAreItsOrbit
    _v1_F _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) ((PSigma.fst (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) ((PSigma.fst (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) ((PSigma.fst (correctedShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_correction)) _v10_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicOrbitGivesEveryBasisVector
    _v1_F _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v11_changed : _v1_F) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction _v11_changed)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v12_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.readCoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) _v12_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVectorRead _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) rfl))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v4_correction) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun
    (_v13_changed : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnScale _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v13_changed))) rfl _v4_correction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.oneScalesColumn _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v4_correction)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v4_correction) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))) (fun (_v14_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) _v4_correction)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo _v14_changed) _v4_correction))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v15_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v15_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionOrbitGivesEveryBasisVector
    _v1_F _v2_ring _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.lastColumnOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v4_correction) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) (fun (_v16_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))) _v4_correction)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v16_changed _v4_correction))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (fun (_v17_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v17_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShift _v1_F _v2_ring
    _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionGeneratorPowersAreItsOrbit
    _v1_F _v2_ring _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))))

theorem actualInterpolationLeadingPowerReadsTheCorrection (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound))) (nodeCorrection _v1_F _v2_ring _v3_bound))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))) (fun (_v4_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v4_changed) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v4_changed) (nodeCorrection _v1_F
    _v2_ring _v3_bound)))) (leadingPowerAddsCorrection _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeCorrection _v1_F
    _v2_ring _v3_bound)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound)) (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeDegreeMinusTwo _v3_bound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeDegreeMinusTwo _v3_bound))))

theorem powersBelowRelationAgree (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_correction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) (_v5_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_below :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v5_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v7_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) _v7_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below)) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) _v8_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction) _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) _v9_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicGeneratorPowersAreItsOrbit
    _v1_F _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction) _v5_power)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicOrbitGivesEveryBasisVector
    _v1_F _v2_ring _v3_dimensionMinusTwo (correctedShift _v1_F _v2_ring _v3_dimensionMinusTwo _v4_correction) _v5_power
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v10_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionOrbitGivesEveryBasisVector
    _v1_F _v2_ring _v3_dimensionMinusTwo _v5_power (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) _v5_power _v6_below)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power) (fun (_v11_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v11_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_power))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v5_power
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionGeneratorPowersAreItsOrbit
    _v1_F _v2_ring _v3_dimensionMinusTwo _v5_power)))

theorem actualInterpolationLowerPowersAgree (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((∀ (_v4_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v5_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v4_power (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound)))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v4_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v4_power))) : Prop)) : Prop) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))) (fun (_v6_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v7_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀
    (_v8_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v7_power _v6_changed)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v7_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v7_power))) : Prop)) : Prop)) (fun
    (_v9_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_below :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v9_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))))) => (powersBelowRelationAgree _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeCorrection _v1_F _v2_ring _v3_bound) _v9_power _v10_below)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (nodeDegreeMinusTwo _v3_bound)) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeDegreeMinusTwo _v3_bound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeDegreeMinusTwo _v3_bound))))

theorem interpolationCyclicDifferenceDoesNotDependOnTheShift (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_givenShift :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CyclicShift _v1_F _v2_ring
    _v3_degree)) : (∀ (_v5_leftColumn :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))),
    (∀ (_v6_rightColumn :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_degree _v4_givenShift) _v5_leftColumn (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring _v3_degree _v4_givenShift) _v6_rightColumn)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_degree) _v5_leftColumn (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_degree) _v6_rightColumn))))) :=
  (fun (_v7_leftColumn :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))))
    => (fun (_v8_rightColumn :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))))
    => ((fun (_v9_differenceAtTheSharedColumnOperations :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))
    _v7_leftColumn (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnNeg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree)) _v8_rightColumn)) =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnAdd _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))
    _v7_leftColumn (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnNeg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree)) _v8_rightColumn)))) => _v9_differenceAtTheSharedColumnOperations) rfl)))

theorem actualInterpolationRingsHaveTheSameDifference (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (∀ (_v4_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))), (∀ (_v5_second :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) _v4_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) _v5_second)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) _v4_first (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) _v5_second))))) :=
  (interpolationCyclicDifferenceDoesNotDependOnTheShift _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))

theorem differenceKeepsLeadingCorrection (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_other : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_high : _v1_F) (_v5_low : _v1_F)
    (_v6_correction : _v1_F) (_v7_otherHigh : _v1_F) (_v8_otherLow : _v1_F) (_v11_sameDifference : ((∀ (_v9_first : _v1_F), ((∀
    (_v10_second : _v1_F), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v9_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v10_second)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v9_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v10_second)))) : Prop)) : Prop)) (_v12_leadingAgreement :
    (_v7_otherHigh = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction)))
    (_v13_lowerAgreement : (_v8_otherLow = _v5_low)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other
    _v7_otherHigh (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) _v6_correction)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v5_low) _v6_correction)) (fun (_v14_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) _v14_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v5_low) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction)) (fun
    (_v15_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) _v15_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high _v6_correction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) (fun
    (_v16_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) _v16_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high _v6_correction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow)) (fun
    (_v17_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) _v17_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow)) (fun (_v18_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v8_otherLow)) _v18_changed)) (_v11_sameDifference
    _v7_otherHigh _v8_otherLow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow)) (@Eq.ndrec _v1_F _v7_otherHigh (fun
    (_v19_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v7_otherHigh
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v19_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction) _v12_leadingAgreement))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high _v6_correction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) (@Eq.ndrec
    _v1_F _v8_otherLow (fun (_v20_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v8_otherLow))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high _v6_correction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v20_changed)))) rfl
    _v5_low _v13_lowerAgreement)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high _v6_correction))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v4_high _v6_correction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v5_low) _v6_correction)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_comm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low) _v4_high _v6_correction))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v4_high (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) _v6_correction) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring _v4_high (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) _v6_correction) (fun
    (_v21_changed : _v1_F) => (@Eq _v1_F _v21_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low)) _v6_correction))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v4_high
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v5_low) _v6_correction)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_F _v2_ring _v4_high
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_low) _v6_correction)))

def shiftedNodeProduct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_generator
    : _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))

theorem shiftedProductStep (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_generator : _v1_F) (_v4_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((shiftedNodeProduct _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound) _v5_exponent) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v3_generator _v4_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring
    _v3_generator _v4_bound _v5_exponent)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)) (nodeFactors _v1_F
    _v2_ring _v3_generator _v4_bound))) (fun (_v6_changed : _v1_F) => (@Eq _v1_F (shiftedNodeProduct _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound) _v5_exponent) _v6_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (nodeFactors _v1_F _v2_ring
    _v3_generator _v4_bound)) (fun (_v7_changed : _v1_F) => (@Eq _v1_F (shiftedNodeProduct _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound) _v5_exponent) _v7_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound)) (fun (_v8_changed : _v1_F) => (@Eq _v1_F
    (shiftedNodeProduct _v1_F _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)
    _v5_exponent) _v8_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (nodeFactors _v1_F _v2_ring _v3_generator
    _v4_bound)) (fun (_v9_changed : _v1_F) => (@Eq _v1_F _v9_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (nodeFactors _v1_F _v2_ring _v3_generator
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (nodeFactors _v1_F _v2_ring
    _v3_generator _v4_bound)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (fun (_v10_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (nodeFactors _v1_F _v2_ring _v3_generator
    _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v10_changed (nodeFactors _v1_F _v2_ring
    _v3_generator _v4_bound)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (fun (_v11_changed
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) _v11_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (fun (_v12_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) _v12_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (fun (_v13_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) _v13_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun (_v14_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) _v14_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v15_changed
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring _v15_changed)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_generator _v5_exponent)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (fun (_v16_changed : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v16_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (fun (_v17_changed : _v1_F) => (@Eq _v1_F _v17_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add
    _v1_F _v2_ring _v3_generator _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)) (nodeFactors _v1_F _v2_ring
    _v3_generator _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)) (nodeFactors _v1_F _v2_ring
    _v3_generator _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent) (nodeFactors _v1_F
    _v2_ring _v3_generator _v4_bound)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent)) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound)) (fun (_v18_changed : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v5_exponent)) (nodeFactors _v1_F
    _v2_ring _v3_generator _v4_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_exponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_bound))) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))
    _v18_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v5_exponent) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v3_generator _v5_exponent) (nodeFactors _v1_F _v2_ring _v3_generator _v4_bound))))

theorem monicProductTransfersCorrection (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_other : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_generator : _v1_F) (_v5_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sameDifference : ((∀ (_v6_first : _v1_F), ((∀ (_v7_second : _v1_F),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other _v6_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v3_other _v7_second)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v6_first
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v7_second)))) : Prop)) : Prop)) : ((∀ (_v9_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v10_correction : _v1_F), ((∀ (_v13_lower : ((∀ (_v11_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v12_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v11_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_offset (nodeDegreeMinusTwo _v5_bound)))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v11_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v11_power))) : Prop)) : Prop)), ((∀
    (_v14_leading : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_offset (nodeDegreeMinusTwo _v5_bound))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v9_offset (nodeDegreeMinusTwo _v5_bound)))
    _v10_correction))), ((shiftedNodeProduct _v1_F _v3_other _v4_generator _v5_bound _v9_offset) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v5_bound
    _v9_offset) _v10_correction))) : Prop)) : Prop)) : Prop)) : Prop) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v17_correction : _v1_F), ((∀ (_v20_lower : ((∀
    (_v18_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v19_below :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v18_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_offset
    (nodeDegreeMinusTwo _v15_index)))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator
    _v18_power) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v18_power))) : Prop)) :
    Prop)), ((∀ (_v21_leading : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_offset (nodeDegreeMinusTwo _v15_index))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v16_offset (nodeDegreeMinusTwo _v15_index)))
    _v17_correction))), ((shiftedNodeProduct _v1_F _v3_other _v4_generator _v15_index _v16_offset) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v15_index _v16_offset) _v17_correction))) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v22_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_correction : _v1_F) => (fun (_v26_lower : ((∀ (_v24_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v25_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v24_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_offset (nodeDegreeMinusTwo
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v3_other _v4_generator _v24_power) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator
    _v24_power))) : Prop)) : Prop)) => (fun (_v27_leading : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other
    _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_offset (nodeDegreeMinusTwo
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_offset (nodeDegreeMinusTwo
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v23_correction))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator _v22_offset) _v23_correction) (fun (_v28_changed : _v1_F) => (@Eq _v1_F (shiftedNodeProduct _v1_F
    _v3_other _v4_generator rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_offset) _v28_changed)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v22_offset) (fun (_v29_changed : _v1_F) =>
    (@Eq _v1_F (shiftedNodeProduct _v1_F _v3_other _v4_generator rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v22_offset) _v29_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v3_other
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v22_offset))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator _v22_offset) _v23_correction) _v27_leading) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_offset)
    _v23_correction) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator
    _v22_offset) (fun (_v30_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v22_offset) _v23_correction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v30_changed _v23_correction))) rfl (shiftedNodeProduct
    _v1_F _v2_ring _v4_generator rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_offset) (@Eq.ndrec _v1_F
    (shiftedNodeProduct _v1_F _v2_ring _v4_generator rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_offset) (fun
    (_v31_changed : _v1_F) => (@Eq _v1_F _v31_changed (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_offset))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v4_generator _v22_offset) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v22_offset))))))))) (fun (_v32_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_induction : ((∀ (_v33_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v34_correction : _v1_F), ((∀ (_v37_lower : ((∀ (_v35_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v36_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v35_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_offset (nodeDegreeMinusTwo _v32_previous)))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v35_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v35_power))) : Prop)) : Prop)), ((∀
    (_v38_leading : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_offset (nodeDegreeMinusTwo _v32_previous))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_offset (nodeDegreeMinusTwo _v32_previous)))
    _v34_correction))), ((shiftedNodeProduct _v1_F _v3_other _v4_generator _v32_previous _v33_offset) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous _v33_offset) _v34_correction))) : Prop)) : Prop)) : Prop)) : Prop)) => (fun (_v40_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v41_correction : _v1_F) => (fun (_v44_lower : ((∀ (_v42_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀ (_v43_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v42_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v42_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v42_power))) : Prop)) : Prop)) => (fun
    (_v45_leading : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))) _v41_correction))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous _v40_offset))) _v41_correction) (fun (_v46_changed : _v1_F) => (@Eq _v1_F (shiftedNodeProduct _v1_F _v3_other
    _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) _v40_offset) _v46_changed)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_other (shiftedNodeProduct _v1_F _v3_other _v4_generator
    _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v3_other (shiftedNodeProduct _v1_F _v3_other _v4_generator _v32_previous _v40_offset))) (fun (_v47_changed : _v1_F) =>
    (@Eq _v1_F (shiftedNodeProduct _v1_F _v3_other _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous) _v40_offset) _v47_changed)) (shiftedProductStep _v1_F _v3_other _v4_generator _v32_previous _v40_offset)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous _v40_offset))) _v41_correction) (differenceKeepsLeadingCorrection _v1_F _v2_ring _v3_other (shiftedNodeProduct
    _v1_F _v2_ring _v4_generator _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous _v40_offset) _v41_correction (shiftedNodeProduct _v1_F _v3_other _v4_generator _v32_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous))) (shiftedNodeProduct _v1_F _v3_other _v4_generator _v32_previous _v40_offset) _v8_sameDifference
    (_v39_induction (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) _v41_correction (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (fun (_v48_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v49_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((∀
    (_v50_below : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v49_power _v48_changed)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other _v4_generator _v49_power) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v49_power))) : Prop)) : Prop)) _v44_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (fun (_v51_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous) (nodeDegreeMinusTwo _v32_previous)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (fun (_v52_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v3_other
    _v4_generator _v52_changed) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator _v52_changed) _v41_correction)))
    _v45_leading (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (fun (_v53_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v53_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous) (nodeDegreeMinusTwo _v32_previous))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous _v40_offset)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v54_changed : _v1_F) => (@Eq _v1_F
    (shiftedNodeProduct _v1_F _v3_other _v4_generator _v32_previous _v40_offset) _v54_changed)) (_v39_induction _v40_offset
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v55_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v56_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v55_power (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))) => (_v44_lower
    _v55_power (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v55_power) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) _v56_within
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo _v32_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo _v32_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    _v32_previous)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (fun (_v57_changed
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo _v32_previous))) _v57_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_offset)
    (nodeDegreeMinusTwo _v32_previous)) (fun (_v58_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v58_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v40_offset _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v40_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v32_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo _v32_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v40_offset (nodeDegreeMinusTwo
    _v32_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous) (nodeDegreeMinusTwo _v32_previous)))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    _v32_previous))) (fun (_v59_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v3_other _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    _v59_changed)) (_v44_lower (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous)) (nodeDegreeMinusTwo _v32_previous)) (fun (_v60_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous))) _v60_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_offset) (nodeDegreeMinusTwo _v32_previous)) (fun (_v61_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v61_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddLeftMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v40_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)) (nodeDegreeMinusTwo _v32_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v40_offset _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v40_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v32_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (nodeDegreeMinusTwo _v32_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v40_offset (nodeDegreeMinusTwo
    _v32_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v40_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v32_previous) (nodeDegreeMinusTwo _v32_previous)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v62_changed : _v1_F) => (@Eq _v1_F _v62_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo _v32_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset (nodeDegreeMinusTwo
    _v32_previous))))))) (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous _v40_offset)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous _v40_offset))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F
    _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) _v40_offset) _v41_correction)
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring
    _v4_generator _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous _v40_offset))) (fun (_v63_changed : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous _v40_offset))) _v41_correction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v63_changed _v41_correction))) rfl (shiftedNodeProduct
    _v1_F _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) _v40_offset) (@Eq.ndrec
    _v1_F (shiftedNodeProduct _v1_F _v2_ring _v4_generator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous)
    _v40_offset) (fun (_v64_changed : _v1_F) => (@Eq _v1_F _v64_changed (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous) _v40_offset))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator
    _v32_previous (rdpc.MatrixMultiplicationExponent.FiniteData.add _v40_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v32_previous))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (shiftedNodeProduct _v1_F _v2_ring _v4_generator _v32_previous _v40_offset))) (shiftedProductStep _v1_F
    _v2_ring _v4_generator _v32_previous _v40_offset)))))))))) _v5_bound)

theorem actualInterpolationMonicProductTransfersCorrection (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeCorrection _v1_F _v2_ring _v3_bound))) :=
  (monicProductTransfersCorrection
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (actualInterpolationRingsHaveTheSameDifference _v1_F _v2_ring _v3_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeCorrection _v1_F _v2_ring _v3_bound)
    (actualInterpolationLowerPowersAgree _v1_F _v2_ring _v3_bound) (actualInterpolationLeadingPowerReadsTheCorrection _v1_F
    _v2_ring _v3_bound))

theorem factorActsBySubtraction (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_generator : _v1_F) (_v4_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_column : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v5_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_exponent) _v5_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    _v5_column))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_exponent) _v5_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v5_column))) (fun (_v6_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v5_column) _v6_changed)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_exponent) _v5_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)) _v5_column)) (fun (_v7_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v5_column) _v7_changed)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)) _v5_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring _v3_generator _v4_exponent) _v5_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v5_column))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)) _v5_column) (fun (_v8_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent) _v5_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) _v5_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent) _v5_column)
    _v8_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v5_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v5_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent) _v5_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v5_column)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v5_column) (fun (_v9_changed : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent) _v5_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v5_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring _v3_generator _v4_exponent) _v5_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v9_changed)))) rfl _v5_column
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring _v5_column)))

theorem shiftInsteadOfMultiplyingByPower (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_column :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v5_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power) _v5_column)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power)) (fun (_v6_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v5_column) _v6_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)))) (fun (_v7_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v5_column) _v7_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)))) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v5_column) _v8_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v5_column (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v5_column)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power _v9_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo))) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v10_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo))))) rfl _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPowerCommutesWithProduct
    _v1_F _v2_ring _v3_dimensionMinusTwo _v4_power _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo))) (fun (_v11_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column _v11_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power) (fun (_v12_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v12_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo _v4_power (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionGeneratorPowersAreItsOrbit
    _v1_F _v2_ring _v3_dimensionMinusTwo _v4_power)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power) _v5_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v5_column (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_power)))

theorem factorColumnComputesProduct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_dimensionMinusTwo : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo _v4_bound) =
    (nodeFactors (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v4_bound)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo _v5_index) = (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v5_index))) rfl (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction : ((factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo
    _v6_previous) = (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))) (fun (_v8_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) _v8_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))) (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) _v9_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo _v6_previous) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) (factorColumn _v1_F _v2_ring
    _v3_dimensionMinusTwo _v6_previous)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (factorColumn _v1_F _v2_ring _v3_dimensionMinusTwo _v6_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) _v10_changed)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v10_changed)))) rfl (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous) _v7_induction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous)) (fun (_v11_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) _v11_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (shiftInsteadOfMultiplyingByPower _v1_F _v2_ring _v3_dimensionMinusTwo (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous)))) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (fun (_v12_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo))) _v12_changed (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous))) (factorActsBySubtraction
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_dimensionMinusTwo)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_dimensionMinusTwo)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_dimensionMinusTwo))) _v6_previous)))))) _v4_bound)

theorem shiftedNodeProductReadsTheCompanionPower (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) = (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)) (fun (_v4_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) _v4_changed)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (factorColumn _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound) (fun (_v5_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_changed)))
    rfl (nodeFactors (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)
    (factorColumnComputesProduct _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (shiftInsteadOfMultiplyingByPower _v1_F _v2_ring (nodeDegreeMinusTwo
    _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)))

theorem companionPowerReadsTheShiftedNodeProduct (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (fun (_v4_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) _v4_changed
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)))) rfl (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (shiftedNodeProductReadsTheCompanionPower _v1_F _v2_ring _v3_bound))

theorem correctionPreservesTheCompanionPowerReadback (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeCorrection _v1_F _v2_ring _v3_bound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v4_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeCorrection _v1_F _v2_ring _v3_bound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) _v4_changed (nodeCorrection _v1_F _v2_ring _v3_bound)))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (companionPowerReadsTheShiftedNodeProduct _v1_F _v2_ring _v3_bound))

theorem correctedCompanionPowerReadsTheCyclicProduct (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeCorrection _v1_F _v2_ring _v3_bound)) (fun (_v4_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_changed)) (actualInterpolationMonicProductTransfersCorrection
    _v1_F _v2_ring _v3_bound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound))
    (correctionPreservesTheCompanionPowerReadback _v1_F _v2_ring _v3_bound))

theorem nodeProductIsOne (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound)) (fun (_v4_stepTarget :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (shiftedNodeProduct
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_stepTarget)) (correctedCompanionPowerReadsTheCyclicProduct _v1_F
    _v2_ring _v3_bound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))))) (fun (_v5_stepTarget :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (nodeCorrection _v1_F _v2_ring _v3_bound)) _v5_stepTarget))
    (actualInterpolationCorrectionReadsTheCompanionNegative _v1_F _v2_ring _v3_bound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) (fun (_v6_stepTarget :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))))) _v6_stepTarget)) (addingTheCorrectionGivesOne
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.companionShiftPower _v1_F _v2_ring
    (nodeDegreeMinusTwo _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (factorColumn
    _v1_F _v2_ring (nodeDegreeMinusTwo _v3_bound) _v3_bound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))) (actualInterpolationUnitReadsTheSame _v1_F
    _v2_ring _v3_bound))))

def nodeGapUnit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_gap : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_gap)) (_v6_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_gap _v3_bound)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v4_gap)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)))))) :=
  (inverseFromFactorList
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeProductIsOne _v1_F _v2_ring _v3_bound)) _v4_gap _v5_positive
    _v6_within)

def nodeGeneratorUnit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))) :=
  (rightFactorInverse (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) (PSigma.mk (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)) (fun (_v4_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v4_changed))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (nodeFactors
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))) (nodeProductIsOne _v1_F _v2_ring _v3_bound))))

def nodeDifferenceInverse (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_within
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_bound))) (_v6_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) (_v7_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) (_v8_distinct : (((_v6_first = _v7_second) → False) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_first))))) :=
  (inverseOfDistinctPowerDifference
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) _v3_bound (nodeGeneratorUnit _v1_F
    _v2_ring _v3_bound) (nodeGapUnit _v1_F _v2_ring _v3_bound) _v4_size _v5_within _v6_first _v7_second _v8_distinct)

def basisNodeDifferenceUnit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_bound))) (_v6_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_size)) (_v8_distinct : (((_v6_first = _v7_second) → False) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v7_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_first)))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v7_second)) (fun (_v9_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) _v9_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_first))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_first)) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v7_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) _v10_changed)))) (nodeDifferenceInverse _v1_F
    _v2_ring _v3_bound _v4_size _v5_within _v6_first _v7_second _v8_distinct) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_first) (basisNodeIsPower _v1_F _v2_ring _v3_bound _v4_size _v5_within _v6_first)) (basisNode _v1_F _v2_ring
    _v3_bound _v4_size _v5_within _v7_second) (basisNodeIsPower _v1_F _v2_ring _v3_bound _v4_size _v5_within _v7_second))

def basisNodeUnit (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_bound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_size (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_bound))) (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)) :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) (basisNode _v1_F _v2_ring _v3_bound _v4_size
    _v5_within _v6_index)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)) (fun (_v7_changed :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound)) _v7_changed))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.explicitCompanionUnitPower
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ring (nodeDegreeMinusTwo _v3_bound) (nodeShift _v1_F _v2_ring _v3_bound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.columnBasisVector _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v3_bound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (nodeDegreeMinusTwo _v3_bound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (nodeDegreeMinusTwo _v3_bound)))) (nodeGeneratorUnit _v1_F _v2_ring
    _v3_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_size _v6_index)) (basisNode _v1_F _v2_ring _v3_bound
    _v4_size _v5_within _v6_index) (basisNodeIsPower _v1_F _v2_ring _v3_bound _v4_size _v5_within _v6_index))

def assembleNodeGrids (_v1_F : Type) (_v2_ground : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstLast : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondLast :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_firstFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_firstLast _v5_bound)) (_v7_secondFits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_secondLast _v5_bound)) : (TwoNodeGrids _v1_F _v2_ground _v3_firstLast
    _v4_secondLast) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.CoefficientColumn _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v5_bound)))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoefficientRing _v1_F
    _v2_ground (nodeDegreeMinusTwo _v5_bound) (nodeShift _v1_F _v2_ground _v5_bound)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicGroundEmbedding _v1_F
    _v2_ground (nodeDegreeMinusTwo _v5_bound) (nodeShift _v1_F _v2_ground _v5_bound)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicGroundRetraction _v1_F
    _v2_ground (nodeDegreeMinusTwo _v5_bound) (nodeShift _v1_F _v2_ground _v5_bound)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v5_bound))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CoefficientCompanion.cyclicCoordinateFrame _v1_F
    _v2_ground (nodeDegreeMinusTwo _v5_bound) (nodeShift _v1_F _v2_ground _v5_bound)) (PSigma.mk (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstLast))) =>
    (basisNode _v1_F _v2_ground _v5_bound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstLast)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v3_firstLast _v5_bound _v6_firstFits) _v8_index)) (PSigma.mk (fun
    (_v9_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstLast))) => (fun (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstLast))) => (fun (_v11_distinct : (((_v9_first = _v10_second) →
    False) : Prop)) => (basisNodeDifferenceUnit _v1_F _v2_ground _v5_bound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstLast) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v3_firstLast _v5_bound _v6_firstFits) _v9_first
    _v10_second _v11_distinct)))) (PSigma.mk (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))) => (basisNode _v1_F _v2_ground _v5_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v4_secondLast _v5_bound _v7_secondFits) _v12_index)) (PSigma.mk
    (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_secondLast))) => (basisNodeUnit _v1_F _v2_ground _v5_bound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_secondLast) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v4_secondLast _v5_bound _v7_secondFits)
    _v13_index)) (fun (_v14_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))) => (fun (_v15_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))) =>
    (fun (_v16_distinct : (((_v14_first = _v15_second) → False) : Prop)) => (basisNodeDifferenceUnit _v1_F _v2_ground _v5_bound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v4_secondLast _v5_bound _v7_secondFits) _v15_second _v14_first
    (fun (_v17_equality : (_v15_second = _v14_first)) => (_v16_distinct (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))
    _v15_second (fun (_v18_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_secondLast))
    _v18_changed _v15_second)) rfl _v14_first _v17_equality)))))))))))))))))

def twoNodeGrids (_v1_F : Type) (_v2_ground : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstLast :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondLast : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (TwoNodeGrids _v1_F _v2_ground _v3_firstLast _v4_secondLast) :=
  (assembleNodeGrids _v1_F _v2_ground _v3_firstLast _v4_secondLast (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat
    _v3_firstLast _v4_secondLast) (And.left (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat_spec _v3_firstLast
    _v4_secondLast)) (And.left (And.right (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat_spec _v3_firstLast
    _v4_secondLast))))

theorem theActualInterpolationTriangleIsBoundedByTheSquareOfItsNodeBound (_v1_numberOfNodesToCover :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (nodeDegreeMinusTwo
    _v1_numberOfNodesToCover) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfNodesToCover
    _v1_numberOfNodesToCover)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_midpointNodeCardinality :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (nodeDegreeMinusTwo
    _v2_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_midpointNodeCardinality
    _v2_midpointNodeCardinality))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v3_midpointNodeCardinality :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_previousTriangleBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (nodeDegreeMinusTwo _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_midpointNodeCardinality _v3_midpointNodeCardinality))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality)) (fun (_v5_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) (nodeDegreeMinusTwo
    _v3_midpointNodeCardinality)) _v5_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) _v3_midpointNodeCardinality)) (fun
    (_v6_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) (nodeDegreeMinusTwo
    _v3_midpointNodeCardinality)) _v6_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) (nodeDegreeMinusTwo _v3_midpointNodeCardinality))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_midpointNodeCardinality
    _v3_midpointNodeCardinality)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) (nodeDegreeMinusTwo
    _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_midpointNodeCardinality
    _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)) _v4_previousTriangleBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_midpointNodeCardinality _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v3_midpointNodeCardinality
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) _v3_midpointNodeCardinality
    _v3_midpointNodeCardinality (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_midpointNodeCardinality
    _v3_midpointNodeCardinality rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v3_midpointNodeCardinality)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)) (fun (_v7_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v7_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality) _v3_midpointNodeCardinality)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_midpointNodeCardinality))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_midpointNodeCardinality) _v3_midpointNodeCardinality))))) _v1_numberOfNodesToCover)

theorem theActualNodeGridCoefficientDegreeIsBoundedByTheEnlargedNodeSquare (_v1_numberOfNodesToCover :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (nodeDegreeMinusTwo _v1_numberOfNodesToCover))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v2_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add (nodeDegreeMinusTwo
    _v1_numberOfNodesToCover) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (nodeDegreeMinusTwo _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfNodesToCover _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (nodeDegreeMinusTwo _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfNodesToCover _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (theActualInterpolationTriangleIsBoundedByTheSquareOfItsNodeBound _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numberOfNodesToCover _v1_numberOfNodesToCover) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numberOfNodesToCover _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_numberOfNodesToCover)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v3_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    _v1_numberOfNodesToCover) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v4_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numberOfNodesToCover)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_numberOfNodesToCover
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_numberOfNodesToCover (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

theorem theCoefficientDegreeActuallyProducedByTwoNodeGridsUsesItsRealNodeBound (_v1_groundCarrier : Type) (_v2_groundRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_groundCarrier)) (_v3_firstNodeBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondNodeBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (twoNodeGrids
    _v1_groundCarrier _v2_groundRing _v3_firstNodeBound _v4_secondNodeBound))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v3_firstNodeBound _v4_secondNodeBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v3_firstNodeBound _v4_secondNodeBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :=
  (theActualNodeGridCoefficientDegreeIsBoundedByTheEnlargedNodeSquare (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v3_firstNodeBound _v4_secondNodeBound))

theorem theActualTwoGridDegreeFitsTheSixteenBitPerBlockEnvelope (_v1_groundCarrier : Type) (_v2_groundCoefficientRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_groundCarrier)) (_v3_actualScheduleBlock :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstGridLastNode : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_actualBlockAtLeastSixtyFour : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (_v6_firstGridLastNodeFitsTheActualBlock : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (twoNodeGrids
    _v1_groundCarrier _v2_groundCoefficientRing _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v3_actualScheduleBlock))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (twoNodeGrids _v1_groundCarrier _v2_groundCoefficientRing _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat
    _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v3_actualScheduleBlock)) (theCoefficientDegreeActuallyProducedByTwoNodeGridsUsesItsRealNodeBound _v1_groundCarrier
    _v2_groundCoefficientRing _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))) (fun (_v7_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat
    _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v7_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat
    _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v8_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v8_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)) ((And.right (And.right
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat_spec _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) _v6_firstGridLastNodeFitsTheActualBlock (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (fun (_v9_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))) _v9_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_actualScheduleBlock
    _v3_actualScheduleBlock rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.dyadic_power_dominates_successor _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualBlockAtLeastSixtyFour)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_actualScheduleBlock) (fun (_v10_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock) _v10_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.recurrencePowMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerFlatten
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (fun (_v11_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) _v11_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock))) (fun (_v12_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) _v12_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (fun (_v13_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) _v13_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))) (fun (_v14_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) _v14_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (fun (_v15_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock)) (fun (_v16_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_rewrittenNaturally))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock) (fun (_v17_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (fun (_v18_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v18_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (fun (_v19_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v19_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (fun (_v20_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) _v20_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_actualScheduleBlock (fun (_v21_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v21_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (fun (_v22_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock))) rfl _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) (fun (_v23_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v23_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_actualBlockAtLeastSixtyFour) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (fun (_v24_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v24_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_actualScheduleBlock)) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v3_actualScheduleBlock))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v25_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v25_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v26_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v26_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v27_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v27_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))) (fun (_v28_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v28_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))) (fun (_v29_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)))) _v29_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v30_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v30_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (fun (_v31_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) _v31_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v32_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v32_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) _v3_actualScheduleBlock) (fun
    (_v33_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v33_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_actualBlockAtLeastSixtyFour)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock)) (fun (_v34_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) _v3_actualScheduleBlock) _v34_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_actualScheduleBlock (fun (_v35_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) _v35_rewrittenNaturally))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (fun (_v36_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v36_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock))) rfl _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (fun (_v37_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v37_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat
    _v4_firstGridLastNode (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v38_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v38_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)) ((And.right (And.right
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.maxNat_spec _v4_firstGridLastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) _v6_firstGridLastNodeFitsTheActualBlock (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (fun (_v39_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock))) _v39_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_actualScheduleBlock
    _v3_actualScheduleBlock rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.dyadic_power_dominates_successor _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualBlockAtLeastSixtyFour)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_actualScheduleBlock) (fun (_v40_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_actualScheduleBlock) _v40_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.recurrencePowMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerFlatten
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (fun (_v41_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) _v41_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock))) (fun (_v42_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) _v42_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (fun (_v43_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) _v43_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))) (fun (_v44_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) _v44_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (fun (_v45_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v45_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_actualScheduleBlock)) (fun (_v46_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_rewrittenNaturally))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock) (fun (_v47_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_actualScheduleBlock))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))) (fun (_v48_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v48_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (fun (_v49_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v49_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) (fun (_v50_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)) _v50_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_actualScheduleBlock (fun (_v51_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v51_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (fun (_v52_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v52_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock))) rfl _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) (fun (_v53_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v53_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v3_actualScheduleBlock)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_actualBlockAtLeastSixtyFour) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (fun (_v54_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v54_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_actualScheduleBlock)) _v3_actualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v3_actualScheduleBlock))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v55_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v55_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v56_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v56_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v57_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v57_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))) (fun (_v58_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) _v58_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))) (fun (_v59_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)))) _v59_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (fun (_v60_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v60_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))) (fun (_v61_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) _v61_rewrittenNaturally))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v62_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v62_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) _v3_actualScheduleBlock) (fun
    (_v63_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v63_rewrittenNaturally)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_actualBlockAtLeastSixtyFour)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock)) (fun (_v64_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) _v3_actualScheduleBlock) _v64_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_actualScheduleBlock (fun (_v65_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v3_actualScheduleBlock) _v65_rewrittenNaturally))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock) (fun (_v66_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock))) rfl _v3_actualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock) (fun (_v67_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v67_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_actualScheduleBlock))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))) (fun (_v68_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))) _v68_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))) (fun (_v69_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v69_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v3_actualScheduleBlock)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock)) (fun (_v70_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v70_rewrittenNaturally))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v3_actualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v3_actualScheduleBlock) (fun (_v71_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v71_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v3_actualScheduleBlock))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_actualScheduleBlock)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_actualScheduleBlock))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra

end

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra

-- The last grid index can be exponential in the block size. Evaluate
-- the triangular degree without traversing the grid.
private def triangularDegree (n : Nat) := n * (n+1) / 2

@[csimp] private theorem compileNodeDegree : @nodeDegreeMinusTwo = triangularDegree := by
  have plus (a b : Nat) : FiniteData.add a b = a+b := by
    induction b with
    | zero => rfl
    | succ b ih => exact congrArg Nat.succ ih
  have twice (n : Nat) : nodeDegreeMinusTwo n * 2 = n * (n+1) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change FiniteData.add (n+1) (nodeDegreeMinusTwo n) * 2 = (n+1) * (n+1+1)
      rw [plus, Nat.add_mul, ih, Nat.mul_succ (n+1) (n+1), Nat.add_mul n 1 (n+1), Nat.one_mul]
      rw [Nat.mul_two, Nat.add_comm (n+1+(n+1)), Nat.add_assoc (n*(n+1)) (n+1) (n+1)]
  funext n
  unfold triangularDegree
  rw [← twice, Nat.mul_div_cancel _ (by decide : 0 < 2)]

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra
