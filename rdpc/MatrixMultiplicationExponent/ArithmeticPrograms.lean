import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ArithmeticPrograms

inductive Gate (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    Type where
  | literal : (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constantCount)) → ((Gate _v1_constantCount _v2_inputCount _v3_registerCount))
  | input : (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputCount)) → ((Gate _v1_constantCount _v2_inputCount _v3_registerCount))
  | add : (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → ((Gate _v1_constantCount _v2_inputCount
    _v3_registerCount))
  | sub : (_v8_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → (_v9_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → ((Gate _v1_constantCount _v2_inputCount
    _v3_registerCount))
  | mul : (_v10_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → (_v11_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) → ((Gate _v1_constantCount _v2_inputCount
    _v3_registerCount))

noncomputable def dttRec_Gate := @Gate.rec

def runGate.{u} : type_of% (@Gate.rec.{u})
  | _p0, _p1, _p2, _motive, _case0, _case1, _case2, _case3, _case4, .literal x0 => _case0 x0
  | _p0, _p1, _p2, _motive, _case0, _case1, _case2, _case3, _case4, .input x0 => _case1 x0
  | _p0, _p1, _p2, _motive, _case0, _case1, _case2, _case3, _case4, .add x0 x1 => _case2 x0 x1
  | _p0, _p1, _p2, _motive, _case0, _case1, _case2, _case3, _case4, .sub x0 x1 => _case3 x0 x1
  | _p0, _p1, _p2, _motive, _case0, _case1, _case2, _case3, _case4, .mul x0 x1 => _case4 x0 x1

@[csimp] theorem compileGateRec : @dttRec_Gate = @runGate := by
  funext _p0 _p1 _p2 _motive _case0 _case1 _case2 _case3 _case4 x
  cases x <;> rfl

inductive UnrolledProgram (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) →
    Type where
  | nil : ((UnrolledProgram _v1_constantCount _v2_inputCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
  | step : (_v4_previousCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) → (_v5_previous : ((UnrolledProgram
    _v1_constantCount _v2_inputCount) _v4_previousCount)) → (_v6_gate : (Gate _v1_constantCount _v2_inputCount _v4_previousCount))
    → ((UnrolledProgram _v1_constantCount _v2_inputCount) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousCount))

def runUnrolledProgram.{u} : type_of% (@UnrolledProgram.rec.{u})
  | _p0, _p1, _motive, _case0, _case1, _, .nil => _case0
  | _p0, _p1, _motive, _case0, _case1, _, .step x0 x1 x2 => _case1 x0 x1 x2 (@runUnrolledProgram _p0 _p1 _motive _case0 _case1 _ x1)

@[csimp] theorem compileUnrolledProgramRec : @UnrolledProgram.rec = @runUnrolledProgram := by
  funext _p0 _p1 _motive _case0 _case1 i0 x
  induction x <;> simp_all [runUnrolledProgram]

abbrev Computation (_v1_F : Type) (_v2_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v4_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v5_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_constantCount)) => (UnrolledProgram _v4_constantCount
    _v2_inputCount _v3_registerCount)))))

def gateCost (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_gate : (Gate _v1_constantCount _v2_inputCount _v3_registerCount)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@dttRec_Gate _v1_constantCount _v2_inputCount _v3_registerCount (fun (_v5_gate : (Gate _v1_constantCount _v2_inputCount
    _v3_registerCount)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constantCount)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_inputCount)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v8_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v9_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v10_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v11_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v12_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_gate)

def programCost (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_program : (UnrolledProgram _v1_constantCount _v2_inputCount _v3_registerCount)) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@UnrolledProgram.rec _v1_constantCount _v2_inputCount (fun (_v5_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_program : (UnrolledProgram _v1_constantCount _v2_inputCount _v5_count)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v7_previousCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previous : (UnrolledProgram
    _v1_constantCount _v2_inputCount _v7_previousCount)) => (fun (_v9_gate : (Gate _v1_constantCount _v2_inputCount
    _v7_previousCount)) => (fun (_v10_induction : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_induction (gateCost _v1_constantCount _v2_inputCount _v7_previousCount
    _v9_gate)))))) _v3_registerCount _v4_program)

def computationConstantCount (_v1_F : Type) (_v2_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_computation : (Computation _v1_F _v2_inputCount _v3_registerCount)) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst _v4_computation)

def computationConstants (_v1_F : Type) (_v2_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_computation : (Computation _v1_F _v2_inputCount _v3_registerCount)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (computationConstantCount _v1_F _v2_inputCount _v3_registerCount
    _v4_computation)) :=
  (PSigma.fst (PSigma.snd _v4_computation))

def computationProgram (_v1_F : Type) (_v2_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_computation : (Computation _v1_F _v2_inputCount _v3_registerCount)) :
    (UnrolledProgram (computationConstantCount _v1_F _v2_inputCount _v3_registerCount _v4_computation) _v2_inputCount
    _v3_registerCount) :=
  (PSigma.snd (PSigma.snd _v4_computation))

def gatePolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_constantCount
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_registers :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputCount) _v5_registerCount)) (_v8_gate : (Gate _v3_constantCount _v4_inputCount _v5_registerCount)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputCount) :=
  (@dttRec_Gate _v3_constantCount _v4_inputCount _v5_registerCount (fun (_v9_gate : (Gate _v3_constantCount _v4_inputCount
    _v5_registerCount)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputCount)) (fun (_v10_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constantCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputCount (_v6_constants _v10_index))) (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputCount _v11_index)) (fun (_v12_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v7_registers _v12_left)
    (_v7_registers _v13_right)))) (fun (_v14_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun
    (_v15_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v7_registers _v14_left)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount (_v7_registers _v15_right))))) (fun
    (_v16_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v17_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputCount (_v7_registers _v16_left)
    (_v7_registers _v17_right)))) _v8_gate)

def programPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constants : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_program : (UnrolledProgram
    _v3_constantCount _v4_inputCount _v5_registerCount)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputCount) _v5_registerCount) :=
  (@UnrolledProgram.rec _v3_constantCount _v4_inputCount (fun (_v8_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_program : (UnrolledProgram _v3_constantCount _v4_inputCount _v8_count)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputCount) _v8_count)) (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v4_inputCount) _v10_index)) (fun (_v11_previousCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previous : (UnrolledProgram _v3_constantCount _v4_inputCount
    _v11_previousCount)) => (fun (_v13_gate : (Gate _v3_constantCount _v4_inputCount _v11_previousCount)) => (fun (_v14_induction
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputCount) _v11_previousCount)) => (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousCount))) => (xmlSumElim% ((fun (_v16_unit : Unit) =>
    (gatePolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount _v11_previousCount _v6_constants _v14_induction _v13_gate)))
    ((fun (_v17_previousIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousCount)) => (_v14_induction
    _v17_previousIndex))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousCount) _v15_index)))))))) _v5_registerCount _v7_program)

def computationPolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_computation : (Computation _v1_F _v3_inputCount _v4_registerCount)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v3_inputCount) _v4_registerCount) :=
  (programPolynomial _v1_F _v2_ring (computationConstantCount _v1_F _v3_inputCount _v4_registerCount _v5_computation)
    _v3_inputCount _v4_registerCount (computationConstants _v1_F _v3_inputCount _v4_registerCount _v5_computation)
    (computationProgram _v1_F _v3_inputCount _v4_registerCount _v5_computation))

def gateCallCounts (_v1_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_gate : (Gate _v1_constantCount _v2_inputCount _v3_registerCount)) : (PSigma (fun (_v5_additions :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) :=
  (@dttRec_Gate _v1_constantCount _v2_inputCount _v3_registerCount (fun (_v6_gate : (Gate _v1_constantCount _v2_inputCount
    _v3_registerCount)) => (PSigma (fun (_v7_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))) (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_constantCount)) => (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_inputCount)) => (PSigma.mk rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_registerCount)) => (fun (_v11_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v12_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_registerCount)) => (fun (_v13_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v14_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_registerCount)) => (fun (_v15_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_registerCount)) => (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v4_gate)

def gateEval (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_constantCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_registers :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_registerCount)) (_v9_gate : (Gate _v3_constantCount
    _v4_inputCount _v5_registerCount)) : _v1_F :=
  (@dttRec_Gate _v3_constantCount _v4_inputCount _v5_registerCount (fun (_v10_gate : (Gate _v3_constantCount _v4_inputCount
    _v5_registerCount)) => _v1_F) (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constantCount)) =>
    (_v6_constants _v11_index)) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputCount)) =>
    (_v7_inputs _v12_index)) (fun (_v13_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun
    (_v14_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registers _v13_left) (_v8_registers _v14_right))))
    (fun (_v15_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v16_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (_v8_registers _v15_left) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registers
    _v16_right))))) (fun (_v17_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v18_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (_v8_registers _v17_left) (_v8_registers _v18_right)))) _v9_gate)

def programEvalWithGate (_v1_F : Type) (_v2_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_program : (UnrolledProgram _v2_constantCount _v3_inputCount _v4_registerCount)) (_v11_evaluateGate : (∀
    (_v6_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_registers :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_registerCount)), (∀ (_v8_gate : (Gate _v2_constantCount
    _v3_inputCount _v6_registerCount)), (PSigma (fun (_v9_value : _v1_F) => (PSigma (fun (_v10_additions :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))))) : (PSigma (fun
    (_v12_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_registerCount)) => (PSigma (fun (_v13_additions :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  (@UnrolledProgram.rec _v2_constantCount _v3_inputCount (fun (_v14_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_program : (UnrolledProgram _v2_constantCount _v3_inputCount _v14_count)) => (PSigma (fun (_v16_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_count)) => (PSigma (fun (_v17_additions :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) (PSigma.mk (fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F _v18_index)) (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v19_previousCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_previous : (UnrolledProgram
    _v2_constantCount _v3_inputCount _v19_previousCount)) => (fun (_v21_gate : (Gate _v2_constantCount _v3_inputCount
    _v19_previousCount)) => (fun (_v24_induction : (PSigma (fun (_v22_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v19_previousCount)) => (PSigma (fun (_v23_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) => ((fun (_v27_evaluatedGate : (PSigma (fun (_v25_value : _v1_F) =>
    (PSigma (fun (_v26_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))) => (PSigma.mk (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousCount)))
    => (xmlSumElim% ((fun (_v29_unit : Unit) => (PSigma.fst _v27_evaluatedGate))) ((fun (_v30_previousIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_previousCount)) => ((PSigma.fst _v24_induction) _v30_previousIndex)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousCount) _v28_index)))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    _v24_induction)) (PSigma.fst (PSigma.snd _v27_evaluatedGate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.snd
    (PSigma.snd _v24_induction)) (PSigma.snd (PSigma.snd _v27_evaluatedGate)))))) (_v11_evaluateGate _v19_previousCount
    (PSigma.fst _v24_induction) _v21_gate)))))) _v4_registerCount _v5_program)

def programEvalWithCounts (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constants : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_program : (UnrolledProgram _v3_constantCount
    _v4_inputCount _v5_registerCount)) : (PSigma (fun (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v5_registerCount)) => (PSigma (fun (_v10_additions : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) :=
  (programEvalWithGate _v1_F _v3_constantCount _v4_inputCount _v5_registerCount _v8_program (fun (_v11_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_registers :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_registerCount)) => (fun (_v13_gate : (Gate _v3_constantCount
    _v4_inputCount _v11_registerCount)) => (PSigma.mk (gateEval _v1_F _v2_ring _v3_constantCount _v4_inputCount _v11_registerCount
    _v6_constants _v7_inputs _v12_registers _v13_gate) (gateCallCounts _v3_constantCount _v4_inputCount _v11_registerCount
    _v13_gate))))))

def computationCost (_v1_F : Type) (_v2_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_registerCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_computation : (Computation _v1_F _v2_inputCount _v3_registerCount)) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (programCost (computationConstantCount _v1_F _v2_inputCount _v3_registerCount _v4_computation) _v2_inputCount _v3_registerCount
    (computationProgram _v1_F _v2_inputCount _v3_registerCount _v4_computation))

def programEval (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_constantCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_constants :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_program : (UnrolledProgram _v3_constantCount
    _v4_inputCount _v5_registerCount)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_registerCount) :=
  (PSigma.fst (programEvalWithCounts _v1_F _v2_ring _v3_constantCount _v4_inputCount _v5_registerCount _v6_constants _v7_inputs _v8_program))

end rdpc.MatrixMultiplicationExponent.ArithmeticPrograms

end

namespace rdpc.MatrixMultiplicationExponent.ArithmeticPrograms

-- Positions and literal reads describe the original layout. The compact
-- pool shares values globally and uses the two field identities directly.
public structure CoefficientUse (F : Type) where
  zero : F
  one : F
  layout : Thunk Nat
  reads : Thunk Nat
  collect : (Array F → F → Array F) → Array F → Array F

public def CoefficientUse.positions {F : Type} (use : CoefficientUse F) := use.layout.get
public def CoefficientUse.loads {F : Type} (use : CoefficientUse F) := use.reads.get

public structure OperationCounts (F : Type) where
  additions : Nat
  multiplications : Nat
  coefficients : CoefficientUse F

end rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
