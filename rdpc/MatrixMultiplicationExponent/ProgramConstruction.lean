import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.ComplexityModels
import rdpc.MatrixMultiplicationExponent.ComplexityModels.ListBounds
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockCorrectness
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramCosts
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.PaddingPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction

abbrev MatrixRankDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound)

def blockPowerAlgorithm (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound)) (_v8_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent)) :=
  ((fun (_v9_program : (BlockPrograms.FixedMatrixProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rankBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v5_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v8_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent))) => ((fun (_v10_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v8_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent))) => _v10_algorithm) (PSigma.mk (PSigma.fst
    _v9_program) (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rankBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v5_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)))) (PSigma.mk (BlockPrograms.coefficientTable _v1_F
    _v2_ring _v3_rows _v5_inner _v4_columns _v6_rankBound _v7_decomposition) (PSigma.fst (PSigma.snd _v9_program)))) (fun
    (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows
    _v8_exponent))) => (fun (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent))) => ((PSigma.snd (PSigma.snd _v9_program))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_columns _v8_exponent)))) (PSigma.mk _v11_row _v12_column))))))))) (BlockPrograms.powerMatrixProgram _v3_rows _v5_inner
    _v4_columns _v6_rankBound _v8_exponent))

def padAlgorithm (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_largerColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows
    _v6_largerRows)) (_v10_innerLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_inner _v7_largerInner))
    (_v11_columnsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_columns _v8_largerColumns)) (_v12_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v6_largerRows _v7_largerInner _v8_largerColumns)) :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns) :=
  (PSigma.mk (PSigma.fst _v12_algorithm) (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (PSigma.fst (PSigma.snd _v12_algorithm)))) (PSigma.mk (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))))) =>
    (xmlSumElim% ((fun (_v14_newZero : Unit) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v15_oldConstant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))))
    => ((PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) _v15_oldConstant)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    (PSigma.fst (PSigma.snd _v12_algorithm)))) _v13_index)))) (PSigma.fst (InputPadding.paddingProgram (PSigma.fst (PSigma.fst
    (PSigma.snd _v12_algorithm))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner
    _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst
    _v12_algorithm) (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))) =>
    (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns
    _v9_rowsLe _v10_innerLe _v11_columnsLe _v16_index)) (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))))))
    (fun (_v17_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v18_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => ((PSigma.snd (PSigma.snd _v12_algorithm))
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v17_row) (InputPadding.prefixInclude _v1_F
    _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v18_column))))))

theorem integerPowerAdd (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstExponent _v3_secondExponent)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v3_secondExponent))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstExponent _v4_index)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v4_index)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v5_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v5_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v2_firstExponent))) (fun (_v6_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstExponent _v6_previous)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous)))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous)
    _v1_base)) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous))) _v8_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous)) _v1_base) (fun (_v9_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))) _v9_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent
    _v6_previous)) _v1_base) (fun (_v10_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous))) _v10_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))) _v11_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent _v6_previous)) _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstExponent _v6_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous)) _v1_base) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent _v6_previous)) (fun (_v12_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstExponent _v6_previous)) _v1_base)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_replacement _v1_base))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous)) _v7_induction))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v6_previous) _v1_base)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous) _v1_base))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous) _v1_base) (fun (_v13_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v6_previous) _v1_base)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v13_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)) (fun (_v14_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v6_previous) _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_base _v6_previous))))))
    _v3_secondExponent)

theorem integerPowerFlatten (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v3_secondExponent) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v3_secondExponent))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v4_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v4_index)))) rfl (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction : ((rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v5_previous) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v5_previous)))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v5_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v7_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)) (fun
    (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v8_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (fun (_v9_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v9_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v5_previous) (fun (_v10_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v5_previous)) _v6_induction))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v5_previous) _v2_firstExponent)) (fun (_v11_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v5_previous) _v2_firstExponent)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent)) (integerPowerAdd _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v5_previous) _v2_firstExponent))))) _v3_secondExponent)

def maxNatSuccessorStep (_v1_earlierRight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_continueWith : (∀
    (_v2_stepInput : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat))
    (_v4_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (show rdpc.MatrixMultiplicationExponent.FiniteData.Nat from (match _v4_left with
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_earlierRight)
| (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previousLeft) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v3_continueWith _v5_previousLeft))))

def maxNat (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_rightArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_leftArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v5_leftArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => _v5_leftArgument) (fun (_v6_earlierRight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_continueWith : (∀
    (_v7_leftArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) =>
    (fun (_v9_leftArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (maxNatSuccessorStep _v6_earlierRight
    _v8_continueWith _v9_leftArgument)))) _v2_right) _v1_left)

theorem maxNat_spec (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left (maxNat
    _v1_left _v2_right)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_right (maxNat _v1_left _v2_right)) ((∀
    (_v3_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left
    _v3_upper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_right _v3_upper) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (maxNat _v1_left _v2_right) _v3_upper)) : Prop)) : Prop)) : Prop))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_rightIndex :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v5_motiveLeft : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_motiveLeft (maxNat _v5_motiveLeft _v4_rightIndex)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_rightIndex (maxNat _v5_motiveLeft _v4_rightIndex)) ((∀ (_v6_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_motiveLeft
    _v6_upper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_rightIndex _v6_upper) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (maxNat _v5_motiveLeft _v4_rightIndex) _v6_upper)) : Prop)) : Prop)) :
    Prop)))) : Prop)) (fun (_v7_leftZeroCase : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v7_leftZeroCase) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v7_leftZeroCase) (fun (_v8_upperZeroCase :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_leftEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_leftZeroCase _v8_upperZeroCase)) => (fun (_v10_rightEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v8_upperZeroCase))
    => _v9_leftEvidence)))))) (fun (_v11_previousRight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v14_rightInduction : ((∀ (_v12_rightIHLeft : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_rightIHLeft (maxNat _v12_rightIHLeft _v11_previousRight)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_previousRight (maxNat _v12_rightIHLeft _v11_previousRight)) ((∀
    (_v13_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v12_rightIHLeft _v13_upper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_previousRight _v13_upper) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (maxNat _v12_rightIHLeft _v11_previousRight) _v13_upper)) : Prop)) :
    Prop)) : Prop)))) : Prop)) => (fun (_v15_leftArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v16_leftIndex :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_leftIndex
    (maxNat _v16_leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)
    (maxNat _v16_leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight))) ((∀ (_v17_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_leftIndex
    _v17_upper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousRight) _v17_upper) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (maxNat _v16_leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)) _v17_upper)) : Prop)) : Prop)) : Prop))))
    (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousRight)) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)) (fun (_v18_upperLeftZero :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_leftEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v18_upperLeftZero))
    => (fun (_v20_rightEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight) _v18_upperLeftZero)) => _v20_rightEvidence)))))
    (fun (_v21_previousLeft : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_unusedLeftIH : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v21_previousLeft (maxNat _v21_previousLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)
    (maxNat _v21_previousLeft (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight))) ((∀ (_v22_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v21_previousLeft
    _v22_upper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousRight) _v22_upper) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (maxNat _v21_previousLeft
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)) _v22_upper)) : Prop)) : Prop)) : Prop)))) =>
    (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v21_previousLeft (maxNat _v21_previousLeft
    _v11_previousRight) (And.left (_v14_rightInduction _v21_previousLeft))) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v11_previousRight (maxNat _v21_previousLeft _v11_previousRight)
    (And.left (And.right (_v14_rightInduction _v21_previousLeft)))) (fun (_v24_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v25_leftEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previousLeft)
    _v24_upper)) => (fun (_v26_rightEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight) _v24_upper)) =>
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v27_motiveUpper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previousLeft) _v27_motiveUpper) →
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousRight) _v27_motiveUpper) → (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (maxNat _v21_previousLeft _v11_previousRight)) _v27_motiveUpper)) :
    Prop)) : Prop)) (fun (_v28_leftZeroEvidence : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previousLeft)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v29_rightZeroEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (maxNat _v21_previousLeft _v11_previousRight))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    _v21_previousLeft (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previousLeft) _v28_leftZeroEvidence))))) (fun (_v30_previousUpper
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v31_unusedUpperIH :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v21_previousLeft) _v30_previousUpper) → (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight) _v30_previousUpper) →
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (maxNat
    _v21_previousLeft _v11_previousRight)) _v30_previousUpper)) : Prop)) : Prop)) => (fun (_v32_leftSuccEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_previousLeft)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_previousUpper))) => (fun (_v33_rightSuccEvidence :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousRight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v30_previousUpper))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (maxNat _v21_previousLeft _v11_previousRight) _v30_previousUpper
    ((And.right (And.right (_v14_rightInduction _v21_previousLeft))) _v30_previousUpper
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v21_previousLeft _v30_previousUpper _v32_leftSuccEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v11_previousRight _v30_previousUpper
    _v33_rightSuccEvidence))))))) _v24_upper) _v25_leftEvidence _v26_rightEvidence)))))))) _v15_leftArgument)))) _v2_right)
    _v1_left)

theorem recurrenceAddLeftMono (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shared : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_ordered
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left _v2_right)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v3_shared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_right _v3_shared)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v5_value)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_right _v5_value))) _v4_ordered (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v6_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_right _v6_previous))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_left _v6_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_right _v6_previous) _v7_induction))) _v3_shared)

theorem recurrenceAddMono (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstUpper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_secondUpper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstOrdered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_first _v2_firstUpper)) (_v6_secondOrdered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_second _v4_secondUpper)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first _v3_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper _v4_secondUpper)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_first
    _v3_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper _v3_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper _v4_secondUpper) (recurrenceAddLeftMono _v1_first
    _v2_firstUpper _v3_second _v5_firstOrdered) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_secondUpper _v2_firstUpper) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper _v3_second) _v7_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_second _v2_firstUpper)
    (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_secondUpper _v2_firstUpper))) (recurrenceAddLeftMono
    _v3_second _v4_secondUpper _v2_firstUpper _v6_secondOrdered) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper
    _v3_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_second _v2_firstUpper))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstUpper _v4_secondUpper)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v4_secondUpper _v2_firstUpper)))

theorem recurrenceMulLeftMono (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shared : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_ordered
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_left _v2_right)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v3_shared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_right _v3_shared)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v5_value)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_right _v5_value)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v6_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v6_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_right _v6_previous))) => (recurrenceAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_left _v6_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_right _v6_previous) _v1_left _v2_right _v7_induction _v4_ordered))) _v3_shared)

theorem recurrenceMulMono (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstUpper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_secondUpper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstOrdered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_first _v2_firstUpper)) (_v6_secondOrdered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_second _v4_secondUpper)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v3_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper _v4_secondUpper)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    _v3_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper _v3_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper _v4_secondUpper) (recurrenceMulLeftMono _v1_first
    _v2_firstUpper _v3_second _v5_firstOrdered) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_secondUpper _v2_firstUpper) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper _v3_second) _v7_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_second _v2_firstUpper)
    (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_secondUpper _v2_firstUpper))) (recurrenceMulLeftMono
    _v3_second _v4_secondUpper _v2_firstUpper _v6_secondOrdered) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper
    _v3_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_second _v2_firstUpper))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstUpper _v4_secondUpper)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v4_secondUpper _v2_firstUpper)))

theorem recurrencePowMono (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_baseUpper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_base _v2_baseUpper)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v3_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_baseUpper _v3_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v5_value)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_baseUpper _v5_value)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v7_induction : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base _v6_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_baseUpper _v6_previous))) => (recurrenceMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_baseUpper _v6_previous) _v1_base _v2_baseUpper _v7_induction _v4_ordered))) _v3_exponent)

def matrixCoefficientTensor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v5_inner _v4_columns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) :=
  (BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v4_columns _v5_inner)

theorem integerBudgetProductExchange (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_third : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_fourth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_third _v4_fourth)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_first _v3_third) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v4_fourth))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    _v4_fourth))) (fun (_v5_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_third _v4_fourth)) _v5_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v2_second) _v4_fourth)) (fun (_v6_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v4_fourth)) _v6_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third)
    _v4_fourth)) (fun (_v7_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_third _v4_fourth)) _v7_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v4_fourth))) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v4_fourth)) _v8_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_third _v4_fourth)) (fun (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_third _v4_fourth)) _v9_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third
    _v4_fourth))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_first _v2_second
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v4_fourth))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    _v3_third) _v4_fourth)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third
    _v4_fourth)) (fun (_v10_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third
    _v4_fourth))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v10_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third)
    _v4_fourth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third) _v4_fourth) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third)
    _v4_fourth))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v4_fourth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_second _v3_third _v4_fourth))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v2_second) _v4_fourth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third) (fun
    (_v12_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v3_third) _v4_fourth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_replacement
    _v4_fourth)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v2_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_second _v3_third)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v4_fourth))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v2_second) _v4_fourth) (fun (_v13_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third _v2_second) _v4_fourth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v13_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    _v4_fourth)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_third _v2_second _v4_fourth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v3_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v4_fourth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v3_third) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_second _v4_fourth)) (fun (_v14_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v3_third) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_second _v4_fourth)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_third (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second
    _v4_fourth))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_first _v3_third
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_second _v4_fourth))))

theorem integerBudgetProductPower (_v1_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_second :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    _v3_exponent) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    _v3_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v3_exponent))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    _v4_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    _v4_index) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v4_index)))) rfl (fun (_v5_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_induction : ((rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) _v5_previous) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second
    _v5_previous) _v2_second)) (fun (_v7_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) _v7_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) _v1_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)
    _v2_second)) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) _v8_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_second _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)) (fun (_v9_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v9_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)) (fun (_v10_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v10_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) (fun (_v11_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) _v11_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)
    _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_second _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) _v5_previous) (fun (_v12_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second) _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v12_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_first _v2_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)) _v6_induction))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) _v1_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)
    _v2_second)) (integerBudgetProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous) _v1_first _v2_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous) _v2_second)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) _v1_first) (fun (_v13_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first _v5_previous) _v1_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)
    _v2_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous)
    _v2_second)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (fun (_v14_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_first _v5_previous) _v1_first) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_first _v5_previous))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous) _v2_second) (fun (_v15_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second _v5_previous) _v2_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_first
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) _v15_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_previous)) (fun (_v16_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_second (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_previous)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_second _v5_previous) _v2_second) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v2_second _v5_previous))))))
    _v3_exponent)

theorem integerBudgetPowerExchange (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v3_secondExponent) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v3_secondExponent) _v2_firstExponent)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_secondExponent _v2_firstExponent)) (fun (_v4_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v3_secondExponent) _v4_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v3_secondExponent)) (fun (_v5_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v3_secondExponent) _v5_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v2_firstExponent) _v3_secondExponent) (fun (_v6_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v2_firstExponent) _v3_secondExponent) _v6_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v3_secondExponent)) (integerPowerFlatten _v1_base
    _v2_firstExponent _v3_secondExponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_secondExponent _v2_firstExponent)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent
    _v3_secondExponent) (fun (_v7_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstExponent _v3_secondExponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v7_replacement))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_secondExponent _v2_firstExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_firstExponent _v3_secondExponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v3_secondExponent) _v2_firstExponent) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v3_secondExponent) _v2_firstExponent) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v3_secondExponent) _v2_firstExponent))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_secondExponent _v2_firstExponent)) (integerPowerFlatten _v1_base _v3_secondExponent _v2_firstExponent)))

def compareNaturals (_v1_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_right :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_left _v2_right)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v2_right _v1_left))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v4_candidate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_bound _v4_candidate))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v4_candidate _v3_bound))))) (fun (_v5_candidate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_candidate)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v5_candidate rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v5_candidate)))) (fun (_v6_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : (∀ (_v7_candidate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_previous _v7_candidate)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v7_candidate _v6_previous))))) => (fun
    (_v9_candidate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_rightBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) _v10_rightBound))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v10_rightBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previous))))) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v6_previous)))) (fun (_v11_rightPrevious :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_unused : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)
    _v11_rightPrevious)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v11_rightPrevious
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous))))) => (xmlSumElim% ((fun (_v13_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_previous _v11_rightPrevious)) => (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_rightPrevious)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_rightPrevious) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_previous _v11_rightPrevious _v13_ordered))))) ((fun
    (_v14_strictlyGreater : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v11_rightPrevious _v6_previous)) => (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_rightPrevious)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_rightPrevious) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previous)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_rightPrevious) _v6_previous _v14_strictlyGreater))))) ((_v8_induction _v11_rightPrevious))))) _v9_candidate)))) _v1_left)
    _v2_right)

theorem blockPowerAlgorithm_correct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v6_rankBound)) (_v8_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ComplexityModels.FormalCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent) (blockPowerAlgorithm _v1_F
    _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound _v7_decomposition _v8_exponent)) :=
  (BlockCorrectness.powerMatrixProgramCorrect _v1_F _v2_ring _v3_rows _v5_inner _v4_columns _v6_rankBound _v7_decomposition _v8_exponent)

theorem padAlgorithm_correct (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_largerColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows _v6_largerRows)) (_v10_innerLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_inner _v7_largerInner)) (_v11_columnsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_columns _v8_largerColumns)) (_v12_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v6_largerRows _v7_largerInner _v8_largerColumns))
    (_v13_formallyCorrect : (rdpc.MatrixMultiplicationExponent.ComplexityModels.FormalCorrect _v1_F _v2_ring _v6_largerRows
    _v7_largerInner _v8_largerColumns _v12_algorithm)) : (rdpc.MatrixMultiplicationExponent.ComplexityModels.FormalCorrect _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns (padAlgorithm _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows
    _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v12_algorithm)) :=
  (fun (_v14_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v15_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))))) => (xmlSumElim% ((fun (_v17_zero : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v18_constant :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))) => ((PSigma.fst
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) _v18_constant))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))) _v16_index))))
    (PSigma.fst (InputPadding.paddingProgram (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v19_index)) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))))) ((PSigma.snd (PSigma.snd _v12_algorithm))
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F
    _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v21_index)) _v20_index)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v6_largerRows _v7_largerInner
    _v8_largerColumns (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row)
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v14_row
    _v15_column) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))))) => (xmlSumElim% ((fun (_v23_zero : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v24_constant :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))) => ((PSigma.fst
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) _v24_constant))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))) _v22_index))))
    (PSigma.fst (InputPadding.paddingProgram (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v25_index)) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))))) ((PSigma.snd (PSigma.snd _v12_algorithm))
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F
    _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v27_index)) _v26_index)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring (PSigma.fst (PSigma.fst (PSigma.snd
    _v12_algorithm))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner
    _v8_largerColumns) (PSigma.fst _v12_algorithm) (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))) ((PSigma.snd (PSigma.snd _v12_algorithm)) (InputPadding.prefixInclude
    _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns
    _v8_largerColumns _v11_columnsLe _v15_column)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v29_index)) _v28_index)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v6_largerRows _v7_largerInner
    _v8_largerColumns (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row)
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v31_index)) _v30_index)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring (PSigma.fst (PSigma.fst (PSigma.snd
    _v12_algorithm))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner
    _v8_largerColumns) (PSigma.fst _v12_algorithm) (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))) ((PSigma.snd (PSigma.snd _v12_algorithm)) (InputPadding.prefixInclude
    _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns
    _v8_largerColumns _v11_columnsLe _v15_column)))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))))) => (xmlSumElim% ((fun (_v33_zero : Unit) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v34_constant :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))))) => ((PSigma.fst
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) _v34_constant))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))) _v32_index))))
    (PSigma.fst (InputPadding.paddingProgram (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v35_index)) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))))) ((PSigma.snd (PSigma.snd _v12_algorithm))
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F
    _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column))) ((PaddingPolynomials.paddingProgram_polynomial _v1_F
    _v2_ring (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns))) =>
    (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns
    _v9_rowsLe _v10_innerLe _v11_columnsLe _v36_index)) (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))
    (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))) ((PSigma.snd (PSigma.snd _v12_algorithm))
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F
    _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v38_index)) _v37_index))) (fun
    (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v40_index)) _v39_index)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring (PSigma.fst (PSigma.fst (PSigma.snd
    _v12_algorithm))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner
    _v8_largerColumns) (PSigma.fst _v12_algorithm) (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm)))) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))) ((PSigma.snd (PSigma.snd _v12_algorithm)) (InputPadding.prefixInclude
    _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns
    _v8_largerColumns _v11_columnsLe _v15_column))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    _v2_ring _v6_largerRows _v7_largerInner _v8_largerColumns (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe _v14_row) (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column))
    (_v13_formallyCorrect (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe _v14_row)
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_columns _v8_largerColumns _v11_columnsLe _v15_column)) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (PaddingPolynomials.inputImage _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows
    _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v43_index)) _v42_index)))
    _v41_index))))) (PaddingPolynomials.matrixPolynomial_padding _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows
    _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v14_row _v15_column))))

abbrev MatrixRankLE (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Prop
    :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankAtMost _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns) _v2_ring (matrixCoefficientTensor _v1_F _v2_ring
    _v3_rows _v4_columns _v5_inner) _v6_rankBound)

theorem matrixRankLE_of_decomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v6_rankBound)) : (MatrixRankLE _v1_F _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound) :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.rankAtMost_of_decomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v5_inner _v4_columns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns) _v2_ring
    (matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v4_columns _v5_inner) _v6_rankBound _v7_decomposition)

def blockOverhead (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_rankBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rankBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_columns _v3_inner)))

def squareIntegerBudgetConstant (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_costPower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_sizePower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (blockOverhead _v1_side _v1_side _v1_side _v2_rank)) _v3_costPower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side _v4_sizePower))

def powerCost (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_rankBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (BlockData.powerCost _v1_rows _v2_columns _v3_inner _v4_rankBound _v5_exponent)

theorem blockPowerAlgorithm_cost (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v6_rankBound)) (_v8_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent) (blockPowerAlgorithm _v1_F
    _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound _v7_decomposition _v8_exponent)) (powerCost _v3_rows _v4_columns
    _v5_inner _v6_rankBound _v8_exponent)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (powerCost _v3_rows _v4_columns _v5_inner _v6_rankBound
    _v8_exponent) (fun (_v9_actualCost : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_actualCost (powerCost _v3_rows _v4_columns _v5_inner _v6_rankBound
    _v8_exponent))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (powerCost _v3_rows _v4_columns _v5_inner
    _v6_rankBound _v8_exponent)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent) (blockPowerAlgorithm _v1_F
    _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound _v7_decomposition _v8_exponent)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent) (blockPowerAlgorithm _v1_F
    _v2_ring _v3_rows _v4_columns _v5_inner _v6_rankBound _v7_decomposition _v8_exponent)) (fun (_v10_other :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_other
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v8_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v8_exponent) (blockPowerAlgorithm _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v6_rankBound _v7_decomposition _v8_exponent)))) rfl (powerCost _v3_rows _v4_columns _v5_inner
    _v6_rankBound _v8_exponent) (BlockProgramCosts.powerMatrixProgramCost _v3_rows _v5_inner _v4_columns _v6_rankBound
    _v8_exponent)))

abbrev ExactMatrixProgram (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_cost : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v7_algorithm : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner
    _v5_columns)) => (And (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v7_algorithm) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner
    _v5_columns _v7_algorithm) = _v6_cost))))

theorem wire_padding_cases (_v1_flag : Bool) : (Or (_v1_flag = true) (_v1_flag = false)) :=
  (show (Or (_v1_flag = true) (_v1_flag = false)) from (match _v1_flag with
| true => (@Or.inl (true = true) (true = false) rfl)
| false => (@Or.inr (false = true) (false = false) rfl)))

theorem matrixCrop_equal_boolean_tests (_v1_left : Bool) (_v2_right : Bool) (_v3_forward : (((_v1_left = true) → (_v2_right =
    true)) : Prop)) (_v4_backward : (((_v2_right = true) → (_v1_left = true)) : Prop)) : (_v1_left = _v2_right) :=
  (Or.elim (wire_padding_cases _v1_left) (fun (_v5_firstTrue : (_v1_left = true)) => (@Eq.ndrec Bool true (fun (_v6_endpoint :
    Bool) => (@Eq Bool _v1_left _v6_endpoint)) _v5_firstTrue _v2_right (@Eq.ndrec Bool _v2_right (fun (_v7_endpoint : Bool) =>
    (@Eq Bool _v7_endpoint _v2_right)) rfl true (_v3_forward _v5_firstTrue)))) (fun (_v8_firstFalse : (_v1_left = false)) =>
    (Or.elim (wire_padding_cases _v2_right) (fun (_v9_secondTrue : (_v2_right = true)) => (@Eq.ndrec Bool true (fun (_v10_endpoint
    : Bool) => (@Eq Bool _v1_left _v10_endpoint)) (_v4_backward _v9_secondTrue) _v2_right (@Eq.ndrec Bool _v2_right (fun
    (_v11_endpoint : Bool) => (@Eq Bool _v11_endpoint _v2_right)) rfl true _v9_secondTrue))) (fun (_v12_secondFalse : (_v2_right =
    false)) => (@Eq.ndrec Bool false (fun (_v13_endpoint : Bool) => (@Eq Bool _v1_left _v13_endpoint)) _v8_firstFalse _v2_right
    (@Eq.ndrec Bool _v2_right (fun (_v14_endpoint : Bool) => (@Eq Bool _v14_endpoint _v2_right)) rfl false _v12_secondFalse))))))

theorem matrixCrop_prefix_injective (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_included : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_small)) (_v8_imagesEqual : ((InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left) =
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v7_right))) : (_v6_left = _v7_right) :=
  (@Eq.ndrec (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v6_left)) (fun (_v9_endpoint : (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => (_v6_left = (xmlSumElim% ((fun (_v10_unit : Unit) =>
    _v6_left)) ((fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => _v11_index)) (_v9_endpoint))))
    rfl (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v7_right)) (@Eq.ndrec (xmlCoproduct%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (InputPadding.prefixLookup _v1_F _v2_ring _v3_small
    _v4_large _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v7_right)) (fun
    (_v12_endpoint : (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => (@Eq (xmlCoproduct%
    (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v6_left)) _v12_endpoint)) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (InputPadding.prefixLookup _v1_F _v2_ring _v3_small _v4_large
    _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left)) (fun (_v13_endpoint :
    (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => (@Eq (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v6_left)) _v13_endpoint)) (@Eq.ndrec (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (InputPadding.prefixLookup _v1_F _v2_ring _v3_small _v4_large
    _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left)) (fun (_v14_endpoint :
    (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)))) => (@Eq (xmlCoproduct% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) _v14_endpoint (InputPadding.prefixLookup _v1_F _v2_ring
    _v3_small _v4_large _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left)))) rfl
    (xmlSumInr% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v6_left))
    (InputPadding.prefixLookup_include _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left)) (InputPadding.prefixLookup _v1_F
    _v2_ring _v3_small _v4_large _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included
    _v7_right)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large) (InputPadding.prefixInclude _v1_F _v2_ring
    _v3_small _v4_large _v5_included _v6_left) (fun (_v15_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_large))
    => (@Eq (xmlCoproduct% (Unit) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small))) (InputPadding.prefixLookup _v1_F
    _v2_ring _v3_small _v4_large _v5_included (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included
    _v6_left)) (InputPadding.prefixLookup _v1_F _v2_ring _v3_small _v4_large _v5_included _v15_endpoint))) rfl
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v7_right) _v8_imagesEqual)) (xmlSumInr% (Unit)
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v7_right)) (InputPadding.prefixLookup_include _v1_F _v2_ring
    _v3_small _v4_large _v5_included _v7_right)))

theorem matrixCrop_prefix_finEqual (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_small : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_included : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_small _v4_large)) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_small)) : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_large (InputPadding.prefixInclude _v1_F _v2_ring
    _v3_small _v4_large _v5_included _v6_left) (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included
    _v7_right)) = (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_small _v6_left _v7_right)) :=
  (matrixCrop_equal_boolean_tests (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_large (InputPadding.prefixInclude
    _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left) (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large
    _v5_included _v7_right)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_small _v6_left _v7_right) (fun
    (_v8_includedEqual : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_large (InputPadding.prefixInclude _v1_F
    _v2_ring _v3_small _v4_large _v5_included _v6_left) (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large
    _v5_included _v7_right)) = true)) => ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_small
    _v6_left _v7_right)) (matrixCrop_prefix_injective _v1_F _v2_ring _v3_small _v4_large _v5_included _v6_left _v7_right
    ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_large (InputPadding.prefixInclude _v1_F
    _v2_ring _v3_small _v4_large _v5_included _v6_left) (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large
    _v5_included _v7_right))) _v8_includedEqual)))) (fun (_v9_originalEqual :
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_small _v6_left _v7_right) = true)) => ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_large (InputPadding.prefixInclude _v1_F _v2_ring _v3_small
    _v4_large _v5_included _v6_left) (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included _v7_right)))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small) _v6_left (fun (_v10_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_small)) => ((InputPadding.prefixInclude _v1_F _v2_ring _v3_small
    _v4_large _v5_included _v6_left) = (InputPadding.prefixInclude _v1_F _v2_ring _v3_small _v4_large _v5_included
    _v10_endpoint))) rfl _v7_right ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_small _v6_left
    _v7_right)) _v9_originalEqual)))))

theorem matrixCrop_tensor_coefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_largerColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows _v6_largerRows)) (_v10_columnsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_columns _v7_largerColumns)) (_v11_innerLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_inner _v8_largerInner)) (_v12_left :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) (_v13_right :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) (_v14_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) : (((matrixCoefficientTensor _v1_F _v2_ring
    _v3_rows _v4_columns _v5_inner) _v12_left _v13_right _v14_output) = ((matrixCoefficientTensor _v1_F _v2_ring _v6_largerRows
    _v7_largerColumns _v8_largerInner) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe
    (PSigma.fst _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd
    _v12_left))) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v13_right)))
    (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v14_output))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v14_output))))) :=
  (@Eq.ndrec _v1_F ((matrixCoefficientTensor _v1_F _v2_ring _v6_largerRows _v7_largerColumns _v8_largerInner) ((fun
    (_v15_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v8_largerInner)) =>
    _v15_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst
    _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left)))) ((fun
    (_v16_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) =>
    _v16_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v13_right)))) ((fun (_v17_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v17_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output))))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F _v18_endpoint ((matrixCoefficientTensor _v1_F _v2_ring
    _v6_largerRows _v7_largerColumns _v8_largerInner) ((fun (_v19_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v8_largerInner)) => _v19_typedPosition) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left)))) ((fun
    (_v20_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) =>
    _v20_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v13_right)))) ((fun (_v21_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v21_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output))))))) rfl ((matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v4_columns _v5_inner) _v12_left
    _v13_right _v14_output) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_largerRows (PSigma.fst
    ((fun (_v22_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerColumns)) =>
    _v22_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst
    _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v14_output))))) (PSigma.fst ((fun (_v23_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v8_largerInner)) => _v23_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe
    (PSigma.snd _v12_left)))))) (fun (_v24_endpoint : Bool) => (@Eq _v1_F ((matrixCoefficientTensor _v1_F _v2_ring _v6_largerRows
    _v7_largerColumns _v8_largerInner) ((fun (_v25_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_largerRows _v8_largerInner)) => _v25_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner
    _v11_innerLe (PSigma.snd _v12_left)))) ((fun (_v26_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v8_largerInner _v7_largerColumns)) => _v26_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner
    _v8_largerInner _v11_innerLe (PSigma.fst _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns
    _v10_columnsLe (PSigma.snd _v13_right)))) ((fun (_v27_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_largerRows _v7_largerColumns)) => _v27_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns
    _v10_columnsLe (PSigma.snd _v14_output))))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd _v12_left) (PSigma.fst _v13_right))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd _v13_right)
    (PSigma.snd _v14_output)) (XMLPrimitives.ifThenElse _v24_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_largerColumns (PSigma.snd
    ((fun (_v28_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) =>
    _v28_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v13_right))))) (PSigma.snd ((fun (_v29_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v29_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output)))))) (fun (_v30_endpoint : Bool) => (@Eq _v1_F ((matrixCoefficientTensor _v1_F _v2_ring
    _v6_largerRows _v7_largerColumns _v8_largerInner) ((fun (_v31_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v8_largerInner)) => _v31_typedPosition) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left)))) ((fun
    (_v32_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) =>
    _v32_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v13_right)))) ((fun (_v33_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v33_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner
    (PSigma.snd _v12_left) (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse _v30_endpoint (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_largerRows (PSigma.fst ((fun (_v34_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v7_largerColumns)) => _v34_typedPosition) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v14_output))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v14_output)))))
    (PSigma.fst ((fun (_v35_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v8_largerInner))
    => _v35_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst
    _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_largerInner (PSigma.snd ((fun (_v36_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows _v8_largerInner)) => _v36_typedPosition) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left))))) (PSigma.fst ((fun
    (_v37_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) =>
    _v37_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v13_right)))))) (fun (_v38_endpoint : Bool) => (@Eq _v1_F ((matrixCoefficientTensor _v1_F _v2_ring _v6_largerRows
    _v7_largerColumns _v8_largerInner) ((fun (_v39_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_largerRows _v8_largerInner)) => _v39_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner
    _v11_innerLe (PSigma.snd _v12_left)))) ((fun (_v40_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v8_largerInner _v7_largerColumns)) => _v40_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner
    _v8_largerInner _v11_innerLe (PSigma.fst _v13_right)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns
    _v10_columnsLe (PSigma.snd _v13_right)))) ((fun (_v41_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_largerRows _v7_largerColumns)) => _v41_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns
    _v10_columnsLe (PSigma.snd _v14_output))))) (XMLPrimitives.ifThenElse _v38_endpoint (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_largerColumns (PSigma.snd ((fun (_v42_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_largerInner _v7_largerColumns)) => _v42_typedPosition) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst _v13_right))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v13_right)))))
    (PSigma.snd ((fun (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v43_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v6_largerRows (PSigma.fst ((fun (_v44_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_largerRows
    _v7_largerColumns)) => _v44_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v14_output)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v14_output))))) (PSigma.fst ((fun (_v45_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_largerRows _v8_largerInner)) => _v45_typedPosition) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows
    _v6_largerRows _v9_rowsLe (PSigma.fst _v12_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner
    _v11_innerLe (PSigma.snd _v12_left)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd _v12_left) (PSigma.fst _v13_right))
    (matrixCrop_prefix_finEqual _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v12_left) (PSigma.fst
    _v13_right))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd _v13_right) (PSigma.snd
    _v14_output)) (matrixCrop_prefix_finEqual _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v13_right)
    (PSigma.snd _v14_output))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v14_output)
    (PSigma.fst _v12_left)) (matrixCrop_prefix_finEqual _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v14_output)
    (PSigma.fst _v12_left))))

def restrictMatrixRankDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_largerColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows _v6_largerRows)) (_v10_columnsLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_columns _v7_largerColumns)) (_v11_innerLe :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_inner _v8_largerInner)) (_v12_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v6_largerRows
    _v7_largerColumns _v8_largerInner _v12_rank)) : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v4_columns _v5_inner
    _v12_rank) :=
  (PSigma.mk (fun (_v14_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun (_v15_coordinate :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) => ((PSigma.fst _v13_decomposition) _v14_term
    (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v15_coordinate))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v15_coordinate)))))) (PSigma.mk
    (fun (_v16_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun (_v17_coordinate :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) => ((PSigma.fst (PSigma.snd _v13_decomposition))
    _v16_term (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v17_coordinate)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v17_coordinate)))))) (PSigma.mk (fun (_v18_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun
    (_v19_coordinate : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) => ((PSigma.fst (PSigma.snd
    (PSigma.snd _v13_decomposition))) _v18_term (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows
    _v9_rowsLe (PSigma.fst _v19_coordinate)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns
    _v10_columnsLe (PSigma.snd _v19_coordinate)))))) (fun (_v20_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_inner)) => (fun (_v21_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) =>
    (fun (_v22_output : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) => (@Eq.ndrec _v1_F
    ((matrixCoefficientTensor _v1_F _v2_ring _v6_largerRows _v7_largerColumns _v8_largerInner) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v20_left))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v20_left))) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst _v21_right))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v21_right))) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v22_output))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v22_output)))) (fun
    (_v23_endpoint : _v1_F) => (@Eq _v1_F ((matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v4_columns _v5_inner) _v20_left
    _v21_right _v22_output) _v23_endpoint)) (matrixCrop_tensor_coefficient _v1_F _v2_ring _v3_rows _v4_columns _v5_inner
    _v6_largerRows _v7_largerColumns _v8_largerInner _v9_rowsLe _v10_columnsLe _v11_innerLe _v20_left _v21_right _v22_output)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns) _v2_ring _v12_rank (fun (_v24_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun (_v25_coordinate :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) => ((PSigma.fst _v13_decomposition) _v24_term
    (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v25_coordinate))
    (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v25_coordinate)))))) (fun
    (_v26_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun (_v27_coordinate :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) => ((PSigma.fst (PSigma.snd _v13_decomposition))
    _v26_term (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst
    _v27_coordinate)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd
    _v27_coordinate)))))) (fun (_v28_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_rank)) => (fun (_v29_coordinate
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v13_decomposition))) _v28_term (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe
    (PSigma.fst _v29_coordinate)) (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe
    (PSigma.snd _v29_coordinate))))))) _v20_left _v21_right _v22_output) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_decomposition))) (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst
    _v20_left)) (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.snd _v20_left)))
    (PSigma.mk (InputPadding.prefixInclude _v1_F _v2_ring _v5_inner _v8_largerInner _v11_innerLe (PSigma.fst _v21_right))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v21_right))) (PSigma.mk
    (InputPadding.prefixInclude _v1_F _v2_ring _v3_rows _v6_largerRows _v9_rowsLe (PSigma.fst _v22_output))
    (InputPadding.prefixInclude _v1_F _v2_ring _v4_columns _v7_largerColumns _v10_columnsLe (PSigma.snd _v22_output)))))))))))

def compileRankRectangle (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_inner
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_largerColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_largerInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows
    _v6_largerRows)) (_v10_columnsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_columns _v7_largerColumns))
    (_v11_innerLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_inner _v8_largerInner)) (_v12_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_decomposition : (MatrixRankDecomposition _v1_F _v2_ring _v6_largerRows
    _v7_largerColumns _v8_largerInner _v12_rank)) : (ExactMatrixProgram _v1_F _v2_ring _v3_rows _v5_inner _v4_columns (powerCost
    _v3_rows _v4_columns _v5_inner _v12_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  ((fun (_v14_restricted : (MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v4_columns _v5_inner _v12_rank)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v15_transportedValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (ExactMatrixProgram _v1_F _v2_ring _v3_rows
    _v5_inner _v15_transportedValue (powerCost _v3_rows _v4_columns _v5_inner _v12_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v16_transportedValue : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (ExactMatrixProgram _v1_F _v2_ring _v3_rows
    _v16_transportedValue (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (powerCost
    _v3_rows _v4_columns _v5_inner _v12_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v17_transportedValue :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (ExactMatrixProgram _v1_F _v2_ring _v17_transportedValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (powerCost
    _v3_rows _v4_columns _v5_inner _v12_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (blockPowerAlgorithm _v1_F _v2_ring _v3_rows _v4_columns
    _v5_inner _v12_rank _v14_restricted (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (And.intro (blockPowerAlgorithm_correct _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v12_rank _v14_restricted (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (BlockProgramCosts.powerMatrixProgramCost _v3_rows _v5_inner
    _v4_columns _v12_rank (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_rows (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    _v3_rows)) _v5_inner (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v5_inner)) _v4_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v4_columns))) (restrictMatrixRankDecomposition _v1_F _v2_ring _v3_rows
    _v4_columns _v5_inner _v6_largerRows _v7_largerColumns _v8_largerInner _v9_rowsLe _v10_columnsLe _v11_innerLe _v12_rank
    _v13_decomposition))

theorem padAlgorithm_cost (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_largerRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_largerInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_largerColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rowsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_rows
    _v6_largerRows)) (_v10_innerLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_inner _v7_largerInner))
    (_v11_columnsLe : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_columns _v8_largerColumns)) (_v12_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v6_largerRows _v7_largerInner _v8_largerColumns)) :
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v3_rows _v4_inner _v5_columns (padAlgorithm _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe
    _v11_columnsLe _v12_algorithm)) = (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v6_largerRows
    _v7_largerInner _v8_largerColumns _v12_algorithm)) :=
  (PSigma.snd (InputPadding.paddingProgram (PSigma.fst (PSigma.fst (PSigma.snd _v12_algorithm)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_largerRows _v7_largerInner _v8_largerColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (PSigma.fst _v12_algorithm) (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_largerRows _v7_largerInner _v8_largerColumns))) => (InputPadding.matrixInputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_largerRows _v7_largerInner _v8_largerColumns _v9_rowsLe _v10_innerLe _v11_columnsLe _v13_index)) (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd _v12_algorithm))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction

end

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction

-- Do not build a chain of successor functions as long as the search ceiling.
@[csimp] private theorem compileMaximum : @maxNat = _root_.Nat.max := by
  funext a b
  have h := maxNat_spec a b
  simp only [FiniteData.nativeOrder] at h
  exact Nat.le_antisymm (h.2.2 _ (Nat.le_max_left a b) (Nat.le_max_right a b))
    (Nat.max_le.mpr ⟨h.1, h.2.1⟩)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction
