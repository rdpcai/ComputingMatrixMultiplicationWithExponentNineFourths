import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.OperationCounts

abbrev OperationCountsWithin (_v1_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v2_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v3_multiplications :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_additions
    _v1_total) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_multiplications _v1_total))))))

def addOperationCounts (_v1_firstTotal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondTotal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_first : (OperationCountsWithin _v1_firstTotal)) (_v4_second :
    (OperationCountsWithin _v2_secondTotal)) : (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstTotal _v2_secondTotal)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v3_first) (PSigma.fst _v4_second)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd _v3_first)) (PSigma.fst (PSigma.snd _v4_second)))
    (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (PSigma.fst _v3_first) _v1_firstTotal (PSigma.fst
    _v4_second) _v2_secondTotal (And.left (PSigma.snd (PSigma.snd _v3_first))) (And.left (PSigma.snd (PSigma.snd _v4_second))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (PSigma.fst (PSigma.snd _v3_first)) _v1_firstTotal (PSigma.fst
    (PSigma.snd _v4_second)) _v2_secondTotal (And.right (PSigma.snd (PSigma.snd _v3_first))) (And.right (PSigma.snd (PSigma.snd
    _v4_second)))))))

def gateOperationCounts (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constantCount _v2_inputCount _v3_registerCount)) :
    (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constantCount _v2_inputCount
    _v3_registerCount _v4_gate)) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v1_constantCount _v2_inputCount _v3_registerCount (fun
    (_v5_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constantCount _v2_inputCount _v3_registerCount)) =>
    (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost _v1_constantCount _v2_inputCount
    _v3_registerCount _v5_gate))) (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constantCount)) =>
    (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_inputCount)) => (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v8_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_registerCount)) => (fun (_v9_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v11_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun
    (_v12_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v4_gate)

def programOperationCounts (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_program : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constantCount _v2_inputCount
    _v3_registerCount)) : (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost
    _v1_constantCount _v2_inputCount _v3_registerCount _v4_program)) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v1_constantCount _v2_inputCount (fun (_v5_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constantCount _v2_inputCount _v5_count)) =>
    (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constantCount _v2_inputCount
    _v5_count _v6_program))) (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v7_previousCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previous :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constantCount _v2_inputCount _v7_previousCount)) =>
    (fun (_v9_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constantCount _v2_inputCount
    _v7_previousCount)) => (fun (_v10_induction : (OperationCountsWithin
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constantCount _v2_inputCount _v7_previousCount
    _v8_previous))) => (addOperationCounts (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programCost _v1_constantCount
    _v2_inputCount _v7_previousCount _v8_previous) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateCost
    _v1_constantCount _v2_inputCount _v7_previousCount _v9_gate) _v10_induction (gateOperationCounts _v1_constantCount
    _v2_inputCount _v7_previousCount _v9_gate)))))) _v3_registerCount _v4_program)

def algorithmOperationCounts (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_algorithm : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v2_rows _v3_inner _v4_columns)) :
    (OperationCountsWithin (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmCost _v1_F _v2_rows _v3_inner _v4_columns
    _v5_algorithm)) :=
  (programOperationCounts (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v2_rows _v3_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v2_rows _v3_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v2_rows _v3_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v2_rows _v3_inner _v4_columns _v5_algorithm)))

end rdpc.MatrixMultiplicationExponent.Application.OperationCounts

end
