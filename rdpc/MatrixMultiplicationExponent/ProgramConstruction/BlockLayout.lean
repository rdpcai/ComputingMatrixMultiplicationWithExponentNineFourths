import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout

abbrev InputFramePolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_constants)) (_v6_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    _v3_constants _v4_inputs rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_constants _v4_inputs))) : Prop :=
  (And ((∀ (_v7_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v6_inputFrame) _v5_values (PSigma.fst (PSigma.snd _v6_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v6_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v7_constant))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputs
    (_v5_values _v7_constant)))) : Prop) ((∀ (_v8_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputs)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v4_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constants _v4_inputs (PSigma.fst
    _v6_inputFrame) _v5_values (PSigma.fst (PSigma.snd _v6_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd _v6_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin _v3_constants _v4_inputs (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) (_v8_input))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputs
    _v8_input))) : Prop))

theorem initializedInputFramePolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_constants)) : (InputFramePolynomials _v1_F _v2_ring _v3_constants _v4_inputs _v5_values
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs _v3_constants _v4_inputs)) :=
  (And.intro (fun (_v6_constant : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.initialConstantPolynomial _v1_F _v2_ring
    _v3_constants _v4_inputs _v5_values _v6_constant)) (fun (_v7_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inputs)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.initialInputPolynomial _v1_F
    _v2_ring _v3_constants _v4_inputs _v5_values _v7_input)))

theorem packedCoefficientLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank))
    (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term _v9_position)) =
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition _v8_term _v9_position)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))) (PSigma.mk _v8_term _v9_position))) (fun
    (_v10_unpacked : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) =>
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term _v9_position)) =
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition (PSigma.fst _v10_unpacked) (PSigma.snd _v10_unpacked)))) rfl (PSigma.mk _v8_term
    _v9_position) ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) (PSigma.mk _v8_term
    _v9_position)))

theorem coefficientLeftLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank))
    (_v9_address : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) = ((PSigma.fst _v7_decomposition) _v8_term _v9_address)) :=
  (@Eq.ndrec _v1_F ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (fun (_v10_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v10_nextValue)) (@Eq.ndrec _v1_F ((fun (_v11_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v12_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v12_leftPosition)))) ((fun
    (_v13_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v11_input))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v14_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v14_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v15_nextValue)) (packedCoefficientLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_rank _v7_decomposition _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) ((fun (_v16_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v17_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v17_leftPosition)))) ((fun
    (_v18_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v18_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v16_input))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) (fun (_v19_replacement : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    => (@Eq _v1_F (xmlSumElim% ((fun (_v20_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v21_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v21_leftPosition)))) ((fun
    (_v22_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v22_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v20_input))))) ((fun (_v23_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v23_outputPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))))) (xmlSumElim% ((fun (_v24_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v25_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v25_leftPosition)))) ((fun
    (_v26_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v26_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v24_input))))) ((fun (_v27_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v27_outputPosition))))
    (_v19_replacement)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v28_replacement : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns))))) => (@Eq _v1_F (xmlSumElim% ((fun (_v29_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v29_leftPosition)))) ((fun
    (_v30_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v30_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))))) (xmlSumElim% ((fun (_v31_leftPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v31_leftPosition)))) ((fun (_v32_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition))
    _v8_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v32_rightPosition)))) (_v28_replacement)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))) ((PSigma.fst _v7_decomposition) _v8_term _v9_address) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))) (fun (_v33_replacement : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    => (@Eq _v1_F ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) ((PSigma.fst _v7_decomposition) _v8_term _v33_replacement))) rfl _v9_address ((And.right
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)))) _v9_address)))

theorem coefficientRightLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank))
    (_v9_address : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) = ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term _v9_address)) :=
  (@Eq.ndrec _v1_F ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (fun (_v10_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v10_nextValue)) (@Eq.ndrec _v1_F ((fun (_v11_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v12_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v12_leftPosition)))) ((fun
    (_v13_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v11_input))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v14_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v14_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) _v15_nextValue)) (packedCoefficientLookup _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    _v6_rank _v7_decomposition _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) ((fun (_v16_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v17_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v17_leftPosition)))) ((fun
    (_v18_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v18_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v16_input))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))) (fun (_v19_replacement : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    => (@Eq _v1_F (xmlSumElim% ((fun (_v20_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v21_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v21_leftPosition)))) ((fun
    (_v22_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v22_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v20_input))))) ((fun (_v23_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v23_outputPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))))))) (xmlSumElim% ((fun (_v24_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v25_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v25_leftPosition)))) ((fun
    (_v26_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v26_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v24_input))))) ((fun (_v27_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v27_outputPosition))))
    (_v19_replacement)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))))))))) ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v28_replacement : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns))))) => (@Eq _v1_F (xmlSumElim% ((fun (_v29_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v29_leftPosition)))) ((fun
    (_v30_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v30_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))))) (xmlSumElim% ((fun (_v31_leftPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v31_leftPosition)))) ((fun (_v32_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition))
    _v8_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v32_rightPosition)))) (_v28_replacement)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))))))) ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term _v9_address) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address)))) (fun (_v33_replacement : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (@Eq _v1_F ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term _v33_replacement))) rfl _v9_address
    ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))))
    _v9_address)))

theorem coefficientOutputLookup (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank))
    (_v9_address : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) = ((PSigma.fst (PSigma.snd (PSigma.snd
    _v7_decomposition))) _v8_term _v9_address)) :=
  (@Eq.ndrec _v1_F ((fun (_v10_outputPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v7_decomposition))) _v8_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v10_outputPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address)))) (fun (_v11_nextValue : _v1_F) => (@Eq
    _v1_F ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) _v11_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v12_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) _v12_nextValue)) (packedCoefficientLookup
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_rank _v7_decomposition _v8_term
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) ((fun (_v13_outputPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_outputPosition))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) (PSigma.mk (PSigma.fst
    _v9_address) (PSigma.snd _v9_address)))) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))) (fun (_v14_replacement : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))))) => (@Eq _v1_F (xmlSumElim% ((fun (_v15_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v16_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v16_leftPosition)))) ((fun
    (_v17_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v17_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v15_input))))) ((fun (_v18_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v18_outputPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address))))))))) (xmlSumElim% ((fun (_v19_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v20_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v20_leftPosition)))) ((fun
    (_v21_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v21_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v19_input))))) ((fun (_v22_outputPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    => ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v22_outputPosition))))
    (_v14_replacement)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) (PSigma.mk
    (PSigma.fst _v9_address) (PSigma.snd _v9_address))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.fst _v9_address) (PSigma.snd _v9_address)))))))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v7_decomposition))) _v8_term _v9_address) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) (PSigma.mk (PSigma.fst
    _v9_address) (PSigma.snd _v9_address)))) (fun (_v23_replacement : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_columns)) => (@Eq _v1_F ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) (PSigma.mk (PSigma.fst _v9_address)
    (PSigma.snd _v9_address))))) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term _v23_replacement))) rfl
    _v9_address ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)))) _v9_address)))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout

end
