import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.Rectangular

def paddedRectangularProgram (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_blockRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_blockInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_blockColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_blockRows _v5_blockColumns _v4_blockInner
    _v6_rank)) (_v8_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_rowsFit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_rows (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_blockRows
    _v8_depth))) (_v13_innerFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_inner
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_blockInner _v8_depth))) (_v14_columnsFit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_columns (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_blockColumns _v8_depth))) : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v9_rows _v10_inner
    _v11_columns) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.padAlgorithm _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v9_rows _v10_inner _v11_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_blockRows _v8_depth) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_blockInner _v8_depth) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_blockColumns _v8_depth) _v12_rowsFit
    _v13_innerFits _v14_columnsFit (rdpc.MatrixMultiplicationExponent.ProgramConstruction.blockPowerAlgorithm _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_blockRows _v5_blockColumns _v4_blockInner
    _v6_rank _v7_decomposition _v8_depth))

def evaluateRectangularProgram (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner)
    _v3_rows)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns) _v4_inner)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns)
    _v3_rows) :=
  ((fun (_v9_registerValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program))) =>
    (fun (_v10_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v11_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (_v9_registerValues
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v10_row
    _v11_column))))) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v12_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v13_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v13_leftPosition) (PSigma.snd _v13_leftPosition)))) ((fun (_v14_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v14_rightPosition)
    (PSigma.snd _v14_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v12_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))))

end rdpc.MatrixMultiplicationExponent.Application.Rectangular

end
