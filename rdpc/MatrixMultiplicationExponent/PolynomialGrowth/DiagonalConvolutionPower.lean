import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower

abbrev BalancedConvolutionFirst (_v1_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor))))

abbrev BalancedConvolutionSecond (_v1_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor))))

abbrev BalancedConvolutionThird (_v1_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v1_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_inputPredecessor))))

def cycleTensor (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v3_Y _v4_Z _v2_X) :=
  (fun (_v7_first : _v3_Y) => (fun (_v8_second : _v4_Z) => (fun (_v9_third : _v2_X) => (_v6_tensor _v9_third _v7_first _v8_second))))

def diagonalConvolutionBalance (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F (BalancedConvolutionFirst _v3_inputPredecessor)
    (BalancedConvolutionSecond _v3_inputPredecessor) (BalancedConvolutionThird _v3_inputPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)))))

theorem doublingSeedConvolutionRankWidth (_v1_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)))) (fun (_v2_twiceWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) _v2_twiceWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)) (fun (_v3_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)))) (fun (_v4_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)) _v4_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v5_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)) _v5_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)))) (fun (_v6_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)) _v6_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)) _v7_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision) (fun (_v8_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_value)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (fun (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidthPredecessor _v1_precision))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (fun (_v10_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_value))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v1_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision)))))))

theorem balancedRankSize (_v1_rankWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) _v1_rankWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v2_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v2_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v3_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v4_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v4_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerAdd _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) _v1_rankWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v5_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_value (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v6_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_rankWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_value _v1_rankWidth))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v7_value
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_rankWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_value _v1_rankWidth))) rfl _v1_rankWidth (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_rankWidth)
    (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_rankWidth)
    rfl) _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_rankWidth))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) _v1_rankWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v10_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) _v1_rankWidth) _v10_value))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth
    _v1_rankWidth) _v1_rankWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v11_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_rankWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_value _v1_rankWidth))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rankWidth _v1_rankWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v12_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_rankWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v12_value _v1_rankWidth))) rfl _v1_rankWidth (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_rankWidth)
    (fun (_v13_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v14_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_rankWidth)
    rfl) _v1_rankWidth (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_rankWidth))))))

def cycleDecomposition (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v6_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v7_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_decomposition :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor
    _v7_rankBound)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F _v3_Y _v4_Z _v2_X _v5_ring
    (cycleTensor _v1_F _v2_X _v3_Y _v4_Z _v5_ring _v6_tensor) _v7_rankBound) :=
  (PSigma.mk (PSigma.fst (PSigma.snd _v8_decomposition)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    (PSigma.mk (PSigma.fst _v8_decomposition) (fun (_v9_first : _v3_Y) => (fun (_v10_second : _v4_Z) => (fun (_v11_third : _v2_X)
    => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v5_ring _v7_rankBound (fun (_v12_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v12_term
    _v11_third) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v12_term _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v12_term _v10_second)))) (fun (_v13_endpoint : _v1_F) => (@Eq _v1_F (_v6_tensor _v11_third _v9_first
    _v10_second) _v13_endpoint)) (@Eq.ndrec _v1_F (_v6_tensor _v11_third _v9_first _v10_second) (fun (_v14_endpoint : _v1_F) =>
    (@Eq _v1_F (_v6_tensor _v11_third _v9_first _v10_second) _v14_endpoint)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v5_ring _v7_rankBound (fun (_v15_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v15_term
    _v11_third) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v15_term _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v15_term _v10_second)))) ((PSigma.snd (PSigma.snd (PSigma.snd _v8_decomposition))) _v11_third _v9_first
    _v10_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v5_ring _v7_rankBound (fun (_v16_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v16_term _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v16_term _v10_second))
    ((PSigma.fst _v8_decomposition) _v16_term _v11_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v5_ring _v7_rankBound (fun (_v17_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rankBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((PSigma.fst _v8_decomposition) _v17_term _v11_third) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v17_term
    _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v17_term _v10_second))) (fun (_v18_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_rankBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v18_term _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v18_term _v10_second))
    ((PSigma.fst _v8_decomposition) _v18_term _v11_third))) (fun (_v19_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_rankBound)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst
    _v8_decomposition) _v19_term _v11_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst
    (PSigma.snd _v8_decomposition)) _v19_term _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v19_term
    _v10_second))) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v19_term _v11_third)
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v19_term _v10_second)) _v20_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v19_term _v11_third)
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v19_term _v10_second)) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v19_term
    _v11_third) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v19_term _v10_second)) _v21_endpoint)) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((PSigma.fst _v8_decomposition) _v19_term _v11_third) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v19_term _v10_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v5_ring
    ((PSigma.fst _v8_decomposition) _v19_term _v11_third) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v19_term _v10_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v5_ring ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v19_term _v10_second)) ((PSigma.fst _v8_decomposition) _v19_term _v11_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v5_ring ((PSigma.fst _v8_decomposition) _v19_term _v11_third)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v5_ring ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_term
    _v9_first) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v19_term _v10_second)))))))))))))

def diagonalConvolutionBalanceDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_inputPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_convolutionDecomposition :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor))) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (BalancedConvolutionFirst
    _v3_inputPredecessor) (BalancedConvolutionSecond _v3_inputPredecessor) (BalancedConvolutionThird _v3_inputPredecessor)
    _v2_ring (diagonalConvolutionBalance _v1_F _v2_ring _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))) (fun
    (_v5_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (BalancedConvolutionFirst _v3_inputPredecessor)
    (BalancedConvolutionSecond _v3_inputPredecessor) (BalancedConvolutionThird _v3_inputPredecessor) _v2_ring
    (diagonalConvolutionBalance _v1_F _v2_ring _v3_inputPredecessor) _v5_rank))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition (cycleDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition)) (cycleDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) (cycleDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition
    _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution
    _v1_F _v2_ring _v3_inputPredecessor) (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition (cycleDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition)) (cycleDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) _v2_ring (cycleTensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) (cycleDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_inputPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.diagonalConvolution _v1_F _v2_ring
    _v3_inputPredecessor) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor) _v4_convolutionDecomposition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v6_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_inputPredecessor)))
    (balancedRankSize (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_inputPredecessor))))

end rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DiagonalConvolutionPower

end
