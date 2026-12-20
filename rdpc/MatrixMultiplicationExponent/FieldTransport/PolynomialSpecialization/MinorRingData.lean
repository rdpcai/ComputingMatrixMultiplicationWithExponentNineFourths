import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData

def appendRow (_v1_F : Type) (_v2_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v2_columns)) (_v4_rhs : _v1_F) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_columns))
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v6_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_length)), (∀ (_v7_rhs : _v1_F),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_length))))) (fun (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v9_rhs : _v1_F) => (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v9_rhs))) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_induction : (∀ (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_previous)), (∀ (_v13_rhs : _v1_F),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previous))))) => (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (fun (_v16_rhs : _v1_F) => (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous)))) => (xmlSumElim% ((fun (_v18_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) =>
    (_v14_induction (fun (_v19_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v15_row
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_column))) _v16_rhs _v18_tailIndex))) ((fun
    (_v20_headIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (_v15_row (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v17_index)))))))) _v2_columns) _v3_row _v4_rhs)

end rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData

end

namespace rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData

-- Delay the descent until a particular column is read. Constructing an appended
-- row then stores just its two sources, without a closure at every old column.
private def readAugmented (F : Type) :
    (n : Nat) → (FiniteData.Fin n → F) → F → FiniteData.Fin (n+1) → F
  | 0, _, rhs, _ => rhs
  | n+1, row, _, .fzero _ => row (.fzero n)
  | n+1, row, rhs, .fsucc _ i =>
    readAugmented F n (fun j => row (.fsucc n j)) rhs i

@[csimp] private theorem compileAppendRow : @appendRow = readAugmented := by
  funext F n
  induction n with
  | zero => rfl
  | succ n ih =>
    funext row rhs i
    cases i with
    | fzero => rfl
    | fsucc _ j => exact congrFun (congrFun (congrFun ih (fun k => row (.fsucc n k))) rhs) j

end rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData
