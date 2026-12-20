import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis.Part3

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

theorem midpointReadsPackedSourceAtItsActualCoordinates (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_actualFirstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v6_secondCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_middleSecondPredecessor))) (_v7_thirdCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor)))) (_v8_secondLane : Bool)
    (_v9_thirdLane : Bool) : ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource
    _v1_F _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) _v5_actualFirstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    _v6_secondCoordinate (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v7_thirdCoordinate (XMLPrimitives.ifThenElse
    _v9_thirdLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) _v6_secondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v7_thirdCoordinate)) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v9_thirdLane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    _v6_secondCoordinate (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v7_thirdCoordinate (XMLPrimitives.ifThenElse
    _v9_thirdLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v10_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor _v4_middleSecondPredecessor) _v5_actualFirstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_middleSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v6_secondCoordinate (XMLPrimitives.ifThenElse
    _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    _v7_thirdCoordinate (XMLPrimitives.ifThenElse _v9_thirdLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v10_changedOrdinal)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_actualFirstIndex (fun (_v11_changedOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor) _v5_actualFirstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    _v6_secondCoordinate (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v7_thirdCoordinate (XMLPrimitives.ifThenElse
    _v9_thirdLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor _v4_middleSecondPredecessor) _v11_changedOrdinal ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    _v6_secondCoordinate (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_middleSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v7_thirdCoordinate (XMLPrimitives.ifThenElse
    _v9_thirdLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)) (fun (_v12_changedOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v12_changedOrdinal ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)))) rfl _v5_actualFirstIndex ((And.left
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v5_actualFirstIndex))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) _v6_secondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v7_thirdCoordinate)) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (XMLPrimitives.ifThenElse _v9_thirdLane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_F
    _v2_ring (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_middleSecondPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) (fun (_v13_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) => (fun (_v14_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor))) => (fun (_v15_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v13_firstLeg)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_middleSecondPredecessor) _v14_secondLeg)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_middleSecondPredecessor)) _v15_thirdLeg)))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v16_firstLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v17_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v18_thirdLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (midpointOrdinalDelta _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_secondLeg) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_thirdLeg)))))))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_actualFirstIndex)) _v6_secondCoordinate _v7_thirdCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_actualFirstIndex)) (XMLPrimitives.ifThenElse _v8_secondLane (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (XMLPrimitives.ifThenElse _v9_thirdLane
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

theorem midpointPhysicalStageReadsItsFourSparseTerms (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_secondIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) (_v10_thirdIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointPhysicalStageEvaluation _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit) _v8_firstIndex _v9_secondIndex
    _v10_thirdIndex) = (midpointFourSparseTermsAtPhysicalCoordinates _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v8_firstIndex _v9_secondIndex _v10_thirdIndex)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (fun
    (_v11_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    _v11_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (fun
    (_v12_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v12_changedOrdinal
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v13_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) _v13_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun
    (_v14_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v14_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v15_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v15_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v16_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) _v16_changedOrdinal))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))) (midpointReadsPackedSourceAtItsActualCoordinates _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) _v17_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v18_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v10_thirdIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) _v18_changedOrdinal))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))) (midpointReadsPackedSourceAtItsActualCoordinates _v1_F
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))))
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (PSigma.snd (PSigma.fst
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (fun
    (_v19_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))) _v19_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v20_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex)))) _v20_changedOrdinal))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun
    (_v21_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v21_changedOrdinal)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v22_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v22_changedOrdinal (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v23_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.fst
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) _v23_changedOrdinal))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))) (midpointReadsPackedSourceAtItsActualCoordinates
    _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)
    _v8_firstIndex (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (PSigma.snd (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))) (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v24_changedOrdinal : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.fst (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) _v24_changedOrdinal))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex)))) (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoLaneConvolutionSource _v1_F _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd
    (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v10_thirdIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v25_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (PSigma.snd
    (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) _v8_firstIndex ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd
    (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue
    _v7_stageUnit _v9_secondIndex))))) (XMLPrimitives.ifThenElse (PSigma.snd (PSigma.fst (PSigma.snd (midpointInputBasisProfile
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (XMLPrimitives.ifThenElse
    (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v10_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (PSigma.snd (PSigma.snd (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex)))) _v25_changedOrdinal))) rfl
    (midpointSourceCoefficientBetweenProfiles _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex))) (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))
    (midpointReadsPackedSourceAtItsActualCoordinates _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v8_firstIndex
    (midpointPhysicalOrdinalOrInactiveSlot (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) (PSigma.fst (PSigma.fst (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v9_secondIndex))))) (midpointPhysicalOrdinalOrInactiveSlot
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (PSigma.fst (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex))))) (PSigma.snd (PSigma.fst
    (PSigma.snd (midpointInputBasisProfile _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v9_secondIndex)))) (PSigma.snd (PSigma.fst (PSigma.snd (midpointOutputBasisProfile _v1_F
    _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v10_thirdIndex)))))))))))

theorem midpointPhysicalRestrictionHasTheTwoIntendedCoefficientLayers (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_stageValue : _v1_F) (_v7_stageUnit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring
    _v6_stageValue)) (_v8_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (_v9_secondIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) (_v10_thirdIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointPhysicalStageEvaluation _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit) _v8_firstIndex _v9_secondIndex
    _v10_thirdIndex) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (xmlSumElim% ((fun (_v11_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v12_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v11_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v12_ordinalEqual)))) ((fun (_v13_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((fun (_v14_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v15_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v16_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v14_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_thirdIndex)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v17_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v18_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v19_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v17_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v17_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v19_ordinalDifferent)
    _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((fun
    (_v20_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v21_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v22_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_secondIndex))) _v6_stageValue))) :=
  (@Eq.ndrec _v1_F (midpointFourSparseTermsAtPhysicalCoordinates _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v6_stageValue _v7_stageUnit _v8_firstIndex _v9_secondIndex _v10_thirdIndex) (fun (_v23_changedOrdinal : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointPhysicalStageEvaluation _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit) _v8_firstIndex _v9_secondIndex
    _v10_thirdIndex) _v23_changedOrdinal)) (midpointPhysicalStageReadsItsFourSparseTerms _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v6_stageValue _v7_stageUnit _v8_firstIndex _v9_secondIndex _v10_thirdIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (xmlSumElim% ((fun (_v24_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v25_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v24_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v25_ordinalEqual)))) ((fun (_v26_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((fun (_v27_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v28_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v29_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v27_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v29_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_thirdIndex)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_secondIndex)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v30_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v31_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v32_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v30_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v30_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v32_ordinalDifferent)
    _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((fun
    (_v33_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v34_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v35_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v10_thirdIndex))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v9_secondIndex))) _v6_stageValue))
    (midpointActualFourTermsGiveTheTwoPolynomialLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v6_stageValue _v7_stageUnit _v8_firstIndex _v9_secondIndex _v10_thirdIndex))

def midpointTwoSectorLinearTensor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_F) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))) (fun (_v6_firstLeg : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) => (fun (_v7_secondLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun (_v8_thirdLeg :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (xmlSumElim% ((fun
    (_v9_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v10_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v11_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) _v6_firstLeg)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v9_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v11_ordinalDifferent)
    _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v8_thirdLeg))))) ((fun
    (_v12_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v13_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v14_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v8_thirdLeg))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v7_secondLeg)))))))))

def midpointTwoPolynomialCoefficientLayers (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (fun (_v6_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (XMLPrimitives.ifThenElse (midpointBelowCut (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_degree) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorLinearTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius))))

opaque midpointFirstActualCycleHasTheTwoSectorPolynomialStage (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterSidePredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_F _v2_ring
    (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterSidePredecessor _v5_radius)) (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (PSigma.mk (midpointTwoPolynomialCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    (PSigma.mk (fun (_v6_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius)))) => (fun (_v7_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius)))) => (fun (_v8_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius)))) => rfl))) (fun (_v9_stageValue : _v1_F) => (fun (_v10_stageUnit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_F _v2_ring _v9_stageValue)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_F
    _v2_ring (midpointTwoLaneConvolutionSource _v1_F _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)) (midpointPhysicalStageEvaluation
    _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v9_stageValue _v10_stageUnit)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_F _v2_ring
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (midpointTwoPolynomialCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v9_stageValue) (midpointPhysicalBasisStageRestrictsByItsTwoSparseLegMaps _v1_F _v2_ring _v3_firstPredecessor
    _v4_shorterSidePredecessor _v5_radius _v9_stageValue _v10_stageUnit)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_F
    _v2_ring (midpointPhysicalStageEvaluation _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius
    _v9_stageValue _v10_stageUnit)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_F _v2_ring
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (midpointTwoPolynomialCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v9_stageValue) (fun (_v11_encodeFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) => ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v11_encodeFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v12_unchangedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) =>
    _v12_unchangedCoordinate) (fun (_v13_unchangedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor))))) => _v13_unchangedCoordinate) (fun (_v14_targetFirst :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) => (fun (_v15_targetSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)))) => (fun
    (_v16_targetThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor))))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v14_targetFirst _v15_targetSecond _v16_targetThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorLinearTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v14_targetFirst _v15_targetSecond _v16_targetThird)
    _v9_stageValue)) (fun (_v17_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_F _v2_ring
    (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (midpointTwoPolynomialCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v9_stageValue) _v14_targetFirst _v15_targetSecond _v16_targetThird) _v17_changedOrdinal))
    (midpointLinearPolynomialReadsItsTwoCoefficients _v1_F _v2_ring (fun (_v18_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((midpointTwoPolynomialCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v18_degree _v14_targetFirst _v15_targetSecond _v16_targetThird)) _v9_stageValue)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointPhysicalStageEvaluation _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v9_stageValue _v10_stageUnit) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v15_targetSecond _v16_targetThird) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointPhysicalStageEvaluation _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v9_stageValue
    _v10_stageUnit) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v14_targetFirst (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_targetSecond _v16_targetThird) (fun (_v19_changedOrdinal :
    _v1_F) => (@Eq _v1_F _v19_changedOrdinal (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointPhysicalStageEvaluation _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v9_stageValue
    _v10_stageUnit) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v14_targetFirst (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_targetSecond _v16_targetThird))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v14_targetFirst _v15_targetSecond _v16_targetThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorLinearTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v14_targetFirst _v15_targetSecond _v16_targetThird)
    _v9_stageValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (xmlSumElim% ((fun
    (_v20_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v21_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v20_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v21_ordinalEqual)))) ((fun (_v22_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((fun (_v23_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v24_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v25_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v23_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v25_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v16_targetThird)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    _v15_targetSecond))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v26_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v27_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v28_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v26_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v26_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v28_ordinalDifferent)
    _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v16_targetThird)))))
    ((fun (_v29_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v30_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v31_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v15_targetSecond))) _v9_stageValue)) (fun
    (_v32_changedOrdinal : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F
    (midpointPhysicalStageEvaluation _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius _v9_stageValue
    _v10_stageUnit) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v14_targetFirst (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_targetSecond _v16_targetThird) _v32_changedOrdinal))
    (midpointPhysicalRestrictionHasTheTwoIntendedCoefficientLayers _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor
    _v5_radius _v9_stageValue _v10_stageUnit ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v15_targetSecond _v16_targetThird) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_F (midpointTwoSectorConstantTensor _v1_F _v2_ring
    _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius) _v14_targetFirst _v15_targetSecond _v16_targetThird)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_F (midpointTwoSectorLinearTensor _v1_F _v2_ring _v3_firstPredecessor _v4_shorterSidePredecessor _v5_radius)
    _v14_targetFirst _v15_targetSecond _v16_targetThird) _v9_stageValue)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v33_changedOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (xmlSumElim% ((fun (_v34_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v35_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v34_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) _v35_ordinalEqual)))) ((fun (_v36_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((fun (_v37_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v38_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v39_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor) _v37_ordinalDifferent)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v39_ordinalDifferent)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v16_targetThird)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor)
    _v15_targetSecond))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v40_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v41_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v42_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v40_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v40_ordinalEqual)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v42_ordinalDifferent)
    _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v16_targetThird)))))
    ((fun (_v43_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v44_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v45_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v15_targetSecond))) _v9_stageValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (xmlSumElim% ((fun (_v46_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v47_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_changedOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v46_ordinalEqual))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))) _v47_ordinalEqual))))
    ((fun (_v48_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((fun (_v49_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v50_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v51_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_changedOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v49_ordinalDifferent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v51_ordinalDifferent))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v15_targetSecond)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v52_ordinalEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)))) => (xmlSumElim% ((fun (_v53_ordinalEqual : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun
    (_v54_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)))) => (XMLPrimitives.ifThenElse (midpointBelowCut
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius)) _v52_ordinalEqual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (midpointOrdinalDelta _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v33_changedOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)) _v52_ordinalEqual))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v54_ordinalDifferent) _v5_radius))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor
    _v5_radius) _v5_radius))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)) _v16_targetThird)))))
    ((fun (_v55_ordinalDifferent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor))) => (xmlSumElim% ((fun (_v56_ordinalEqual
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((fun (_v57_ordinalDifferent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shorterSidePredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shorterSidePredecessor)) _v16_targetThird))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterSidePredecessor _v5_radius) _v5_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_shorterSidePredecessor) _v15_targetSecond))) _v9_stageValue)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v14_targetFirst) (@Eq.ndrec (PSigma (fun (_v58_firstValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v60_changedOrdinal : (PSigma (fun (_v59_firstValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    _v14_targetFirst (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (PSigma.fst _v60_changedOrdinal)))) rfl
    (PSigma.mk _v14_targetFirst (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((And.right (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk _v14_targetFirst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.MidpointBasis

end
