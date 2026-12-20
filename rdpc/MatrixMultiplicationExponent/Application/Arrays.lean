import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

local macro_rules
  | `(inductive $typeName:ident ($element:ident : Type) : Type where
      | $nilName:ident : ($nilType:ident $nilElement:ident)
      | $consName:ident ($_head:ident : $headType:ident) ($_tail:ident : ($tailType:ident $tailElement:ident)) : ($consType:ident $consElement:ident)) =>
    if typeName.getId == `Items && nilName.getId == `nil && consName.getId == `cons &&
       nilType.getId == typeName.getId && tailType.getId == typeName.getId &&
       consType.getId == typeName.getId && nilElement.getId == element.getId &&
       headType.getId == element.getId && tailElement.getId == element.getId &&
       consElement.getId == element.getId then
      let nil := Lean.mkIdentFrom nilName (typeName.getId ++ nilName.getId)
      let cons := Lean.mkIdentFrom consName (typeName.getId ++ consName.getId)
      let recursor := Lean.mkIdentFrom typeName (typeName.getId ++ `rec)
      `(abbrev $typeName := _root_.List
        @[match_pattern] abbrev $nil := @_root_.List.nil
        @[match_pattern] abbrev $cons := @_root_.List.cons
        noncomputable abbrev $recursor := @_root_.List.rec)
    else Lean.Macro.throwUnsupported
  | `(inductive $typeName:ident ($element:ident : Type) : Type where
      | $makeName:ident ($_payload:ident : ($items:ident $itemType:ident)) : ($result:ident $resultType:ident)) =>
    if typeName.getId == `Array && makeName.getId == `mk && items.getId == `Items &&
       itemType.getId == element.getId && result.getId == typeName.getId &&
       resultType.getId == element.getId then
      let make := Lean.mkIdentFrom makeName (typeName.getId ++ makeName.getId)
      let recursor := Lean.mkIdentFrom typeName (typeName.getId ++ `rec)
      `(abbrev $typeName := _root_.Array
        @[match_pattern] abbrev $make := @_root_.Array.mk
        noncomputable abbrev $recursor := @_root_.Array.rec)
    else Lean.Macro.throwUnsupported

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.Arrays

inductive Items (_v1_A : Type) : Type where
  | nil : (Items _v1_A)
  | cons (_v2_head : _v1_A) (_v3_tail : (Items _v1_A)) : (Items _v1_A)

def runItems.{u,v} : type_of% (@Items.rec.{u,v})
  | _p0, _motive, _case0, _case1, .nil => _case0
  | _p0, _motive, _case0, _case1, .cons x0 x1 => _case1 x0 x1 (@runItems _p0 _motive _case0 _case1 x1)

@[csimp] theorem compileItemsRec : @Items.rec = @runItems := by
  funext _p0 _motive _case0 _case1 x
  induction x <;> simp_all [Items.rec, runItems]

inductive Array (_v1_A : Type) : Type where
  | mk (_v2_items : (Items _v1_A)) : (Array _v1_A)

def runArray.{u,v} : type_of% (@Array.rec.{u,v})
  | _p0, _motive, _case0, .mk x0 => _case0 x0

@[csimp] theorem compileArrayRec : @Array.rec = @runArray := by
  funext _p0 _motive _case0 x
  cases x <;> rfl

inductive SameSize  : (_v1_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → (_v2_expected : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → Type where
  | same : (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → ((SameSize) _v3_length _v3_length)

def runSameSize.{u} : type_of% (@SameSize.rec.{u})
  | _motive, _case0, _, _, .same x0 => _case0 x0

@[csimp] theorem compileSameSizeRec : @SameSize.rec = @runSameSize := by
  funext _motive _case0 i0 i1 x
  cases x <;> rfl

def arrayItems (_v1_A : Type) (_v2_array : (Array _v1_A)) : (Items _v1_A) :=
  (@Array.rec _v1_A (fun (_v3_array : (Array _v1_A)) => (Items _v1_A)) (fun (_v4_items : (Items _v1_A)) => _v4_items) _v2_array)

def itemsSize (_v1_A : Type) (_v2_items : (Items _v1_A)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@Items.rec _v1_A (fun (_v3_items : (Items _v1_A)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v4_head : _v1_A) => (fun (_v5_tail : (Items _v1_A)) => (fun
    (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_length)))) _v2_items)

def size (_v1_A : Type) (_v2_array : (Array _v1_A)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@Array.rec _v1_A (fun (_v3_array : (Array _v1_A)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (fun (_v4_items : (Items _v1_A)) => (itemsSize _v1_A _v4_items)) _v2_array)

inductive SizedRows (_v1_A : Type) (_v2_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → (_v4_values : (Array (Array _v1_A))) → Type where
  | empty : ((SizedRows _v1_A _v2_columns) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((@Array.mk (Array _v1_A)) (@Items.nil (Array _v1_A))))
  | prepend : (_v5_head : (Array _v1_A)) → (_v6_tail : (Array (Array _v1_A))) → (_v7_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → (_v8_width : (SameSize (size _v1_A _v5_head) _v2_columns)) → (_v9_rest :
    ((SizedRows _v1_A _v2_columns) _v7_rows _v6_tail)) → ((SizedRows _v1_A _v2_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_rows) ((@Array.mk (Array _v1_A)) ((@Items.cons (Array _v1_A))
    _v5_head (arrayItems (Array _v1_A) _v6_tail))))

def runSizedRows.{u} : type_of% (@SizedRows.rec.{u})
  | _p0, _p1, _motive, _case0, _case1, _, _, .empty => _case0
  | _p0, _p1, _motive, _case0, _case1, _, _, .prepend x0 x1 x2 x3 x4 => _case1 x0 x1 x2 x3 x4 (@runSizedRows _p0 _p1 _motive _case0 _case1 _ _ x4)

@[csimp] theorem compileSizedRowsRec : @SizedRows.rec = @runSizedRows := by
  funext _p0 _p1 _motive _case0 _case1 i0 i1 x
  induction x <;> simp_all [runSizedRows]

abbrev Matrix (_v1_A : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v4_entries : (Array (Array _v1_A))) => (SizedRows _v1_A _v3_columns _v2_rows _v4_entries)))

def tabulateItems (_v1_A : Type) (_v2_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_entries : (∀ (_v3_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), _v1_A)) : (Items _v1_A) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_value : (∀ (_v6_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)), _v1_A)), (Items _v1_A)))
    (fun (_v9_entries : (∀ (_v8_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), _v1_A)) => (@Items.nil _v1_A)) (fun (_v10_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_writeTail : (∀ (_v12_value : (∀ (_v11_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)), _v1_A)), (Items _v1_A))) => (fun (_v15_entries : (∀
    (_v14_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_length))), _v1_A)) => ((@Items.cons _v1_A) (_v15_entries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v10_length)) (_v13_writeTail (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) =>
    (_v15_entries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_length _v16_index)))))))) _v2_length) _v4_entries)

def tabulate (_v1_A : Type) (_v2_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_entries : (∀ (_v3_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), _v1_A)) : (Array _v1_A) :=
  ((@Array.mk _v1_A) (tabulateItems _v1_A _v2_length _v4_entries))

def sameSizeSuccessor (_v1_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_size : (SameSize _v1_actual _v2_expected)) : (SameSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_actual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_expected)) :=
  (@SameSize.rec (fun (_v4_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_size : (SameSize _v4_actual _v5_expected)) => (SameSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_actual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_expected))) (fun (_v7_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (SameSize.same
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_length))) _v1_actual _v2_expected _v3_size)

def tabulateSize (_v1_A : Type) (_v2_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_entries : (∀ (_v3_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), _v1_A)) : (SameSize (size _v1_A (tabulate _v1_A _v2_length
    _v4_entries)) _v2_length) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_entries : (∀ (_v6_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)), _v1_A)), (SameSize
    (itemsSize _v1_A (tabulateItems _v1_A _v5_length _v7_entries)) _v5_length))) (fun (_v9_entries : (∀ (_v8_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), _v1_A)) =>
    (SameSize.same rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_sizeTail : (∀ (_v12_entries : (∀ (_v11_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)), _v1_A)), (SameSize (itemsSize _v1_A (tabulateItems _v1_A
    _v10_length _v12_entries)) _v10_length))) => (fun (_v15_entries : (∀ (_v14_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_length))),
    _v1_A)) => (sameSizeSuccessor (itemsSize _v1_A (tabulateItems _v1_A _v10_length (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) => (_v15_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_length _v16_index))))) _v10_length (_v13_sizeTail (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_length)) => (_v15_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_length _v17_index)))))))) _v2_length) _v4_entries)

def matrixFromView (_v1_A : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_entries : (∀ (_v4_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rows)), (∀ (_v5_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))) : (Matrix _v1_A _v2_rows _v3_columns) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (∀ (_v10_value : (∀ (_v8_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rows)), (∀ (_v9_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))), (Matrix _v1_A _v7_rows _v3_columns))) (fun
    (_v13_entries : (∀ (_v11_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v12_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_columns)), _v1_A))) => (PSigma.mk ((@Array.mk (Array _v1_A)) (@Items.nil (Array _v1_A))) (@SizedRows.empty _v1_A
    _v3_columns))) (fun (_v14_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_packTail : (∀ (_v17_value :
    (∀ (_v15_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rows)), (∀ (_v16_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))), (Matrix _v1_A _v14_rows _v3_columns))) => (fun
    (_v21_entries : (∀ (_v19_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_rows))), (∀ (_v20_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))) => ((fun (_v22_tail : (Matrix _v1_A _v14_rows
    _v3_columns)) => (PSigma.mk ((@Array.mk (Array _v1_A)) ((@Items.cons (Array _v1_A)) (tabulate _v1_A _v3_columns (_v21_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_rows))) (arrayItems (Array _v1_A) (PSigma.fst _v22_tail))))
    ((@SizedRows.prepend _v1_A _v3_columns) (tabulate _v1_A _v3_columns (_v21_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_rows))) (PSigma.fst _v22_tail) _v14_rows (tabulateSize _v1_A
    _v3_columns (_v21_entries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_rows))) (PSigma.snd _v22_tail))))
    (_v18_packTail (fun (_v23_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_rows)) => (_v21_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_rows _v23_row)))))))) _v2_rows) _v6_entries)

def checkedIndex (_v1_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_sameSize : (SameSize _v1_actual _v2_expected)) : (∀ (_v4_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_expected)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_actual)) :=
  (@SameSize.rec (fun (_v5_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sameSize : (SameSize _v5_actual _v6_expected)) => (∀ (_v8_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_expected)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_actual))) (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => _v10_index)) _v1_actual _v2_expected _v3_sameSize)

def getItems (_v1_A : Type) (_v2_items : (Items _v1_A)) : (∀ (_v3_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (itemsSize _v1_A _v2_items))), _v1_A) :=
  (@Items.rec _v1_A (fun (_v4_items : (Items _v1_A)) => (∀ (_v5_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (itemsSize _v1_A _v4_items))), _v1_A)) (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_A
    _v6_index)) (fun (_v7_head : _v1_A) => (fun (_v8_tail : (Items _v1_A)) => (fun (_v10_getTail : (∀ (_v9_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (itemsSize _v1_A _v8_tail))), _v1_A)) => (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (itemsSize _v1_A
    _v8_tail)))) => (xmlSumElim% ((fun (_v12_firstIndex : Unit) => _v7_head)) ((fun (_v13_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (itemsSize _v1_A _v8_tail))) => (_v10_getTail _v13_tailIndex)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (itemsSize _v1_A
    _v8_tail)) _v11_index))))))) _v2_items)

def get (_v1_A : Type) (_v2_array : (Array _v1_A)) : (∀ (_v3_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (size _v1_A _v2_array))), _v1_A) :=
  (@Array.rec _v1_A (fun (_v4_array : (Array _v1_A)) => (∀ (_v5_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (size
    _v1_A _v4_array))), _v1_A)) (fun (_v6_items : (Items _v1_A)) => (getItems _v1_A _v6_items)) _v2_array)

def matrixView (_v1_A : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_matrix : (Matrix _v1_A _v2_rows _v3_columns)) : (∀ (_v5_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rows)), (∀ (_v6_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A)) :=
  (@SizedRows.rec _v1_A _v3_columns (fun (_v7_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_values : (Array (Array
    _v1_A))) (_v9_shape : (SizedRows _v1_A _v3_columns _v7_rows _v8_values)) => (∀ (_v10_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rows)), (∀ (_v11_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v13_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_columns)), _v1_A) _v12_index)) (fun (_v14_head : (Array _v1_A)) => (fun (_v15_tail : (Array (Array _v1_A))) => (fun
    (_v16_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_width : (SameSize (size _v1_A _v14_head)
    _v3_columns)) => (fun (_v18_rest : (SizedRows _v1_A _v3_columns _v16_rows _v15_tail)) => (fun (_v21_getRest : (∀ (_v19_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_rows)), (∀ (_v20_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_A))) => (fun (_v22_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_rows))) =>
    (xmlSumElim% ((fun (_v23_firstRow : Unit) => (fun (_v24_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_columns)) => ((get _v1_A _v14_head) (checkedIndex (size _v1_A _v14_head) _v3_columns _v17_width _v24_column))))) ((fun
    (_v25_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_rows)) => (_v21_getRest _v25_tailRow)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_rows)
    _v22_row)))))))))) _v2_rows (PSigma.fst _v4_matrix) (PSigma.snd _v4_matrix))

end rdpc.MatrixMultiplicationExponent.Application.Arrays

end
