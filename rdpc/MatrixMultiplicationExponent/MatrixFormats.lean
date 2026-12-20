import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.MatrixFormats

def inputCount (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))

abbrev MatrixAlgorithm (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v5_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_computation :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Computation _v1_F (inputCount _v2_rows _v3_inner _v4_columns)
    _v5_registers)) => (∀ (_v7_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rows)), (∀ (_v8_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_registers)))))))

abbrev Pos (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_columns))

def matrixTensor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n12 :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_n23 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_n31 :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F (Pos _v5_n31
    _v3_n12) (Pos _v3_n12 _v4_n23) (Pos _v4_n23 _v5_n31)) :=
  (fun (_v6_first : (Pos _v5_n31 _v3_n12)) => (fun (_v7_second : (Pos _v3_n12 _v4_n23)) => (fun (_v8_third : (Pos _v4_n23
    _v5_n31)) => (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_n12 (PSigma.snd
    _v6_first) (PSigma.fst _v7_second)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v4_n23 (PSigma.snd _v7_second) (PSigma.fst _v8_third)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_n31 (PSigma.snd _v8_third) (PSigma.fst _v6_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))

abbrev MatrixInput (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (xmlCoproduct% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)))

universe u54_0 u54_1
def inputSwap (_v1_A : Type u54_0) (_v2_B : Type u54_1) (_v3_value : (xmlCoproduct% (_v1_A) (_v2_B))) : (xmlCoproduct% (_v2_B) (_v1_A)) :=
  (xmlSumElim% ((fun (_v4_left : _v1_A) => (xmlSumInr% (_v2_B) (_v1_A) (_v4_left)))) ((fun (_v5_right : _v2_B) => (xmlSumInl% (_v2_B) (_v1_A) (_v5_right)))) (_v3_value))

def inputSwapEquiv (_v1_A : Type) (_v2_B : Type) : (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv (xmlCoproduct% (_v1_A) (_v2_B)) (xmlCoproduct% (_v2_B) (_v1_A))) :=
  (PSigma.mk (inputSwap _v1_A _v2_B) (PSigma.mk (inputSwap _v2_B _v1_A) (And.intro (fun (_v3_value : (xmlCoproduct% (_v1_A)
    (_v2_B))) => (xmlSumRec% ((fun (_v6_choice : (xmlCoproduct% (_v1_A) (_v2_B))) => ((inputSwap _v2_B _v1_A (inputSwap _v1_A
    _v2_B _v6_choice)) = _v6_choice))) (_v3_value) ((fun (_v4_left : _v1_A) => rfl)) ((fun (_v5_right : _v2_B) => rfl)))) (fun
    (_v7_value : (xmlCoproduct% (_v2_B) (_v1_A))) => (xmlSumRec% ((fun (_v10_choice : (xmlCoproduct% (_v2_B) (_v1_A))) =>
    ((inputSwap _v1_A _v2_B (inputSwap _v2_B _v1_A _v10_choice)) = _v10_choice))) (_v7_value) ((fun (_v8_left : _v2_B) => rfl))
    ((fun (_v9_right : _v1_A) => rfl)))))))

def inputEquivalence (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows
    _v2_inner _v3_columns)) (MatrixInput _v1_rows _v2_inner _v3_columns)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) (xmlCoproduct% ((Pos _v1_rows _v2_inner)) ((Pos
    _v2_inner _v3_columns))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.coordinateCastEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))))
    (xmlCoproduct% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner
    _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivCompose (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))) (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))))
    (xmlCoproduct% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns))) (inputSwapEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivSum (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)) (Pos _v1_rows _v2_inner) (Pos _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.rowMajorEquiv _v1_rows _v2_inner)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.rowMajorEquiv _v2_inner _v3_columns)))))

def leftIndex (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rows)) (_v5_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_inner)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows _v2_inner _v3_columns)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivFrom (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows
    _v2_inner _v3_columns)) (MatrixInput _v1_rows _v2_inner _v3_columns) (inputEquivalence _v1_rows _v2_inner _v3_columns)
    (xmlSumInl% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_first _v5_second))))

def rightIndex (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inner)) (_v5_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (inputCount _v1_rows _v2_inner _v3_columns)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.equivFrom (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows
    _v2_inner _v3_columns)) (MatrixInput _v1_rows _v2_inner _v3_columns) (inputEquivalence _v1_rows _v2_inner _v3_columns)
    (xmlSumInr% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_first _v5_second))))

def polynomialSum (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables) _v4_count)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables) _v6_length)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables))) (fun (_v8_polynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R
    _v3_variables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_R _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring))) (fun (_v9_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_induction : (∀ (_v10_polynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R
    _v3_variables) _v9_previous)), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables))) => (fun
    (_v12_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previous))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_R _v2_ring _v3_variables (_v12_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v9_previous)) (_v11_induction (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) => (_v12_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v9_previous _v13_index)))))))) _v4_count) _v5_polynomials)

def matrixPolynomial (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows))
    (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R (inputCount _v3_rows _v4_inner _v5_columns)) :=
  (polynomialSum _v1_R _v2_ring (inputCount _v3_rows _v4_inner _v5_columns) _v4_inner (fun (_v8_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_R _v2_ring (inputCount _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_R
    _v2_ring (inputCount _v3_rows _v4_inner _v5_columns) (leftIndex _v3_rows _v4_inner _v5_columns _v6_row _v8_innerIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_R _v2_ring (inputCount _v3_rows _v4_inner _v5_columns)
    (rightIndex _v3_rows _v4_inner _v5_columns _v8_innerIndex _v7_column)))))

abbrev FormalCorrect (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_algorithm : (MatrixAlgorithm _v1_R _v3_rows _v4_inner _v5_columns)) :
    Prop :=
  ((∀ (_v7_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)), ((∀ (_v8_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)),
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_R _v2_ring (inputCount _v3_rows _v4_inner _v5_columns)
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationPolynomial _v1_R _v2_ring (inputCount _v3_rows _v4_inner
    _v5_columns) (PSigma.fst _v6_algorithm) (PSigma.fst (PSigma.snd _v6_algorithm))) (((PSigma.snd (PSigma.snd _v6_algorithm))
    _v7_row) _v8_column)) (matrixPolynomial _v1_R _v2_ring _v3_rows _v4_inner _v5_columns _v7_row _v8_column))) : Prop)) : Prop)

theorem polynomialSum_coefficient (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables) _v4_count)) (_v6_exponents :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_variables)) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (polynomialSum _v1_R _v2_ring
    _v3_variables _v4_count _v5_polynomials) _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring
    _v4_count (fun (_v7_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (_v5_polynomials _v7_term)
    _v6_exponents)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables) _v8_length)),
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (polynomialSum _v1_R _v2_ring
    _v3_variables _v8_length _v9_polynomials) _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring
    _v8_length (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (_v9_polynomials _v10_index)
    _v6_exponents))))) : Prop)) (fun (_v11_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec _v1_R (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial _v3_variables) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (fun (_v12_endpoint : _v1_R) => (@Eq _v1_R (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient
    _v1_R _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_R _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) _v6_exponents) _v12_endpoint))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_constant _v1_R _v2_ring _v3_variables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring) (@Bool.rec (fun (_v13_comparison : Bool) =>
    ((XMLPrimitives.ifThenElse _v13_comparison (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring))) rfl rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.monomialEqual _v3_variables
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.zeroMonomial _v3_variables) _v6_exponents)))) (fun (_v14_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_induction : ((∀ (_v15_polynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R
    _v3_variables) _v14_previous)), ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables
    (polynomialSum _v1_R _v2_ring _v3_variables _v14_previous _v15_polynomials) _v6_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring _v14_previous (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (_v15_polynomials _v16_index)
    _v6_exponents))))) : Prop)) => (fun (_v18_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_R _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous))) => (@Eq.ndrec _v1_R
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (polynomialSum _v1_R _v2_ring
    _v3_variables _v14_previous (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (_v18_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v19_index)))) _v6_exponents) (fun
    (_v20_endpoint : _v1_R) => ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables
    (polynomialSum _v1_R _v2_ring _v3_variables (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previous)
    _v18_polynomials) _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (_v18_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) _v6_exponents) _v20_endpoint)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient_add _v1_R _v2_ring _v3_variables (_v18_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previous)) (polynomialSum _v1_R _v2_ring _v3_variables
    _v14_previous (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v18_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v21_index)))) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring _v14_previous (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficient _v1_R _v2_ring _v3_variables (_v18_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v22_index)) _v6_exponents))) (_v17_induction (fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previous)) => (_v18_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previous _v23_index)))))))) _v4_count) _v5_polynomials)

theorem inputEquivalence_left (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_rows)) (_v5_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inner)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows _v2_inner _v3_columns)) (MatrixInput _v1_rows _v2_inner
    _v3_columns) (inputEquivalence _v1_rows _v2_inner _v3_columns) (leftIndex _v1_rows _v2_inner _v3_columns _v4_row
    _v5_innerIndex)) = (xmlSumInl% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_row _v5_innerIndex))))
    :=
  ((And.right (PSigma.snd (PSigma.snd (inputEquivalence _v1_rows _v2_inner _v3_columns)))) (xmlSumInl% ((Pos _v1_rows _v2_inner))
    ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_row _v5_innerIndex))))

theorem inputEquivalence_right (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inner)) (_v5_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (inputCount _v1_rows _v2_inner _v3_columns)) (MatrixInput _v1_rows _v2_inner
    _v3_columns) (inputEquivalence _v1_rows _v2_inner _v3_columns) (rightIndex _v1_rows _v2_inner _v3_columns _v4_innerIndex
    _v5_column)) = (xmlSumInr% ((Pos _v1_rows _v2_inner)) ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_innerIndex _v5_column))))
    :=
  ((And.right (PSigma.snd (PSigma.snd (inputEquivalence _v1_rows _v2_inner _v3_columns)))) (xmlSumInr% ((Pos _v1_rows _v2_inner))
    ((Pos _v2_inner _v3_columns)) ((PSigma.mk _v4_innerIndex _v5_column))))

def algorithmRegisters (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst _v5_algorithm)

def algorithmComputation (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Computation _v1_F (inputCount _v2_rows _v3_inner _v4_columns)
    (algorithmRegisters _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)) :=
  (PSigma.fst (PSigma.snd _v5_algorithm))

def algorithmOutput (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) (_v6_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rows)) (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_columns)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (algorithmRegisters _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm)) :=
  ((PSigma.snd (PSigma.snd _v5_algorithm)) _v6_row _v7_column)

def algorithmCost (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationCost _v1_F (inputCount _v2_rows _v3_inner _v4_columns)
    (PSigma.fst _v5_algorithm) (PSigma.fst (PSigma.snd _v5_algorithm)))

end rdpc.MatrixMultiplicationExponent.MatrixFormats

end
