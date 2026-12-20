import rdpc.MatrixMultiplicationExponent.Application.OperationCounts
import rdpc.MatrixMultiplicationExponent.Application.Rectangular
import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding
import rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.GrowthDerivation
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application

def paddedSquareApplicationProgram (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_blockSize _v3_blockSize _v3_blockSize
    _v4_rank)) (_v6_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_fits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_size
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_blockSize _v6_depth))) :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v7_size _v7_size _v7_size) :=
  (Rectangular.paddedRectangularProgram _v1_F _v2_field _v3_blockSize _v3_blockSize _v3_blockSize _v4_rank _v5_decomposition
    _v6_depth _v7_size _v7_size _v7_size _v8_fits _v8_fits _v8_fits)

abbrev SquareCompilerPlan (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : Type _ :=
  (PSigma (fun (_v5_selectedCertificate :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision)) =>
    (PSigma (fun (_v6_sideLargeEnough : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    _v5_selectedCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)))) => (∀ (_v7_sizeSelected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v8_sizePositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v7_sizeSelected)), (PSigma (fun (_v9_compiledAlg : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F
    _v7_sizeSelected _v7_sizeSelected _v7_sizeSelected)) => (And (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v7_sizeSelected _v7_sizeSelected
    _v7_sizeSelected _v9_compiledAlg) ((paddedSquareApplicationProgram _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v5_selectedCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v5_selectedCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_selectedCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v5_selectedCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v7_sizeSelected _v6_sideLargeEnough _v8_sizePositive)) _v7_sizeSelected (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v5_selectedCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v7_sizeSelected _v6_sideLargeEnough
    _v8_sizePositive)))) = _v9_compiledAlg))))))))))

abbrev SquareApplicationKernel (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) : Type _ :=
  (PSigma (fun (_v3_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v5_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_blockSize _v3_blockSize _v3_blockSize
    _v4_rank)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_blockSize)))))))

def squareBlockSideAtPrecision (_v1_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_precision)) (_v3_base :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_baseAtLeastTwo : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_base)) : (PSigma (fun (_v5_blockSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_blockSide))) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v1_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v1_precision)) _v4_baseAtLeastTwo (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_lower
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_lower
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_base (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v1_precision))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono _v3_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v1_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v3_base (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v4_baseAtLeastTwo) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_precision
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v2_positivePrecision)) _v3_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v3_base))))

def assembleSquareApplicationKernel (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v5_certificate :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision)) :
    (SquareApplicationKernel _v1_F _v2_field) :=
  (PSigma.mk (PSigma.fst (squareBlockSideAtPrecision _v3_precision _v4_positivePrecision (PSigma.fst _v5_certificate) (PSigma.fst
    (PSigma.snd (PSigma.snd _v5_certificate))))) (PSigma.mk (PSigma.fst (PSigma.snd _v5_certificate)) (PSigma.mk (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_certificate)))) (PSigma.snd (squareBlockSideAtPrecision _v3_precision
    _v4_positivePrecision (PSigma.fst _v5_certificate) (PSigma.fst (PSigma.snd (PSigma.snd _v5_certificate))))))))

abbrev PackedSquareSeed (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v4_K : Type) => (PSigma (fun (_v5_coefficientRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v4_K)) => (PSigma (fun (_v6_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v4_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_coefficientRing)) => (PSigma (fun
    (_v7_projection : (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v4_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_coefficientRing _v6_embedding)) => (PSigma
    (fun (_v8_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_coordinates :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v4_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_coefficientRing _v6_embedding _v8_degree)) =>
    (PSigma (fun (_v10_seedSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v11_seedRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_sideAtLeastTwo :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_seedSide))
    => (PSigma (fun (_v13_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v4_K
    _v5_coefficientRing _v10_seedSide _v10_seedSide _v10_seedSide _v11_seedRank)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v11_seedRank
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_seedSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))

abbrev SquareRestrictionInputs (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v4_carrier : Type) => (PSigma (fun (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v4_carrier)) => (PSigma (fun (_v6_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v4_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_ring)) => (PSigma (fun (_v7_projection :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v4_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_ring _v6_embedding)) => (PSigma (fun
    (_v8_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_coordinates :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v4_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_ring _v6_embedding _v8_degree)) => (PSigma
    (fun (_v10_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v11_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v4_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))))) => (PSigma (fun (_v15_distinctUnits : (∀ (_v13_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))))), (∀ (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))))), (((_v13_first = _v14_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v4_carrier _v5_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v4_carrier _v5_ring (_v12_nodes _v14_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v4_carrier _v5_ring (_v12_nodes _v13_first)))))))) => (PSigma (fun
    (_v16_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v4_carrier _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v4_carrier _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_carrier _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision))) _v10_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v4_carrier _v5_ring
    _v11_side))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_copies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v10_copies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v11_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))

def packedSquareSeedRank (_v1_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v1_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    _v2_copies))

def squareConvolutionRecoveryWeights (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_lengthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)))
    (_v7_distinctUnits : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))), (∀
    (_v6_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))),
    (((_v5_first = _v6_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v5_first)))))))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRows _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    _v7_distinctUnits))

theorem squareConvolutionRecoveryCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_lengthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)))
    (_v7_distinctUnits : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))), (∀
    (_v6_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))),
    (((_v5_first = _v6_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v6_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v5_first)))))))) :
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.ConvolutionPowerRecovery _v1_F _v2_ring
    _v3_lengthPredecessor _v4_nodes (squareConvolutionRecoveryWeights _v1_F _v2_ring _v3_lengthPredecessor _v4_nodes
    _v7_distinctUnits)) :=
  (fun (_v8_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_bounded :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v8_degree
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) => (fun
    (_v10_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.bounded_interpolation_unique _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (fun (_v11_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) => (fun
    (_v12_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) => (fun
    (_v13_distinct : (((_v11_first = _v12_second) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.unitWitness_isUnit _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v4_nodes _v12_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v4_nodes _v11_first))) (_v7_distinctUnits _v11_first
    _v12_second _v13_distinct))))) (fun (_v14_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) (fun
    (_v15_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRows _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    _v7_distinctUnits)) _v14_coefficient _v15_sample) ((fun (_v16_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v16_node) _v8_degree)) _v15_sample))))) (fun
    (_v17_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v8_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v17_degree))) (fun (_v18_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node) _v8_degree) (fun
    (_v19_sample : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) (fun
    (_v20_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v21_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) (fun
    (_v22_sample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRows _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    _v7_distinctUnits)) _v21_coefficient _v22_sample) ((fun (_v23_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v23_node) _v8_degree)) _v22_sample)))))
    _v20_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v20_degree))))) _v19_sample))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrange_synthesis_evaluation _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRows _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    _v7_distinctUnits)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRowsCardinal _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v4_nodes
    _v7_distinctUnits) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsUnitLaw _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v4_nodes _v7_distinctUnits)) (fun (_v24_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v24_node) _v8_degree))) _v18_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) (fun
    (_v25_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v26_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v8_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v26_degree))) _v25_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v25_degree))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) (fun
    (_v27_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v28_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v8_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v28_degree))) _v27_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v27_degree))))) (fun (_v29_endpoint : _v1_F) => (@Eq _v1_F _v29_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    _v3_lengthPredecessor) (fun (_v30_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((fun (_v31_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    _v8_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v31_degree))) _v30_degree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor)
    _v30_degree))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_nodes _v18_node) _v8_degree)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.bounded_monomial_evaluation _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth _v3_lengthPredecessor) _v8_degree
    _v9_bounded (_v4_nodes _v18_node)))))) _v10_coefficient))))

def assemblePackedSquareSeed (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v5_restrictionInputs : (SquareRestrictionInputs _v1_F
    _v2_field _v3_precision)) : (PackedSquareSeed _v1_F _v2_field _v3_precision) :=
  ((fun (_v7_finiteSeed : (PSigma (fun (_v6_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition (PSigma.fst _v5_restrictionInputs) (PSigma.fst
    (PSigma.snd _v5_restrictionInputs)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_restrictionInputs)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_restrictionInputs)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_restrictionInputs)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision)))))))) => (PSigma.mk (PSigma.fst _v5_restrictionInputs) (PSigma.mk (PSigma.fst (PSigma.snd
    _v5_restrictionInputs)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v5_restrictionInputs))) (PSigma.mk (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_restrictionInputs))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_restrictionInputs)))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_restrictionInputs)))))))) (PSigma.mk (packedSquareSeedRank _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))) (PSigma.mk (And.left (PSigma.snd
    _v7_finiteSeed)) (PSigma.mk (PSigma.fst _v7_finiteSeed) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision) (fun (_v8_rightExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_rightExponent (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))) _v3_precision) (fun (_v9_leftExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))) _v9_leftExponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (And.right (PSigma.snd _v7_finiteSeed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_precision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v10_leftOuter : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v3_precision) _v10_leftOuter)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_precision) (fun (_v11_leftInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v11_leftInner)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_precision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v12_leftAssoc :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_leftAssoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_precision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_precision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))) (fun
    (_v13_rightOuter : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) _v3_precision) _v13_rightOuter)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_precision) (fun (_v14_rightInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v14_rightInner))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_precision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (fun
    (_v15_rightAssoc : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v15_rightAssoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_precision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.theActualPackedBalancedConvolutionRestrictionGivesTheSameDoublingSeed
    (PSigma.fst _v5_restrictionInputs) (PSigma.fst (PSigma.snd _v5_restrictionInputs)) _v3_precision (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))))
    (squareConvolutionRecoveryWeights (PSigma.fst _v5_restrictionInputs) (PSigma.fst (PSigma.snd _v5_restrictionInputs))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_restrictionInputs))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))))) (squareConvolutionRecoveryCorrect (PSigma.fst _v5_restrictionInputs)
    (PSigma.fst (PSigma.snd _v5_restrictionInputs)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_restrictionInputs))))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))))) _v4_positivePrecision (And.left (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_restrictionInputs)))))))))))) (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))))))))))

abbrev PackedSquareAlgebraAtOrder (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v5_carrier : Type) => (PSigma (fun (_v6_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v5_carrier)) => (PSigma (fun (_v7_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring)) => (PSigma (fun (_v8_projection :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring _v7_embedding)) => (PSigma (fun
    (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_coordinates :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring _v7_embedding _v9_degree)) => (PSigma
    (fun (_v11_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))) => (PSigma (fun (_v14_distinctUnits : (∀ (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))), (∀ (_v13_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))), (((_v12_first = _v13_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v5_carrier _v6_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v11_nodes _v13_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v11_nodes _v12_first)))))))) => (PSigma (fun
    (_v15_interpolationNodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) => (PSigma (fun (_v17_interpolationUnits : (∀ (_v16_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v5_carrier _v6_ring (_v15_interpolationNodes
    _v16_position)))) => (∀ (_v18_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (∀ (_v19_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (((_v18_first = _v19_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v5_carrier _v6_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v15_interpolationNodes
    _v18_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v15_interpolationNodes
    _v19_second)))))))))))))))))))))))))))

abbrev PackedSquareAlgebra (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PackedSquareAlgebraAtOrder _v1_F _v2_field (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.certificateOrder _v3_precision) _v4_steps)

def constructScheduleForBlock (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_recipe : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder
    _v3_order _v4_steps)) : (PSigma (fun (_v7_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v8_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v7_diagonalSize _v8_catalystSide _v9_resultSide)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.CatalyticGrowthAtBlockAtOrder _v5_blockSize
    _v3_order _v4_steps _v6_recipe _v9_resultSide))))))))) :=
(rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.assemblePackedCatalyticTerminalDataAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v6_recipe
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.terminalMultiplicities _v4_steps
    _v5_blockSize) (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalytic_terminal_weightsAtBlockAtOrder
    _v5_blockSize _v3_order _v4_steps _v6_recipe))) (And.right (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalytic_terminal_weightsAtBlockAtOrder
    _v5_blockSize _v3_order _v4_steps _v6_recipe))) (fun (_v11_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v12_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.alignFinalCatalyticSeedDataAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v6_recipe _v11_diagonalSize _v12_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.carryCatalyticPrefixDataAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_steps)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v4_steps)) _v6_recipe
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.terminalMultiplicities _v4_steps
    _v5_blockSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.terminalPositionValue
    _v4_steps)
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticRecipeFoldDataAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v6_recipe (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_steps)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v4_steps)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_steps)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v4_steps)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.terminalMultiplicities _v4_steps
    _v5_blockSize) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalytic_terminal_weightsAtBlockAtOrder
    _v5_blockSize _v3_order _v4_steps _v6_recipe)))))

def constructCatalyticSquareScheduleDataAtOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v3_order _v4_steps))
    : (PSigma (fun (_v6_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v1_K _v2_ring _v3_order _v4_steps _v6_diagonalSize _v7_catalystSide _v8_resultSide)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.CatalyticGrowthAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v3_order _v4_steps _v5_recipe _v8_resultSide))))))))) :=
  (constructScheduleForBlock _v1_K _v2_ring _v3_order _v4_steps
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v5_recipe)

def constructCatalyticSquareScheduleData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipe _v3_precision _v4_steps)) :
    (PSigma (fun (_v6_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    _v1_K _v2_ring _v3_precision _v4_steps _v6_diagonalSize _v7_catalystSide _v8_resultSide)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.CatalyticGrowthAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    _v3_precision _v4_steps _v5_recipe _v8_resultSide))))))))) :=
  (constructCatalyticSquareScheduleDataAtOrder _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.certificateOrder _v3_precision) _v4_steps _v5_recipe)

theorem interpolationPrefixInjective (_v1_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_fits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_prefix
    _v2_length)) (_v4_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_prefix)) (_v5_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_prefix)) (_v6_same :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v5_second) _v3_fits)))) : (_v4_first = _v5_second) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_prefix _v4_first _v5_second (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v5_second) _v3_fits))) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits))) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first) _v8_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits))) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v5_second) _v3_fits))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits)) (fun (_v10_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v4_first)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v4_first) _v3_fits)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_length _v10_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v5_second) _v3_fits)) _v6_same))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_prefix _v5_second)) _v1_prefix _v2_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_prefix _v5_second) _v3_fits))))

def supplyBlockReserveAtOrder (_v1_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_total :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_reserveCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_K : Type) (_v5_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v4_K)) (_v6_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v7_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v1_blockSize _v4_K _v5_ring _v6_order _v7_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) (_v12_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v4_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))))) (_v15_separated : (∀ (_v13_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))))), (∀ (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v6_order)))))), ((((_v13_first = _v14_second) → False) :
    Prop) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v4_K _v5_ring (_v12_nodes _v14_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v4_K _v5_ring (_v12_nodes _v13_first)))))))) : (PSigma (fun
    (_v16_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v4_K
    _v5_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_blockSize _v2_total) _v3_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v6_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_reserveCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v6_order))) _v1_blockSize) _v2_total)))) => True)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.buildBlockReserveAtOrder _v1_blockSize
    _v2_total _v3_reserveCopies _v4_K _v5_ring _v6_order _v7_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide _v11_geometry
    _v12_nodes (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRows _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) _v12_nodes (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) _v12_nodes _v15_separated))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeRowsCardinal _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) _v12_nodes (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsFromUnits
    _v4_K _v5_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) _v12_nodes _v15_separated)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.lagrangeInverseFactorsUnitLaw _v4_K _v5_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v6_order)))) _v12_nodes _v15_separated)))

def combineExactStages (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_nonzero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_rounds)) (_v8_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_largeOrder :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (PSigma.fst _v3_order))) (_v12_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) (_v13_blocks :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds _v13_blocks) = _v14_total)) (_v16_extra :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_samples : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_capacityFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_samples
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v4_steps) _v6_rounds)) _v13_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))) (_v19_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))) (_v21_interpolationUnits : (∀ (_v20_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v19_interpolationNodes _v20_position))))
    (_v24_interpolationSeparation : (∀ (_v22_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))), (∀ (_v23_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))), (((_v22_first = _v23_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v19_interpolationNodes _v22_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v19_interpolationNodes _v23_second))))))))
    (_v25_reserveFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))) (_v29_exactStages : (PSigma (fun
    (_v28_witness : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v26_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))) ((fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v27_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) => True))) : (PSigma (fun (_v30_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True)) :=
  ((fun (_v32_sharedExactificationWitness6 : (PSigma (fun (_v31_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True))) => ((fun (_v34_selectedStage :
    (PSigma (fun (_v33_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True))) => (PSigma.mk (PSigma.fst
    _v34_selectedStage) True.intro)) _v32_sharedExactificationWitness6)) ((fun (_v36_sharedExactificationWitness5 : (PSigma (fun
    (_v35_witness : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v38_selectedStage : (PSigma (fun (_v37_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v40_selectedStage : (PSigma (fun (_v39_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total))) (PSigma.fst _v38_selectedStage) (PSigma.fst
    _v40_selectedStage)) True.intro))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.discardCatalystAfterBlocksAtOrder
    _v5_blockSize _v6_rounds _v13_blocks _v14_total _v15_factors _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize
    _v9_catalystSide _v10_resultSide _v12_geometry))) _v36_sharedExactificationWitness5)) ((fun (_v42_sharedExactificationWitness4
    : (PSigma (fun (_v41_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v44_selectedStage : (PSigma (fun (_v43_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v46_sharedExactificationWitness3 : (PSigma (fun (_v45_witness
    : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v48_selectedStage : (PSigma (fun (_v47_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (PSigma.fst _v44_selectedStage) (PSigma.fst _v48_selectedStage)) True.intro))
    _v46_sharedExactificationWitness3)) ((fun (_v50_sharedExactificationWitness2 : (PSigma (fun (_v49_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => ((fun (_v52_selectedStage : (PSigma (fun (_v51_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.reuseCatalystAcrossBlocksData _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput
    _v5_blockSize _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds) _v13_blocks (PSigma.fst _v52_selectedStage))) _v50_sharedExactificationWitness2))
    ((fun (_v55_sharedExactificationWitness1 : (PSigma (fun (_v54_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)) ((fun (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v53_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) => True))) => ((fun (_v58_selectedStage : (PSigma (fun (_v57_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)) ((fun (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v56_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) => True))) => ((fun (_v61_selectedStage : (PSigma (fun (_v60_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v59_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v12_geometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v62_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    ((fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v63_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    ((fun (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v64_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v65_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v66_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v66_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v67_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v67_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K ((fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v12_geometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring ((PSigma.fst (PSigma.snd _v12_geometry)) _v68_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v12_geometry))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v10_resultSide) _v6_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (PSigma.fst _v58_selectedStage) (PSigma.fst _v61_selectedStage)) True.intro))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.compactFinalSquareAlignmentAtBlockAtOrder
    _v5_blockSize _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide _v12_geometry)))
    _v55_sharedExactificationWitness1)) ((fun (_v71_selectedStage : (PSigma (fun (_v70_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v69_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) => True))) => ((fun (_v75_sharedExactificationWitness0 : (PSigma (fun (_v74_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v72_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))) ((fun (_v73_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v73_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) => True))) => ((fun (_v79_selectedStage : (PSigma (fun (_v78_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v76_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v76_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))) ((fun (_v77_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v77_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) => True))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v80_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v80_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v81_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v81_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v82_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v82_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v83_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v83_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    ((fun (_v84_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v84_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    ((fun (_v85_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v85_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v12_geometry))))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v86_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v86_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v87_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v87_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v88_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v88_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry)))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v17_samples)
    ((fun (_v89_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v12_geometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    ((PSigma.fst (PSigma.snd _v12_geometry)) _v89_index) _v6_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v12_geometry))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K ((fun (_v90_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v12_geometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring ((PSigma.fst (PSigma.snd _v12_geometry)) _v90_index) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst _v12_geometry))))
    (PSigma.fst _v71_selectedStage) (PSigma.fst _v79_selectedStage)) True.intro)) _v75_sharedExactificationWitness0))
    _v29_exactStages)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.alignSampledBlock
    _v17_samples _v5_blockSize _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide
    _v12_geometry)))))) _v42_sharedExactificationWitness4)) ((fun (_v92_selectedStage : (PSigma (fun (_v91_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total)))) => True))) => ((fun
    (_v94_selectedStage : (PSigma (fun (_v93_witness :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) => True))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds)))) _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) _v5_blockSize) _v14_total)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.sampledBlockInput _v5_blockSize
    _v6_rounds _v1_K _v2_ring _v3_order _v4_steps _v17_samples) _v13_blocks)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v8_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v9_catalystSide)) _v6_rounds))) (PSigma.fst _v92_selectedStage) (PSigma.fst _v94_selectedStage)) True.intro))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.allocateSampledBlocks _v17_samples
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v3_order)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v5_blockSize _v6_rounds _v13_blocks _v14_total _v15_factors
    _v16_extra _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide _v12_geometry
    _v18_capacityFits))) (supplyBlockReserveAtOrder _v5_blockSize _v14_total _v16_extra _v1_K _v2_ring _v3_order _v4_steps
    _v8_diagonalSize _v9_catalystSide _v10_resultSide _v12_geometry (fun (_v95_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))) => (_v19_interpolationNodes
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v95_entry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v95_entry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v95_entry) _v25_reserveFits)))) (fun
    (_v96_leftNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))) => (fun (_v97_rightNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))))) => (fun (_v98_distinct : (((_v96_leftNode
    = _v97_rightNode) → False) : Prop)) => (_v24_interpolationSeparation
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode) _v25_reserveFits))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode) _v25_reserveFits)) (fun
    (_v99_coincidence : ((rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v97_rightNode) _v25_reserveFits)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order)))) _v96_leftNode) _v25_reserveFits)))) =>
    (_v98_distinct (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) _v97_rightNode (fun (_v100_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order))))) _v100_changed _v97_rightNode)) rfl _v96_leftNode (interpolationPrefixInjective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))) _v25_reserveFits _v97_rightNode _v96_leftNode
    _v99_coincidence)))))))))))))

def constantSquareSampleData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree)))
    (_v7_unitDifferences : (∀ (_v5_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), (∀ (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))),
    (((_v5_first = _v6_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v4_nodes _v5_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v4_nodes _v6_second)))))))) : (PSigma (fun (_v8_weights
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree))) => ((∀ (_v9_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) (fun (_v10_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v8_weights _v10_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_degree) (fun (_v11_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v9_coefficients _v11_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (_v4_nodes _v10_sample) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_degree) _v11_coefficient)))))))) = (_v9_coefficients
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v3_degree)))) : Prop))) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.constantInterpolationWeights _v1_K _v2_ring
    _v3_degree _v4_nodes _v7_unitDifferences)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.constantInterpolationWeightsCorrect _v1_K _v2_ring
    _v3_degree _v4_nodes _v7_unitDifferences))

def runCatalyticBlocksAtSize (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_blockSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_nonzero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_rounds)) (_v8_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_largeOrder :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (PSigma.fst _v3_order))) (_v12_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    _v5_blockSize _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) (_v13_blocks :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds _v13_blocks) = _v14_total)) (_v16_extra :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_capacityFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))) (PSigma.fst _v12_geometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v4_steps) _v6_rounds)) _v13_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v6_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v16_extra))) (_v18_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))) (_v20_interpolationUnits : (∀ (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))),
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v18_interpolationNodes _v19_position))))
    (_v23_interpolationSeparation : (∀ (_v21_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))), (∀ (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))), (((_v21_first = _v22_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v18_interpolationNodes _v21_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v18_interpolationNodes _v22_second))))))))
    (_v24_reserveFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v3_order))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))) : (PSigma (fun (_v25_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True)) :=
  ((fun (_v27_exactifiedStages : (PSigma (fun (_v26_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_blockSize _v14_total) _v16_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide _v14_total)))) => True))) => _v27_exactifiedStages) ((fun
    (_v32_selectedStage : (PSigma (fun (_v28_weights : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))) => ((∀ (_v29_coefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))) (fun (_v30_sample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v28_weights _v30_sample)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))) (fun (_v31_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v29_coefficients _v31_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (_v18_interpolationNodes _v30_sample)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))) _v31_coefficient)))))))) = (_v29_coefficients (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize))))))) : Prop)))) => (combineExactStages _v1_K _v2_ring _v3_order _v4_steps _v5_blockSize _v6_rounds _v7_nonzero
    _v8_diagonalSize _v9_catalystSide _v10_resultSide _v11_largeOrder _v12_geometry _v13_blocks _v14_total _v15_factors _v16_extra
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)))) (PSigma.fst _v12_geometry)) _v17_capacityFits _v18_interpolationNodes _v20_interpolationUnits
    _v23_interpolationSeparation _v24_reserveFits
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.foldExactStagesData _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize)))) (PSigma.fst _v12_geometry) (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v12_geometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring ((PSigma.fst (PSigma.snd _v12_geometry)) _v33_index) _v6_rounds)) (fun (_v34_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v12_geometry))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.exactifyPolynomialStageData _v1_K
    _v2_ring ((PSigma.fst (PSigma.snd _v12_geometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition (PSigma.fst
    _v12_geometry) _v34_stage)) ((PSigma.fst (PSigma.snd _v12_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (PSigma.fst _v12_geometry) _v34_stage)) _v6_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v5_blockSize)) ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v12_geometry))))) _v34_stage)
    _v18_interpolationNodes _v20_interpolationUnits (PSigma.fst _v32_selectedStage) (PSigma.snd _v32_selectedStage))))))
    (constantSquareSampleData _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v5_blockSize))) _v18_interpolationNodes
    _v23_interpolationSeparation)))

def runCatalyticBlocksAtOrder (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_nonzero
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_rounds)) (_v7_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_largeOrder :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (PSigma.fst _v3_order))) (_v11_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v1_K _v2_ring _v3_order _v4_steps _v7_diagonalSize _v8_catalystSide _v9_resultSide)) (_v12_blocks :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_factors : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds _v12_blocks) = _v13_total)) (_v15_extra :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_capacityFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (PSigma.fst _v11_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v4_steps) _v5_rounds)) _v12_blocks) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v5_rounds))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v3_order) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v15_extra))) (_v17_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) (_v19_interpolationUnits : (∀ (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v17_interpolationNodes
    _v18_position)))) (_v22_interpolationSeparation : (∀ (_v20_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (∀ (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (((_v20_first = _v21_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v17_interpolationNodes _v20_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v17_interpolationNodes _v21_second)))))))) : (PSigma
    (fun (_v23_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v13_total) _v15_extra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_resultSide _v13_total)))) => True)) :=
  (runCatalyticBlocksAtSize _v1_K _v2_ring _v3_order _v4_steps
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v5_rounds _v6_nonzero _v7_diagonalSize _v8_catalystSide _v9_resultSide _v10_largeOrder _v11_geometry _v12_blocks
    _v13_total _v14_factors _v15_extra _v16_capacityFits _v17_interpolationNodes _v19_interpolationUnits
    _v22_interpolationSeparation
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.reserveDigitsFitInterpolationGridAtPowerAtOrder
    _v3_order _v4_steps _v5_rounds _v6_nonzero))

def runCatalyticSquareStagesAtOrder (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_rounds : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_nonzero
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_rounds)) (_v7_withinPower :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps))) (_v8_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v11_largeOrder : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (PSigma.fst _v3_order))) (_v12_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide)) (_v13_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) (_v15_interpolationUnits : (∀ (_v14_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v13_interpolationNodes
    _v14_position)))) (_v18_interpolationSeparation : (∀ (_v16_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (∀ (_v17_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (((_v16_first = _v17_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v13_interpolationNodes _v16_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v13_interpolationNodes _v17_second)))))))) : (PSigma
    (fun (_v19_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K
    _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveAtOrder _v3_order
    _v4_steps) _v5_rounds))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => True)) :=
  (runCatalyticBlocksAtOrder _v1_K _v2_ring _v3_order _v4_steps _v5_rounds _v6_nonzero _v8_diagonalSize _v9_catalystSide
    _v10_resultSide _v11_largeOrder _v12_geometry _v5_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.squareBlockCount _v5_rounds)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveAtOrder _v3_order
    _v4_steps) _v5_rounds)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.interpolationGeometryPaysCapacityAtPowerAtOrder
    _v1_K _v2_ring _v3_order _v4_steps _v8_diagonalSize _v9_catalystSide _v10_resultSide _v12_geometry _v5_rounds _v7_withinPower)
    _v13_interpolationNodes _v15_interpolationUnits _v18_interpolationSeparation)

def exactifyCatalyticSquareScheduleDataAtPowerAtOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_largeOrder : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) (PSigma.fst _v3_order))) (_v9_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlockAtOrder
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) _v1_K _v2_ring _v3_order _v4_steps _v5_diagonalSize _v6_catalystSide _v7_resultSide)) (_v10_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) (_v12_interpolationUnits : (∀ (_v11_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v10_interpolationNodes
    _v11_position)))) (_v15_interpolationSeparation : (∀ (_v13_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (∀ (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))), (((_v13_first = _v14_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v10_interpolationNodes _v13_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v10_interpolationNodes _v14_second)))))))) (_v16_rounds
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_nonzero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_rounds))
    (_v18_withinPower : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth _v3_order))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserveAtOrder _v3_order
    _v4_steps) _v16_rounds))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) :=
  (PSigma.fst (runCatalyticSquareStagesAtOrder _v1_K _v2_ring _v3_order _v4_steps _v16_rounds _v17_nonzero _v18_withinPower
    _v5_diagonalSize _v6_catalystSide _v7_resultSide _v8_largeOrder _v9_geometry (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) => (_v10_interpolationNodes (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v19_index) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v19_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v19_index) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))))) (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) => (_v12_interpolationUnits (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v20_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))))) (fun (_v21_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) => (fun (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))))) => (fun (_v23_distinct : ((_v21_first = _v22_second) → False)) => (_v15_interpolationSeparation
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))) (fun (_v24_same : ((rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v21_first) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) _v22_second) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))))))) => (_v23_distinct (interpolationPrefixInjective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerAtOrder _v3_order
    _v4_steps) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder
    _v3_order _v4_steps) _v18_withinPower (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBoundsAtOrder _v3_order
    _v4_steps)))))) _v21_first _v22_second _v24_same)))))))))

def exactifyCatalyticSquareScheduleDataAtPower (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v9_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    _v1_K _v2_ring _v3_precision _v4_steps _v5_diagonalSize _v6_catalystSide _v7_resultSide)) (_v10_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))) (_v12_interpolationUnits : (∀ (_v11_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v10_interpolationNodes
    _v11_position)))) (_v15_interpolationSeparation : (∀ (_v13_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (∀ (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (((_v13_first = _v14_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v10_interpolationNodes _v13_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v10_interpolationNodes _v14_second)))))))) (_v16_rounds
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_nonzero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_rounds))
    (_v18_withinPower : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision
    _v4_steps))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserve _v3_precision
    _v4_steps) _v16_rounds))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) :=
  (exactifyCatalyticSquareScheduleDataAtPowerAtOrder _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.certificateOrder _v3_precision) _v4_steps _v5_diagonalSize
    _v6_catalystSide _v7_resultSide (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameterAtLeastSixteen
    _v3_precision _v8_positivePrecision) _v9_geometry _v10_interpolationNodes _v12_interpolationUnits _v15_interpolationSeparation
    _v16_rounds _v17_nonzero _v18_withinPower)

def exactifyCatalyticSquareScheduleData (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v9_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    _v1_K _v2_ring _v3_precision _v4_steps _v5_diagonalSize _v6_catalystSide _v7_resultSide)) (_v10_interpolationNodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))) (_v12_interpolationUnits : (∀ (_v11_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring (_v10_interpolationNodes
    _v11_position)))) (_v15_interpolationSeparation : (∀ (_v13_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (∀ (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    _v4_steps))))))), (((_v13_first = _v14_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v10_interpolationNodes _v13_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (_v10_interpolationNodes _v14_second)))))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    _v4_steps)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision _v4_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) :=
  (exactifyCatalyticSquareScheduleDataAtPower _v1_K _v2_ring _v3_precision _v4_steps _v5_diagonalSize _v6_catalystSide
    _v7_resultSide _v8_positivePrecision _v9_geometry _v10_interpolationNodes _v12_interpolationUnits _v15_interpolationSeparation
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision _v4_steps)
    (And.left (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBounds
    _v3_precision _v4_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision
    _v4_steps)))

def packedSquareSeedSide (_v1_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_terminalWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_terminalWidth (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v1_precision _v2_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))

def constructPackedCatalyticRestriction (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v7_recipe : (PSigma (fun (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) (_v8_algebra : (PackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) : (PSigma (fun
    (_v9_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction (PSigma.fst _v8_algebra)
    (PSigma.fst (PSigma.snd _v8_algebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies (PSigma.fst _v8_algebra)
    (PSigma.fst (PSigma.snd _v8_algebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) _v9_side))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) :=
  ((fun (_v15_catalyticSchedule : (PSigma (fun (_v11_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma
    (fun (_v12_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_geometry :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.catalyticGeometryOnTheActualPackedBalancedSeedBlocksAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) _v3_precision (PSigma.fst _v7_recipe)
    _v11_diagonalSize _v12_catalystSide _v13_resultSide)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.CatalyticGrowthAtBlock
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) _v3_precision (PSigma.fst _v7_recipe) (PSigma.snd _v7_recipe) _v13_resultSide)))))))))) => ((fun
    (_v18_catalyticRestrictionResult : (PSigma (fun (_v16_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v17_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies (PSigma.fst _v8_algebra)
    (PSigma.fst (PSigma.snd _v8_algebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) _v16_side))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v16_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))) =>
    _v18_catalyticRestrictionResult) (PSigma.mk (packedSquareSeedSide _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst
    (PSigma.snd (PSigma.snd _v15_catalyticSchedule)))) (PSigma.mk (exactifyCatalyticSquareScheduleData (PSigma.fst _v8_algebra)
    (PSigma.fst (PSigma.snd _v8_algebra)) _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst _v15_catalyticSchedule) (PSigma.fst
    (PSigma.snd _v15_catalyticSchedule)) (PSigma.fst (PSigma.snd (PSigma.snd _v15_catalyticSchedule))) _v4_positivePrecision
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v15_catalyticSchedule)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_algebra))))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_algebra)))))))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_algebra)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.GrowthDerivation.interpolationPackedGrowth _v3_precision
    (PSigma.fst _v7_recipe) (PSigma.fst (PSigma.snd (PSigma.snd _v15_catalyticSchedule))) _v4_positivePrecision (PSigma.snd
    _v7_recipe) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v15_catalyticSchedule)))))))))
    (constructCatalyticSquareScheduleData (PSigma.fst _v8_algebra) (PSigma.fst (PSigma.snd _v8_algebra)) _v3_precision (PSigma.fst
    _v7_recipe) (PSigma.snd _v7_recipe)))

def prepareSquareAlgebraForBlock (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_blockSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v5_carrier : Type) => (PSigma (fun (_v6_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v5_carrier)) => (PSigma (fun (_v7_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring)) => (PSigma (fun (_v8_projection :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring _v7_embedding)) => (PSigma (fun
    (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_coordinates :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v5_carrier
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_ring _v7_embedding _v9_degree)) => (PSigma
    (fun (_v11_nodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))) => (PSigma (fun (_v14_distinctUnits : (∀ (_v12_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))), (∀ (_v13_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order))))), (((_v12_first = _v13_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v5_carrier _v6_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v11_nodes _v13_second)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v11_nodes _v12_first)))))))) => (PSigma (fun
    (_v15_interpolationNodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v5_carrier
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_blockSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v4_blockSize)))))) => (PSigma (fun (_v17_interpolationUnits :
    (∀ (_v16_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_blockSize (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v4_blockSize)))))), (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v5_carrier _v6_ring
    (_v15_interpolationNodes _v16_position)))) => (∀ (_v18_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_blockSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v4_blockSize)))))), (∀ (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_blockSize (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v4_blockSize)))))), (((_v18_first = _v19_second) → False) → (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v5_carrier _v6_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v5_carrier _v6_ring (_v15_interpolationNodes
    _v18_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v5_carrier _v6_ring (_v15_interpolationNodes
    _v19_second))))))))))))))))))))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.twoNodeGrids _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.orderWidth
    _v3_order)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_blockSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v4_blockSize))))

def preparePackedSquareAlgebraAtOrder (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_order : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PackedSquareAlgebraAtOrder _v1_F _v2_field _v3_order _v4_steps) :=
  (prepareSquareAlgebraForBlock _v1_F _v2_field _v3_order
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder _v3_order
    _v4_steps))

def preparePackedSquareAlgebra (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PackedSquareAlgebra _v1_F _v2_field _v3_precision _v4_steps) :=
  (preparePackedSquareAlgebraAtOrder _v1_F _v2_field (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.certificateOrder _v3_precision) _v4_steps)

def constructSquareRestrictionInputs (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v7_recipe : (PSigma (fun (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (SquareRestrictionInputs _v1_F _v2_field _v3_precision) :=
  ((fun (_v8_coefficientAlgebra : (PackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) => ((fun
    (_v11_packedGeometry : (PSigma (fun (_v9_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v10_restriction : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    (PSigma.fst _v8_coefficientAlgebra) (PSigma.fst (PSigma.snd _v8_coefficientAlgebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies (PSigma.fst
    _v8_coefficientAlgebra) (PSigma.fst (PSigma.snd _v8_coefficientAlgebra))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.theCanonicalPackedBalancedConvolutionSeed
    (PSigma.fst _v8_coefficientAlgebra) (PSigma.fst (PSigma.snd _v8_coefficientAlgebra))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies
    _v3_precision (PSigma.fst _v7_recipe)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare (PSigma.fst
    _v8_coefficientAlgebra) (PSigma.fst (PSigma.snd _v8_coefficientAlgebra)) _v9_side))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter
    _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))) =>
    ((fun (_v12_restrictionResult : (SquareRestrictionInputs _v1_F _v2_field _v3_precision)) => _v12_restrictionResult) (PSigma.mk
    (PSigma.fst _v8_coefficientAlgebra) (PSigma.mk (PSigma.fst (PSigma.snd _v8_coefficientAlgebra)) (PSigma.mk (PSigma.fst
    (PSigma.snd (PSigma.snd _v8_coefficientAlgebra))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_coefficientAlgebra)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_coefficientAlgebra)))))
    (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_coefficientAlgebra)))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe)) (PSigma.mk (PSigma.fst _v11_packedGeometry) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_coefficientAlgebra))))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_coefficientAlgebra)))))))) (PSigma.mk (PSigma.fst (PSigma.snd
    _v11_packedGeometry)) (PSigma.snd (PSigma.snd _v11_packedGeometry))))))))))))))) (constructPackedCatalyticRestriction _v1_F
    _v2_field _v3_precision _v4_positivePrecision _v7_recipe _v8_coefficientAlgebra))) (preparePackedSquareAlgebra _v1_F _v2_field
    _v3_precision (PSigma.fst _v7_recipe)))

def constructPackedSquareSeed (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v7_recipe : (PSigma (fun (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (PackedSquareSeed _v1_F _v2_field _v3_precision) :=
  (assemblePackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))

def squareRankCertificateForCompiler (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision) :=
  ((fun (_v5_packedSeed : (PackedSquareSeed _v1_F _v2_field _v3_precision)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.certificate_from_finite_algebra_seed _v1_F (PSigma.fst
    _v5_packedSeed) _v2_field (PSigma.fst (PSigma.snd _v5_packedSeed)) (PSigma.fst (PSigma.snd (PSigma.snd _v5_packedSeed)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))) _v3_precision
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))))) (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))

def squareCompilerSelectedGeometry (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (PSigma (fun (_v5_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_side))))) :=
  ((fun (_v7_certificate : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F
    _v2_field _v3_precision)) => ((fun (_v10_value : (PSigma (fun (_v8_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v9_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_side))))))
    => _v10_value) (PSigma.mk (PSigma.fst (squareBlockSideAtPrecision _v3_precision _v4_positivePrecision (PSigma.fst
    _v7_certificate) (PSigma.fst (PSigma.snd (PSigma.snd _v7_certificate))))) (PSigma.mk (PSigma.fst (PSigma.snd _v7_certificate))
    (PSigma.snd (squareBlockSideAtPrecision _v3_precision _v4_positivePrecision (PSigma.fst _v7_certificate) (PSigma.fst
    (PSigma.snd (PSigma.snd _v7_certificate))))))))) (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision
    _v4_positivePrecision))

opaque compileSquareSealedPlanWithGeometry (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (PSigma (fun (_v5_plan : (SquareCompilerPlan _v1_F
    _v2_field _v3_precision _v4_positivePrecision)) => (((fun (_v8_value : (PSigma (fun (_v6_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_side)))))) => _v8_value) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.fst _v5_plan))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.fst _v5_plan))) (PSigma.fst (PSigma.snd _v5_plan))))) =
    (squareCompilerSelectedGeometry _v1_F _v2_field _v3_precision _v4_positivePrecision)))) :=
  (PSigma.mk ((fun (_v9_chosenCertificate :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision)) =>
    ((fun (_v15_typedResult : (PSigma (fun (_v10_selectedCertificate :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision)) =>
    (PSigma (fun (_v11_sideLargeEnough : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    _v10_selectedCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)))) => (∀ (_v12_sizeSelected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v13_sizePositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v12_sizeSelected)), (PSigma (fun (_v14_compiledAlg : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F
    _v12_sizeSelected _v12_sizeSelected _v12_sizeSelected)) => (And (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v12_sizeSelected _v12_sizeSelected
    _v12_sizeSelected _v14_compiledAlg) ((paddedSquareApplicationProgram _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v10_selectedCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v10_selectedCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v10_selectedCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v10_selectedCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v12_sizeSelected _v11_sideLargeEnough _v13_sizePositive)) _v12_sizeSelected (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v10_selectedCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v12_sizeSelected _v11_sideLargeEnough
    _v13_sizePositive)))) = _v14_compiledAlg))))))))))) => _v15_typedResult) (PSigma.mk _v9_chosenCertificate (PSigma.mk
    (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v9_chosenCertificate)))) (fun (_v16_sizeSelected : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v17_sizePositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v16_sizeSelected)) => ((fun (_v19_typedResult : (PSigma (fun (_v18_compiledAlg :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v16_sizeSelected _v16_sizeSelected _v16_sizeSelected))
    => (And (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v16_sizeSelected _v16_sizeSelected
    _v16_sizeSelected _v18_compiledAlg) ((paddedSquareApplicationProgram _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v9_chosenCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_chosenCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive)) _v16_sizeSelected (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive)))) = _v18_compiledAlg))))) => _v19_typedResult) (PSigma.mk (paddedSquareApplicationProgram _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v9_chosenCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_chosenCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive)) _v16_sizeSelected (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive)))) (And.intro (rdpc.MatrixMultiplicationExponent.ProgramConstruction.padAlgorithm_correct _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v16_sizeSelected _v16_sizeSelected
    _v16_sizeSelected (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive))) (And.left (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive))) (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd
    (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field _v3_precision _v4_positivePrecision _v9_chosenCertificate))))
    _v17_sizePositive))) (And.left (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.blockPowerAlgorithm _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v9_chosenCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_chosenCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.blockPowerAlgorithm_correct _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst _v9_chosenCertificate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (PSigma.snd _v9_chosenCertificate)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_chosenCertificate)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enclosingPowerWindowData
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst _v9_chosenCertificate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) _v16_sizeSelected (PSigma.snd (PSigma.snd (PSigma.snd (assembleSquareApplicationKernel _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v9_chosenCertificate)))) _v17_sizePositive)))) rfl)))))))))
    (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision)) rfl)

def compileSquareSealedPlan (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (SquareCompilerPlan _v1_F _v2_field _v3_precision
    _v4_positivePrecision) :=
  (PSigma.fst (compileSquareSealedPlanWithGeometry _v1_F _v2_field _v3_precision _v4_positivePrecision))

def compilerOneStrideActualPackedSeedForRecipe (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v7_recipe : (PSigma (fun (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (PackedSquareSeed _v1_F _v2_field _v3_precision) :=
  (assemblePackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))

theorem assembledCompilerSeedKeepsTheActualInputDegreeAndSide (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v5_restrictionInputs : (SquareRestrictionInputs _v1_F _v2_field _v3_precision)) : (And ((PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (assemblePackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v5_restrictionInputs)))))) = (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs))))))
    ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (assemblePackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v5_restrictionInputs)))))))) = (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_restrictionInputs)))))))))) :=
  (And.intro rfl rfl)

theorem compilerRecipeHasItsActualGridDegreeAndCopyCount (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v7_recipe : (PSigma (fun (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (And ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F
    _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))) = (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.twoNodeGrids _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)))))))))))) ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))) =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe)))) :=
  (And.intro rfl rfl)

theorem compilerOneStrideDegreeBoundForItsActualRecipe (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v7_recipe : (PSigma (fun (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))))))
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
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.twoNodeGrids _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe))))))))))) (fun (_v8_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.theActualTwoGridDegreeFitsTheSixteenBitPerBlockEnvelope
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockPaysForFirstGrid _v3_precision
    (PSigma.fst _v7_recipe)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.actualValidCompilerRecipeHasAtLeastOneStep
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst (PSigma.snd _v7_recipe)) (PSigma.snd (PSigma.snd _v7_recipe))))) (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockPaysForFirstGrid _v3_precision
    (PSigma.fst _v7_recipe)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.actualValidCompilerRecipeHasAtLeastOneStep
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst (PSigma.snd _v7_recipe)) (PSigma.snd (PSigma.snd _v7_recipe))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v7_recipe)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe)))))) (fun (_v9_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewrittenNaturally (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))))))))
    rfl (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.twoNodeGrids _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))))))
    (fun (_v10_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))))))
    _v10_rewrittenNaturally)) (And.left (assembledCompilerSeedKeepsTheActualInputDegreeAndSide _v1_F _v2_field _v3_precision
    _v4_positivePrecision (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra.twoNodeGrids _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe))))))))))) (And.left (compilerRecipeHasItsActualGridDegreeAndCopyCount _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe)))))

def compilerOneStrideSeedFromTheActualPackedSeedAndItsReserve (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v5_packedSeed : (PackedSquareSeed _v1_F _v2_field _v3_precision)) (_v6_theActualScheduleBlock :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_theActualScheduleBlockIsAtLeastSixtyFour :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v6_theActualScheduleBlock)) (_v8_theActualPackedCoefficientDegreeBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))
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
    _v6_theActualScheduleBlock)))) (_v9_theActualQuadraticPackedSideBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.CertifiedCompilerSquareSeedData _v1_F _v2_field _v3_precision)
    :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.buildTheExactOneStrideCompilerSeedWithoutRebuildingItsPackedRecipe
    _v1_F (PSigma.fst _v5_packedSeed) _v2_field (PSigma.fst (PSigma.snd _v5_packedSeed)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v5_packedSeed))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_packedSeed))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))) _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))))) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_theActualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.recurrencePowMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v6_theActualScheduleBlock (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v7_theActualScheduleBlockIsAtLeastSixtyFour)))) _v9_theActualQuadraticPackedSideBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theActualCoefficientDegreeEnvelopeFitsTheSevenUnitPackedSideReserve
    _v6_theActualScheduleBlock (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))
    _v7_theActualScheduleBlockIsAtLeastSixtyFour _v8_theActualPackedCoefficientDegreeBound (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v10_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v10_rewrittenNaturally) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))))))) _v9_theActualQuadraticPackedSideBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_theActualScheduleBlock _v6_theActualScheduleBlock) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_theActualScheduleBlock) (fun (_v11_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v6_theActualScheduleBlock) _v6_theActualScheduleBlock) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v11_rewrittenNaturally _v6_theActualScheduleBlock))) rfl _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v6_theActualScheduleBlock)))))

theorem compilerOneStrideSideBoundForItsActualRecipe (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v7_recipe : (PSigma (fun (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe))))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe))))))))) (fun (_v8_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v8_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theActualPackedCubicGrowthPaysTheQuadraticBinarySideEnvelope
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe)) (fun (_v9_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_rewrittenNaturally))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopiesCoverBlockSquare
    _v3_precision (PSigma.fst _v7_recipe)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))) (fun
    (_v10_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_rewrittenNaturally (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe)))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies _v3_precision
    (PSigma.fst _v7_recipe)) (And.right (compilerRecipeHasItsActualGridDegreeAndCopyCount _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameterAtLeastFour _v3_precision)) (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F
    _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))))) (fun
    (_v11_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_rewrittenNaturally (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe)))))))))) rfl (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe))))))))) (And.right (assembledCompilerSeedKeepsTheActualInputDegreeAndSide _v1_F _v2_field _v3_precision
    _v4_positivePrecision (constructSquareRestrictionInputs _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)))))

def compilerOneStrideSeedForItsActualExistingRecipe (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v7_recipe : (PSigma (fun (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.CertifiedCompilerSquareSeedData _v1_F _v2_field
    _v3_precision) :=
  (compilerOneStrideSeedFromTheActualPackedSeedAndItsReserve _v1_F _v2_field _v3_precision _v4_positivePrecision
    (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockPaysForFirstGrid _v3_precision
    (PSigma.fst _v7_recipe)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.actualValidCompilerRecipeHasAtLeastOneStep
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst (PSigma.snd _v7_recipe)) (PSigma.snd (PSigma.snd _v7_recipe)))))
    (compilerOneStrideDegreeBoundForItsActualRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe)
    (compilerOneStrideSideBoundForItsActualRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision _v7_recipe))

def compilerOneStrideSeedAtPrecision (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.CertifiedCompilerSquareSeedData _v1_F _v2_field _v3_precision)
    :=
  (compilerOneStrideSeedForItsActualExistingRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision _v4_positivePrecision))

theorem newCompilerCertificateUsesTheActualOneStrideGeometry (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v5_packedSeed : (PackedSquareSeed _v1_F _v2_field _v3_precision)) (_v6_theActualScheduleBlock :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_theActualScheduleBlockIsAtLeastSixtyFour :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v6_theActualScheduleBlock)) (_v8_theActualPackedCoefficientDegreeBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))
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
    _v6_theActualScheduleBlock)))) (_v9_theActualQuadraticPackedSideBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_theActualScheduleBlock
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))))))) : (And ((PSigma.fst (compilerOneStrideSeedFromTheActualPackedSeedAndItsReserve
    _v1_F _v2_field _v3_precision _v4_positivePrecision _v5_packedSeed _v6_theActualScheduleBlock
    _v7_theActualScheduleBlockIsAtLeastSixtyFour _v8_theActualPackedCoefficientDegreeBound _v9_theActualQuadraticPackedSideBound))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_packedSeed))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision))) ((PSigma.fst (PSigma.snd
    (compilerOneStrideSeedFromTheActualPackedSeedAndItsReserve _v1_F _v2_field _v3_precision _v4_positivePrecision _v5_packedSeed
    _v6_theActualScheduleBlock _v7_theActualScheduleBlockIsAtLeastSixtyFour _v8_theActualPackedCoefficientDegreeBound
    _v9_theActualQuadraticPackedSideBound))) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))))))) :=
  (And.intro rfl rfl)

theorem oldCompilerCertificateUsesTheActualPackedPowerGeometry (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    (_v5_packedSeed : (PackedSquareSeed _v1_F _v2_field _v3_precision)) : (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.certificate_from_finite_algebra_seed _v1_F (PSigma.fst
    _v5_packedSeed) _v2_field (PSigma.fst (PSigma.snd _v5_packedSeed)) (PSigma.fst (PSigma.snd (PSigma.snd _v5_packedSeed)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))) _v3_precision
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))) _v3_precision (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.certificate_from_finite_algebra_seed
    _v1_F (PSigma.fst _v5_packedSeed) _v2_field (PSigma.fst (PSigma.snd _v5_packedSeed)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v5_packedSeed))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v5_packedSeed))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))))))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v5_packedSeed)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v5_packedSeed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))) _v3_precision (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v5_packedSeed)))))))))))))))
    :=
  (And.intro rfl rfl)

theorem compilerOneStrideStrictlyImprovesTheExistingCompilerGeometry (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field
    _v3_precision _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision
    _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst (PSigma.snd (squareRankCertificateForCompiler _v1_F
    _v2_field _v3_precision _v4_positivePrecision))))) :=
  (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (fun (_v5_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst
    (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision)) _v5_rewrittenNaturally)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (fun (_v6_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    _v6_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)))) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theOneStrideIsStrictlySmallerThanTheExistingCompilerGeometry
    _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed
    _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) _v4_positivePrecision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theActualPackedSeedRankIsPositiveByItsDescendedMultiply _v1_F
    (PSigma.fst (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) _v2_field (PSigma.fst (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))) (PSigma.fst (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))) (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))))) (PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision)) (fun (_v7_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v7_rewrittenNaturally (PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (And.left
    (newCompilerCertificateUsesTheActualOneStrideGeometry _v1_F _v2_field _v3_precision _v4_positivePrecision
    (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockPaysForFirstGrid _v3_precision
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.actualValidCompilerRecipeHasAtLeastOneStep
    _v3_precision (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))) (compilerOneStrideDegreeBoundForItsActualRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)) (compilerOneStrideSideBoundForItsActualRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (squareRankCertificateForCompiler
    _v1_F _v2_field _v3_precision _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (fun (_v8_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (fun (_v9_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_rewrittenNaturally
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))) (And.left (oldCompilerCertificateUsesTheActualPackedPowerGeometry _v1_F _v2_field
    _v3_precision _v4_positivePrecision (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))))) (fun (_v10_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision _v1_F _v2_field
    _v3_precision _v4_positivePrecision))) _v10_rewrittenNaturally)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (fun (_v11_rewrittenNaturally : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_rewrittenNaturally (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))))))) (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theOneStrideIsStrictlySmallerThanTheExistingCompilerGeometry
    _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed
    _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) _v4_positivePrecision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.theActualPackedSeedRankIsPositiveByItsDescendedMultiply _v1_F
    (PSigma.fst (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) _v2_field (PSigma.fst (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))) (PSigma.fst (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field
    _v3_precision _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))) (And.left (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))))))) (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd
    (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision))) (fun (_v12_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v12_rewrittenNaturally (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision
    _v4_positivePrecision))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (And.right (newCompilerCertificateUsesTheActualOneStrideGeometry _v1_F _v2_field _v3_precision
    _v4_positivePrecision (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockPaysForFirstGrid _v3_precision
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.actualValidCompilerRecipeHasAtLeastOneStep
    _v3_precision (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData
    _v3_precision _v4_positivePrecision)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))) (compilerOneStrideDegreeBoundForItsActualRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)) (compilerOneStrideSideBoundForItsActualRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))) (PSigma.fst (PSigma.snd (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd
    (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision _v4_positivePrecision))) (fun (_v13_rewrittenNaturally :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v13_rewrittenNaturally (PSigma.fst (PSigma.snd (squareRankCertificateForCompiler _v1_F _v2_field _v3_precision
    _v4_positivePrecision))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.leastSeedRankPower (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F
    _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))) _v3_precision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))))))))))))))) (And.right (oldCompilerCertificateUsesTheActualPackedPowerGeometry _v1_F _v2_field
    _v3_precision _v4_positivePrecision (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))

def squareCompiledRankCertificate (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData.SquareRankCertificateAt _v1_F _v2_field _v3_precision) :=
  (PSigma.fst (compileSquareSealedPlan _v1_F _v2_field _v3_precision _v4_positivePrecision))

theorem compilerOneStrideImprovesSealedGeometry (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field
    _v3_precision _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (squareCompiledRankCertificate _v1_F _v2_field _v3_precision _v4_positivePrecision))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v3_precision))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision
    _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst (PSigma.snd (squareCompiledRankCertificate _v1_F _v2_field
    _v3_precision _v4_positivePrecision))))) :=
  (@Eq.ndrec (PSigma (fun (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_side))))) (squareCompilerSelectedGeometry _v1_F _v2_field
    _v3_precision _v4_positivePrecision) (fun (_v9_changed : (PSigma (fun (_v7_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_side)))))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field
    _v3_precision _v4_positivePrecision)) (PSigma.fst _v9_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst
    (PSigma.snd _v9_changed))))) (compilerOneStrideStrictlyImprovesTheExistingCompilerGeometry _v1_F _v2_field _v3_precision
    _v4_positivePrecision) ((fun (_v12_geometry : (PSigma (fun (_v10_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v11_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_side))))))
    => _v12_geometry) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (squareCompiledRankCertificate
    _v1_F _v2_field _v3_precision _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.mk (PSigma.fst (PSigma.snd
    (squareCompiledRankCertificate _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst (PSigma.snd
    (compileSquareSealedPlan _v1_F _v2_field _v3_precision _v4_positivePrecision)))))) (@Eq.ndrec (PSigma (fun (_v13_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_side))))) ((fun (_v17_geometry : (PSigma (fun (_v15_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v16_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_side)))))) => _v17_geometry) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (squareCompiledRankCertificate _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.mk (PSigma.fst (PSigma.snd
    (squareCompiledRankCertificate _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst (PSigma.snd
    (compileSquareSealedPlan _v1_F _v2_field _v3_precision _v4_positivePrecision)))))) (fun (_v20_changed : (PSigma (fun
    (_v18_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v19_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_side)))))) => (@Eq (PSigma (fun (_v13_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_side))))) _v20_changed ((fun (_v23_geometry : (PSigma (fun
    (_v21_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v22_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v21_side)))))) => _v23_geometry) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (squareCompiledRankCertificate _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.mk (PSigma.fst (PSigma.snd
    (squareCompiledRankCertificate _v1_F _v2_field _v3_precision _v4_positivePrecision))) (PSigma.fst (PSigma.snd
    (compileSquareSealedPlan _v1_F _v2_field _v3_precision _v4_positivePrecision)))))))) rfl (squareCompilerSelectedGeometry _v1_F
    _v2_field _v3_precision _v4_positivePrecision) (PSigma.snd (compileSquareSealedPlanWithGeometry _v1_F _v2_field _v3_precision
    _v4_positivePrecision))))

def compilerPowerFamilyForRecipe (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) (_v7_recipe : (PSigma (fun (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowsValid _v3_precision _v5_steps
    _v6_rows)))))) : (PSigma (fun (_v8_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_block :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_terminal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v11_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_reserve :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v23_rows : (∀ (_v15_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_rounds)),
    (∀ (_v17_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_rounds _v12_power)), (PSigma (fun
    (_v18_coefficients : Type) => (PSigma (fun (_v19_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v18_coefficients)) => (PSigma (fun (_v20_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F
    _v18_coefficients (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v19_ring)) => (PSigma (fun
    (_v21_projection : (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F
    _v18_coefficients (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v19_ring _v20_embedding)) =>
    (PSigma (fun (_v22_frame : (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F
    _v18_coefficients (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v19_ring _v20_embedding
    _v14_degree)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v18_coefficients _v19_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_terminal
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v11_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_reserve _v15_rounds))))))))))))))))))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_precision)
    _v8_order) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v8_order)
    _v9_block) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_power) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_block (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_order) _v13_reserve) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_block) _v12_power)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_degree (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v9_block))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_order
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_reserve _v12_power)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_terminal
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v10_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_power
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v11_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_reserve _v12_power)))) = (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field
    _v3_precision _v4_positivePrecision _v7_recipe)))))))))) (_v14_degree = (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (compilerOneStrideActualPackedSeedForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    _v7_recipe)))))))))))))))))))))))))))))))) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (constructCatalyticSquareScheduleData (PSigma.fst
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))) _v3_precision (PSigma.fst _v7_recipe)
    (PSigma.snd _v7_recipe))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision
    (PSigma.fst _v7_recipe)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserve _v3_precision
    (PSigma.fst _v7_recipe)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra
    _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))))) (PSigma.mk (fun (_v24_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v25_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v24_rounds)) =>
    (fun (_v26_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v24_rounds
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPower _v3_precision
    (PSigma.fst _v7_recipe)))) => (PSigma.mk (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.mk (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision
    (PSigma.fst _v7_recipe))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F
    _v2_field _v3_precision (PSigma.fst _v7_recipe)))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.theActualPackedRestrictionSuppliesMatrixRankRows
    (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    _v7_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v24_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationReserve _v3_precision
    (PSigma.fst _v7_recipe)) _v24_rounds)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    (constructCatalyticSquareScheduleData (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.snd _v7_recipe))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v24_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))))))))
    (squareConvolutionRecoveryWeights (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth
    _v3_precision)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision
    (PSigma.fst _v7_recipe))))))))))) (squareConvolutionRecoveryCorrect (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field
    _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision
    (PSigma.fst _v7_recipe)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedWidth _v3_precision)) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))))))))))
    (exactifyCatalyticSquareScheduleDataAtPower (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.fst (constructCatalyticSquareScheduleData (PSigma.fst
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))) _v3_precision (PSigma.fst _v7_recipe)
    (PSigma.snd _v7_recipe))) (PSigma.fst (PSigma.snd (constructCatalyticSquareScheduleData (PSigma.fst
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))) _v3_precision (PSigma.fst _v7_recipe)
    (PSigma.snd _v7_recipe)))) (PSigma.fst (PSigma.snd (PSigma.snd (constructCatalyticSquareScheduleData (PSigma.fst
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))) _v3_precision (PSigma.fst _v7_recipe)
    (PSigma.snd _v7_recipe))))) _v4_positivePrecision (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (constructCatalyticSquareScheduleData (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.snd _v7_recipe)))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))))))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))))))))))
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))))))))))) _v24_rounds _v25_positive
    _v26_within)))))))))) (And.intro (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedOrderCoversRate
    _v3_precision) (And.intro (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockBounds _v3_precision
    (PSigma.fst _v7_recipe)))) (And.intro (And.left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBounds _v3_precision
    (PSigma.fst _v7_recipe))) (And.intro (And.right (And.right (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBounds _v3_precision
    (PSigma.fst _v7_recipe))))) (And.intro (And.left (And.right (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.interpolationPowerBounds _v3_precision
    (PSigma.fst _v7_recipe))))) (And.intro (compilerOneStrideDegreeBoundForItsActualRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision _v7_recipe) (And.intro (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.GrowthDerivation.interpolationPackedGrowth _v3_precision
    (PSigma.fst _v7_recipe) (PSigma.fst (PSigma.snd (PSigma.snd (constructCatalyticSquareScheduleData (PSigma.fst
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))) (PSigma.fst (PSigma.snd
    (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe)))) _v3_precision (PSigma.fst _v7_recipe)
    (PSigma.snd _v7_recipe))))) _v4_positivePrecision (PSigma.snd _v7_recipe) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (constructCatalyticSquareScheduleData (PSigma.fst (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst
    _v7_recipe))) (PSigma.fst (PSigma.snd (preparePackedSquareAlgebra _v1_F _v2_field _v3_precision (PSigma.fst _v7_recipe))))
    _v3_precision (PSigma.fst _v7_recipe) (PSigma.snd _v7_recipe)))))))) (And.intro rfl (And.intro rfl rfl)))))))))))))))))

def directCompilerSeed (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision))
    : (PSigma (fun (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_rawRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v5_side _v5_side _v5_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rawRank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree
    _v7_degree))))))))) :=
  ((fun (_v8_packed : (PackedSquareSeed _v1_F _v2_field _v3_precision)) => (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed))))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed)))))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v8_packed))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds.descendPackedSquareDecomposition
    _v1_F (PSigma.fst _v8_packed) _v2_field (PSigma.fst (PSigma.snd _v8_packed)) (PSigma.fst (PSigma.snd (PSigma.snd _v8_packed)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_packed))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_packed))))))))))))))) (constructPackedSquareSeed
    _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))

def compilerPowerFamily (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_precision
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (PSigma (fun (_v5_order :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_block :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v7_terminal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_power :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_reserve :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v11_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v20_rows : (∀ (_v12_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v13_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_rounds)),
    (∀ (_v14_within : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_rounds _v9_power)), (PSigma (fun (_v15_coefficients
    : Type) => (PSigma (fun (_v16_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v15_coefficients)) => (PSigma
    (fun (_v17_embedding : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v15_coefficients
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v16_ring)) => (PSigma (fun (_v18_projection :
    (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.NormalizedRetraction _v1_F _v15_coefficients
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v16_ring _v17_embedding)) => (PSigma (fun
    (_v19_frame : (rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent.CoordinateFrame _v1_F _v15_coefficients
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v16_ring _v17_embedding _v11_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v15_coefficients _v16_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_terminal
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_rounds
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v12_rounds (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_reserve _v12_rounds))))))))))))))))))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_precision)
    _v5_order) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v5_order)
    _v6_block) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_power) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_block (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v5_order) _v10_reserve) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_block) _v9_power)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_degree (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v6_block))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_order
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_reserve _v9_power)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_terminal
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_terminal (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_power
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (PSigma.fst (directCompilerSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_power (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_reserve _v9_power)))) = (PSigma.fst (PSigma.snd (directCompilerSeed
    _v1_F _v2_field _v3_precision _v4_positivePrecision)))) (_v11_degree = (PSigma.fst (PSigma.snd (PSigma.snd (directCompilerSeed
    _v1_F _v2_field _v3_precision _v4_positivePrecision)))))))))))))))))))))))))))))) :=
  (compilerPowerFamilyForRecipe _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision _v4_positivePrecision))

theorem directCompilerBounds (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : (Exists (fun (_v5_block :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision)) _v5_block) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (directCompilerSeed _v1_F _v2_field _v3_precision _v4_positivePrecision)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v5_block))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst (directCompilerSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (directCompilerSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (directCompilerSeed _v1_F _v2_field _v3_precision _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (And
    ((PSigma.fst (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (directCompilerSeed _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision))) ((PSigma.fst (PSigma.snd
    (compilerOneStrideSeedAtPrecision _v1_F _v2_field _v3_precision _v4_positivePrecision))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (directCompilerSeed _v1_F _v2_field _v3_precision _v4_positivePrecision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd (directCompilerSeed _v1_F _v2_field _v3_precision _v4_positivePrecision)))) (PSigma.fst
    (PSigma.snd (PSigma.snd (directCompilerSeed _v1_F _v2_field _v3_precision _v4_positivePrecision)))))))))))))) :=
  (Exists.intro (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSize _v3_precision (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_precision) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedParameter _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.doublingSeedOrderCoversRate _v3_precision)) (And.left (And.right
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockBounds _v3_precision
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))) (And.intro (compilerOneStrideDegreeBoundForItsActualRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)) (And.intro (compilerOneStrideSideBoundForItsActualRecipe _v1_F _v2_field _v3_precision
    _v4_positivePrecision (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)) (And.intro (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (constructPackedSquareSeed _v1_F _v2_field _v3_precision _v4_positivePrecision
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.doublingRecipeData _v3_precision
    _v4_positivePrecision)))))))))))) (And.intro rfl rfl))))))

end rdpc.MatrixMultiplicationExponent.Application

end
