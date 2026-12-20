import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts

def splitSquarePosition (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)))) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_a _v1_a) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_b
    _v2_b)) :=
  (rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers.splitMatrixPosition _v1_a _v2_b _v1_a _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b))) _v3_index))

def squareProductIndex (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_a :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_b : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a
    _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v5_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v5_index)))))

def squareProductRestriction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_a :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_b : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (fun (_v5_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (squareProductIndex _v1_K _v2_ring _v3_a _v4_b
    _v5_coordinate)) (fun (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (squareProductIndex _v1_K _v2_ring _v3_a _v4_b
    _v6_coordinate)) (fun (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (squareProductIndex _v1_K _v2_ring _v3_a _v4_b
    _v7_coordinate)) (fun (_v8_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (fun (_v9_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (fun (_v10_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z))))) (fun
    (_v11_replacement : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v8_x _v9_y _v10_z) _v11_replacement)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b _v4_b) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd (splitSquarePosition
    _v3_a _v4_b _v10_z)))) (fun (_v12_replacement : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v8_x _v9_y _v10_z) _v12_replacement)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v3_a _v3_a _v3_a) (PSigma.fst
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.fst (splitSquarePosition
    _v3_a _v4_b _v10_z))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b
    _v4_b _v4_b) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y))
    (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))) (fun (_v13_replacement : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v8_x _v9_y _v10_z) _v13_replacement))
    (rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers.matrixProduct_coefficient _v1_K _v2_ring _v3_a _v3_a _v3_a
    _v4_b _v4_b _v4_b (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v8_x) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v9_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_a _v4_b))) _v10_z)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b _v4_b) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd (splitSquarePosition
    _v3_a _v4_b _v10_z)))) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K
    _v2_ring _v3_a _v3_a _v3_a) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.fst (splitSquarePosition _v3_a _v4_b
    _v9_y)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))) (fun (_v14_replacement : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v3_a _v3_a _v3_a) (PSigma.fst
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.fst (splitSquarePosition
    _v3_a _v4_b _v10_z))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b
    _v4_b _v4_b) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y))
    (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v14_replacement ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b
    _v4_b) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v10_z)))))) rfl ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z)))) (fun
    (_v15_replacement : _v1_K) => (@Eq _v1_K _v15_replacement ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z)))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v3_a _v3_a _v3_a) (PSigma.fst
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.fst (splitSquarePosition
    _v3_a _v4_b _v10_z))) ((rdpc.MatrixMultiplicationExponent.TensorData.tensorFromCoordinates_ofTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a
    _v3_a) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v3_a _v3_a _v3_a)) (PSigma.fst
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.fst (splitSquarePosition
    _v3_a _v4_b _v10_z)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b
    _v4_b) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v10_z))) (fun (_v16_replacement : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b _v4_b) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd (splitSquarePosition
    _v3_a _v4_b _v10_z)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    _v16_replacement))) rfl ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z))))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))) (fun
    (_v17_replacement : _v1_K) => (@Eq _v1_K _v17_replacement ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b _v4_b) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd (splitSquarePosition
    _v3_a _v4_b _v10_z))) ((rdpc.MatrixMultiplicationExponent.TensorData.tensorFromCoordinates_ofTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b
    _v4_b) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_K _v2_ring _v4_b _v4_b _v4_b)) (PSigma.snd
    (splitSquarePosition _v3_a _v4_b _v8_x)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)) (PSigma.snd (splitSquarePosition
    _v3_a _v4_b _v10_z)))))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)))
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v8_x) (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v9_y)
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v10_z)) (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)))
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v8_x) (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v9_y)
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v10_z)) (fun (_v18_replacement : _v1_K) => (@Eq _v1_K _v18_replacement
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)))
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v8_x) (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v9_y)
    (squareProductIndex _v1_K _v2_ring _v3_a _v4_b _v10_z)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_a)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_a _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_a) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_a)) (PSigma.fst (splitSquarePosition _v3_a _v4_b _v10_z)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v8_x)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v9_y)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_b _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_b) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_b)) (PSigma.snd (splitSquarePosition _v3_a _v4_b _v10_z))))))))))

def squareUnitRestriction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v3_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v4_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v5_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v7_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v8_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v9_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_x _v7_y
    _v9_replacement) = ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v10_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_x
    _v10_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v11_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v11_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl _v6_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v6_x)) _v7_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v7_y)) _v8_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique _v8_z))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts

end
