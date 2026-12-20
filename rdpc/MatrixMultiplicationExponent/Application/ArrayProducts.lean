import rdpc.MatrixMultiplicationExponent.Application
import rdpc.MatrixMultiplicationExponent.Application.Arrays
import rdpc.MatrixMultiplicationExponent.Application.NaturalOrder
import rdpc.MatrixMultiplicationExponent.Application.Rectangular
import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockCorrectness
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramCosts
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RectangularRankLower
import rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers
import rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.RingSeeds
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CopyAllocationArithmetic
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.InterpolationAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PackedEndpoints.SquarePowers
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PowerRestriction
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.ArrayProducts

abbrev IsProduct (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left : (rdpc.MatrixMultiplicationExponent.Application.Arrays.Matrix
    _v1_F _v3_rows _v4_inner)) (_v7_right : (rdpc.MatrixMultiplicationExponent.Application.Arrays.Matrix _v1_F _v4_inner
    _v5_columns)) (_v8_result : (rdpc.MatrixMultiplicationExponent.Application.Arrays.Matrix _v1_F _v3_rows _v5_columns)) : Prop
    :=
  (Exists (fun (_v11_values : (∀ (_v9_value : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)), (∀ (_v10_value :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)), _v1_F))) => (And (_v8_result =
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v5_columns _v11_values)) ((∀ (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)), ((∀ (_v13_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)), ((_v11_values _v12_row _v13_column) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_inner (fun (_v14_inner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner _v6_left) _v12_row
    _v14_inner) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns _v7_right)
    _v14_inner _v13_column)))))) : Prop)) : Prop))))

end rdpc.MatrixMultiplicationExponent.Application.ArrayProducts

end

namespace rdpc.MatrixMultiplicationExponent.Application.ArrayProducts

private def toBookIndex {n : Nat} (i : _root_.Fin n) : FiniteData.Fin n :=
  FiniteData.finiteIndexFromStrictBound n i.val (NaturalOrder.toBookLE _ _ i.isLt)

private def fromBookIndex {n : Nat} (i : FiniteData.Fin n) : _root_.Fin n :=
  ⟨FiniteData.finValue n i, NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt n i)⟩

private def vectorMatrixView {F : Type} {m n : Nat}
    (matrix : Vector (Vector F n) m) : FiniteData.Array (FiniteData.Array F n) m :=
  fun i j => (matrix.get (fromBookIndex i)).get (fromBookIndex j)

-- Fill the result in order. The size and entry invariant is erased,
-- leaving a single preallocated array and a tail-recursive push loop.
private def fillVector {F : Type} {n : Nat} (f : Fin n → F) (i : Nat) (hi : i ≤ n)
    (a : Array F) (hs : a.size = i) (ha : ∀ j (h : j < i), a[j]'(by omega) = f ⟨j, by omega⟩) :
    {v : Vector F n // ∀ j, v.get j = f j} := by
  by_cases h : i < n
  · refine fillVector f (i+1) h (a.push (f ⟨i,h⟩)) (by rw [Array.size_push, hs]) ?_
    intro j hj
    by_cases lt : j < i
    · rw [Array.getElem_push_lt (by omega)]
      exact ha j lt
    · have e : j = i := by omega
      subst j i
      rw [Array.getElem_push_eq]
  · have e : i = n := by omega
    exact ⟨⟨a, hs.trans e⟩, fun j => ha j.val (by omega)⟩
termination_by n-i

private def tabulate {F : Type} {n : Nat} (f : Fin n → F) : Vector F n :=
  (fillVector f 0 (Nat.zero_le _) (Array.emptyWithCapacity n) rfl (fun j h => False.elim (Nat.not_lt_zero j h))).1

private theorem vectorGetOfFn {F : Type} {n : Nat} (f : Fin n → F) (j : Fin n) :
    (tabulate f).get j = f j :=
  (fillVector f 0 (Nat.zero_le _) (Array.emptyWithCapacity n) rfl (fun i h => False.elim (Nat.not_lt_zero i h))).2 j

private def vectorFromMatrixView {F : Type} {m n : Nat}
    (matrix : FiniteData.Array (FiniteData.Array F n) m) : Vector (Vector F n) m :=
  tabulate (fun i => tabulate (fun j => matrix (toBookIndex i) (toBookIndex j)))

public abbrev _root_.Application.Field (F : Type) :=
  Σ' zero : F,
  Σ' one : F,
  Σ' add : F → F → F,
  Σ' neg : F → F,
  Σ' mul : F → F → F,
  let isUnit := fun x => ∃ y : F, mul y x = one
  Σ' inverse : (x : F) → isUnit x → F,
    ScalarAlgebra.RingLaws F zero one add neg mul ∧
    (one ≠ zero) ∧
    (∀ x, ¬ isUnit x → x = zero) ∧
    (∀ (x : F) (h : isUnit x), mul (inverse x h) x = one)

public def _root_.Application.toBookField {F : Type}
    (field : _root_.Application.Field F) : ScalarAlgebra.Field F :=
  let ⟨zero, one, add, neg, mul, inverse, laws⟩ := field
  ⟨⟨zero, one, add, neg, mul, laws.1⟩, inverse, laws.2⟩

namespace Atomic
public structure UnrolledProgram {F : Type}
    (field : _root_.Application.Field F) (m k n : Nat) where
  private mk ::
  private algorithm : MatrixFormats.MatrixAlgorithm F m k n
  private correct :
    @MatrixFormats.FormalCorrect F (ScalarAlgebra.fieldRing F (_root_.Application.toBookField field))
      m k n algorithm

public def programOperationCounts {F : Type} {m k n : Nat} {field : _root_.Application.Field F}
    (program : UnrolledProgram field m k n) : Nat × Nat :=
  let counts :=
    @rdpc.MatrixMultiplicationExponent.Application.multiplicationProgramOperationCounts F m k n program.algorithm
  (counts.1, counts.2)

public def programEvalMatrix {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) : Vector (Vector F n) m :=
  vectorFromMatrixView
    (@Rectangular.evaluateRectangularProgram F (_root_.Application.toBookField field) m k n
      (vectorMatrixView A) (vectorMatrixView B) program.algorithm)

public def programEvalMatrixWithCounts {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    Vector (Vector F n) m × (Nat × Nat) :=
  let run := @rdpc.MatrixMultiplicationExponent.Application.evaluateCompiledMultiplicationWithCounts
    F (_root_.Application.toBookField field) m k n (vectorMatrixView A) (vectorMatrixView B) program.algorithm
  (vectorFromMatrixView run.1, (run.2.1, run.2.2))

private def evalGateWithFieldCalls {F : Type}
    (ring : ScalarAlgebra.CommRing F)
    (add mul : F → F → F × (Nat × Nat))
    {c i r : Nat} (constants : FiniteData.Array F c) (inputs : FiniteData.Array F i)
    (registers : FiniteData.Array F r) (gate : ArithmeticPrograms.Gate c i r) :
    F × (Nat × Nat) :=
  match gate with
  | .literal index => (constants index, (0, 0))
  | .input index => (inputs index, (0, 0))
  | .add x y => add (registers x) (registers y)
  | .sub x y => add (registers x) (ScalarAlgebra.neg F ring (registers y))
  | .mul x y => mul (registers x) (registers y)

private def evalProgramWithFieldCalls {F : Type}
    (add mul : F → F → F × (Nat × Nat))
    (ring : ScalarAlgebra.CommRing F) (c i r : Nat)
    (constants : FiniteData.Array F c) (inputs : FiniteData.Array F i)
    (program : ArithmeticPrograms.UnrolledProgram c i r) :=
  @ArithmeticPrograms.programEvalWithGate F c i r program
    (fun _ registers gate =>
      let step := evalGateWithFieldCalls ring add mul constants inputs registers gate
      ⟨step.1, ⟨step.2.1, step.2.2⟩⟩)

public def programEvalMatrixWithFieldCalls {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    Vector (Vector F n) m × (Nat × Nat) :=
  let run := @rdpc.MatrixMultiplicationExponent.Application.evaluateCompiledMultiplicationUsing
    F (_root_.Application.toBookField field) m k n (vectorMatrixView A) (vectorMatrixView B)
    program.algorithm (evalProgramWithFieldCalls add mul)
  (vectorFromMatrixView run.1, (run.2.1, run.2.2))

public theorem programEvalMatrixWithFieldCalls_eq {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (add_eq : ∀ x y, add x y =
      (ScalarAlgebra.add F (_root_.Application.toBookField field).1 x y, (1, 0)))
    (mul_eq : ∀ x y, mul x y =
      (ScalarAlgebra.mul F (_root_.Application.toBookField field).1 x y, (0, 1)))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    programEvalMatrixWithFieldCalls field program add mul A B =
      programEvalMatrixWithCounts field program A B := by
  have same : evalProgramWithFieldCalls add mul
        (ScalarAlgebra.fieldRing F (_root_.Application.toBookField field)) =
      @ArithmeticPrograms.programEvalWithCounts F
        (ScalarAlgebra.fieldRing F (_root_.Application.toBookField field)) := by
    funext c i r constants inputs instructions
    unfold evalProgramWithFieldCalls ArithmeticPrograms.programEvalWithCounts
    congr 1
    funext registersCount registers gate
    cases gate <;> simp only [evalGateWithFieldCalls, add_eq, mul_eq, ScalarAlgebra.fieldRing,
      ArithmeticPrograms.gateEval, ArithmeticPrograms.gateCallCounts, ArithmeticPrograms.dttRec_Gate]
  simp only [programEvalMatrixWithFieldCalls, programEvalMatrixWithCounts,
    rdpc.MatrixMultiplicationExponent.Application.evaluateCompiledMultiplicationWithCounts,
    rdpc.MatrixMultiplicationExponent.Application.evaluateCompiledMultiplicationUsing, same]

public theorem sameValues {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((programEvalMatrix field program A B).get i).get j =
        ((programEvalMatrixWithFieldCalls field program add mul A B).1.get i).get j := by
  intro ring add mul i j
  rw [programEvalMatrixWithFieldCalls_eq field program add mul
    (fun _ _ => rfl) (fun _ _ => rfl) A B]
  rfl

private theorem fromBookIndex_toBookIndex {n : Nat} (i : _root_.Fin n) :
    fromBookIndex (toBookIndex i) = i :=
  _root_.Fin.ext (FiniteData.finiteIndexFromStrictBound_value n i.val
    (NaturalOrder.toBookLE _ _ i.isLt))

private theorem sumMatrixEntries_foldr {F : Type} (ring : ScalarAlgebra.CommRing F)
    (n : Nat) (entries : _root_.Fin n → F) :
    ScalarAlgebra.sum F ring n (fun i => entries (fromBookIndex i)) =
      (List.ofFn entries).foldr (ScalarAlgebra.add F ring) (ScalarAlgebra.zero F ring) := by
  induction n with
  | zero => simp only [List.ofFn_zero, List.foldr_nil] <;> rfl
  | succ n ih =>
    rw [List.ofFn_succ, List.foldr_cons]
    exact congrArg (ScalarAlgebra.add F ring (entries 0)) (ih (fun i => entries i.succ))

private theorem foldlMatrixEntries {F : Type} (ring : ScalarAlgebra.CommRing F)
    (entries : List F) (accumulator : F) :
    entries.foldl (ScalarAlgebra.add F ring) accumulator =
      ScalarAlgebra.add F ring accumulator
        (entries.foldr (ScalarAlgebra.add F ring) (ScalarAlgebra.zero F ring)) := by
  induction entries generalizing accumulator with
  | nil => exact (ScalarAlgebra.add_zero F ring accumulator).symm
  | cons entry entries ih =>
    exact (ih (ScalarAlgebra.add F ring accumulator entry)).trans
      (ScalarAlgebra.add_assoc F ring accumulator entry
        (entries.foldr (ScalarAlgebra.add F ring) (ScalarAlgebra.zero F ring)))

private theorem matrixViewEntries {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k)
    (values : FiniteData.Array (FiniteData.Array F n) m)
    (sound :
      ∀ (row : FiniteData.Fin m) (column : FiniteData.Fin n),
        values row column =
          ScalarAlgebra.sum F (_root_.Application.toBookField field).1 k
            (fun inner => ScalarAlgebra.mul F (_root_.Application.toBookField field).1
              (vectorMatrixView A row inner) (vectorMatrixView B inner column))) :
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((vectorFromMatrixView values).get i).get j =
        (List.ofFn (fun l : _root_.Fin k =>
          ScalarAlgebra.mul F (_root_.Application.toBookField field).1 ((A.get i).get l) ((B.get l).get j))).foldl
            (ScalarAlgebra.add F (_root_.Application.toBookField field).1) (ScalarAlgebra.zero F (_root_.Application.toBookField field).1) := by
  intro i j
  let entries : _root_.Fin k → F :=
    fun l => ScalarAlgebra.mul F (_root_.Application.toBookField field).1 ((A.get i).get l) ((B.get l).get j)
  have sumEq := sumMatrixEntries_foldr (_root_.Application.toBookField field).1 k entries
  have foldEq := (foldlMatrixEntries (_root_.Application.toBookField field).1 (List.ofFn entries)
    (ScalarAlgebra.zero F (_root_.Application.toBookField field).1)).trans (ScalarAlgebra.zero_add F (_root_.Application.toBookField field).1 _)
  have bookEq := sound (toBookIndex i) (toBookIndex j)
  simp only [vectorMatrixView, fromBookIndex_toBookIndex] at bookEq
  simpa only [vectorFromMatrixView, vectorGetOfFn] using
    bookEq.trans (sumEq.trans foldEq.symm)

public theorem programEvalMatrixEntries {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k)
    (sound : ∀ (algorithm : MatrixFormats.MatrixAlgorithm F m k n),
      @MatrixFormats.FormalCorrect F (ScalarAlgebra.fieldRing F (_root_.Application.toBookField field))
        m k n algorithm →
      ∀ (left : FiniteData.Array (FiniteData.Array F k) m)
        (right : FiniteData.Array (FiniteData.Array F n) k)
        (row : FiniteData.Fin m) (column : FiniteData.Fin n),
        (@Rectangular.evaluateRectangularProgram F (_root_.Application.toBookField field)
          m k n left right algorithm) row column =
          ScalarAlgebra.sum F (_root_.Application.toBookField field).1 k
            (fun inner => ScalarAlgebra.mul F (_root_.Application.toBookField field).1
              (left row inner) (right inner column))) :
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((programEvalMatrix field program A B).get i).get j =
        (List.ofFn (fun l : _root_.Fin k =>
          ScalarAlgebra.mul F (_root_.Application.toBookField field).1 ((A.get i).get l) ((B.get l).get j))).foldl
            (ScalarAlgebra.add F (_root_.Application.toBookField field).1) (ScalarAlgebra.zero F (_root_.Application.toBookField field).1) := by
  unfold programEvalMatrix
  exact matrixViewEntries field A B _
    (sound program.algorithm program.correct (vectorMatrixView A) (vectorMatrixView B))

public theorem programEvalMatrixCountsExactly {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let actual := (programEvalMatrixWithCounts field program A B).2
    let expected := programOperationCounts program
    actual.1 = expected.1 ∧ actual.2 = expected.2 := by
  unfold programEvalMatrixWithCounts programOperationCounts
  exact @rdpc.MatrixMultiplicationExponent.Application.evaluateCompiledMultiplicationCountsExactly
    F (_root_.Application.toBookField field) m k n (vectorMatrixView A) (vectorMatrixView B) program.algorithm

public theorem programFieldCallCountsExactly {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : UnrolledProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (add_eq : ∀ x y, add x y =
      (ScalarAlgebra.add F (_root_.Application.toBookField field).1 x y, (1, 0)))
    (mul_eq : ∀ x y, mul x y =
      (ScalarAlgebra.mul F (_root_.Application.toBookField field).1 x y, (0, 1)))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let actual := (programEvalMatrixWithFieldCalls field program add mul A B).2
    let expected := programOperationCounts program
    actual.1 = expected.1 ∧ actual.2 = expected.2 := by
  rw [programEvalMatrixWithFieldCalls_eq field program add mul add_eq mul_eq A B]
  exact programEvalMatrixCountsExactly field program A B

-- Traverse only the instructions that actually read a constant. Visit the
-- newest register first so this remains tail recursive on long programs.
private def foldLiterals {c i : Nat} {α : Type} (step : α → FiniteData.Fin c → α) :
    {r : Nat} → ArithmeticPrograms.UnrolledProgram c i r → α → α
  | _, .nil, acc => acc
  | _, .step _ previous op, acc =>
    foldLiterals step previous (match op with
      | .literal j => step acc j
      | _ => acc)

def coefficients {F : Type} {field : _root_.Application.Field F} {m k n : Nat}
    (p : UnrolledProgram field m k n) : ArithmeticPrograms.CoefficientUse F :=
  let c := p.algorithm.2.1
  ⟨field.1, field.2.1, Thunk.mk fun _ => c.1,
   Thunk.mk fun _ => foldLiterals (fun x _ => x+1) c.2.2 0,
   fun insert => foldLiterals (fun acc j => insert acc (c.2.1 j)) c.2.2⟩

end Atomic

-- A cut partitions one index set exactly. Each leaf carries the formal
-- coefficient identity of its arithmetic program. An inner cut adds the two
-- subproducts.
public inductive MatrixMultiplicationProgram {F : Type} (field : _root_.Application.Field F) :
    Nat → Nat → Nat → Type where
  | leaf {m k n} (block : Atomic.UnrolledProgram field m k n) : MatrixMultiplicationProgram field m k n
  | empty {m k n} (h : m = 0 ∨ k = 0 ∨ n = 0) : MatrixMultiplicationProgram field m k n
  | rows {m a k n} (x : MatrixMultiplicationProgram field m k n)
      (y : MatrixMultiplicationProgram field a k n) : MatrixMultiplicationProgram field (m+a) k n
  | columns {m k n b} (x : MatrixMultiplicationProgram field m k n)
      (y : MatrixMultiplicationProgram field m k b) : MatrixMultiplicationProgram field m k (n+b)
  | inner {m k h n} (x : MatrixMultiplicationProgram field m k n)
      (y : MatrixMultiplicationProgram field m h n) : MatrixMultiplicationProgram field m (k+h) n

namespace Cuts
variable {F : Type} {field : _root_.Application.Field F} {m k n : Nat}
abbrev View (F : Type) (m n : Nat) := Fin m → Fin n → F
abbrev Calls := Nat × Nat
abbrev Meter (F : Type) := F → F → F × Calls

def plus (a b : Calls) : Calls := (a.1 + b.1, a.2 + b.2)

def pack (a : View F m n) := tabulate fun i => tabulate (a i)
def view (a : Vector (Vector F n) m) : View F m n := fun i j => (a.get i).get j

theorem unpack (a : View F m n) (i : Fin m) (j : Fin n) : view (pack a) i j = a i j := by
  simp only [view, pack, vectorGetOfFn]

private def sumCalls (n : Nat) (f : Fin n → Calls) :=
  Fin.foldl n (fun c i => plus c (f i)) (0, 0)

private theorem sumAdditions {n : Nat} (f : Fin n → Calls) (c : Nat)
    (h : ∀ i, f i = (c, 0)) : sumCalls n f = (n*c, 0) := by
  induction n with
  | zero => simp [sumCalls]
  | succ n ih =>
    have step := ih (fun i => f i.castSucc) (fun i => h _)
    unfold sumCalls at *
    rw [Fin.foldl_succ_last, step, h, Nat.succ_mul]
    rfl

-- Materialize the sum once, so that inspecting the meter never repeats
-- a field operation. Row and column cuts themselves are just views.
def merge (add : Meter F) (x y : View F m n) : View F m n × Calls :=
  let a := pack fun i j => add (x i j) (y i j)
  (fun i j => (view a i j).1, sumCalls m fun i => sumCalls n fun j => (view a i j).2)

private theorem merge_price (add : Meter F) (h : ∀ a b, (add a b).2 = (1, 0))
    (x y : View F m n) : (merge add x y).2 = (m*n, 0) := by
  unfold merge
  dsimp only
  apply sumAdditions
  intro i
  simpa only [Nat.mul_one] using sumAdditions (fun j : Fin n =>
    (view (pack fun u v => add (x u v) (y u v)) i j).2) 1 (fun j => by rw [unpack, h])

def price : {m k n : Nat} → MatrixMultiplicationProgram field m k n → Calls
  | _, _, _, .leaf p => Atomic.programOperationCounts p
  | _, _, _, .empty _ => (0, 0)
  | _, _, _, .rows x y => plus (price x) (price y)
  | _, _, _, .columns x y => plus (price x) (price y)
  | m, _, n, .inner x y => plus (plus (price x) (price y)) (m*n, 0)

def eval (add mul : Meter F) :
    {m k n : Nat} → MatrixMultiplicationProgram field m k n →
    View F m k → View F k n → View F m n × Calls
  | _, _, _, .leaf p, a, b =>
    let r := Atomic.programEvalMatrixWithFieldCalls field p add mul (pack a) (pack b)
    (view r.1, r.2)
  | _, _, _, .empty _, _, _ => (fun _ _ => field.1, (0,0))
  | _, _, _, .rows (m := u) (a := v) x y, a, b =>
    let l := eval add mul x (fun i => a (i.castAdd v)) b
    let r := eval add mul y (fun i => a (i.natAdd u)) b
    (Fin.addCases (motive := fun _ => Fin _ → F) l.1 r.1, plus l.2 r.2)
  | _, _, _, .columns (n := u) (b := v) x y, a, b =>
    let l := eval add mul x a (fun i j => b i (j.castAdd v))
    let r := eval add mul y a (fun i j => b i (j.natAdd u))
    (fun i => Fin.addCases (motive := fun _ => F) (l.1 i) (r.1 i), plus l.2 r.2)
  | _, _, _, .inner (k := u) (h := v) x y, a, b =>
    let l := eval add mul x (fun i j => a i (j.castAdd v)) (fun i => b (i.castAdd v))
    let r := eval add mul y (fun i j => a i (j.natAdd u)) (fun i => b (i.natAdd u))
    let z := merge add l.1 r.1
    (z.1, plus (plus l.2 r.2) z.2)

theorem measured (p : MatrixMultiplicationProgram field m k n) (add mul : Meter F)
    (ha : ∀ x y, add x y = (field.2.2.1 x y, (1, 0)))
    (hm : ∀ x y, mul x y = (field.2.2.2.2.1 x y, (0, 1)))
    (a : View F m k) (b : View F k n) :
    (eval add mul p a b).2 = price p := by
  induction p with
  | leaf p =>
    simp only [eval, price]
    have h := Atomic.programFieldCallCountsExactly field p add mul ha hm (pack a) (pack b)
    exact Prod.ext h.1 h.2
  | empty => rfl
  | rows _ _ l r | columns _ _ l r => simp only [eval, price, l, r]
  | inner _ _ l r =>
    simp only [eval, price, l, r, merge_price add (fun x y => by rw [ha])]

def dot (field : _root_.Application.Field F) (a : View F m k) (b : View F k n)
    (i : Fin m) (j : Fin n) :=
  (List.ofFn fun l : Fin k => field.2.2.2.2.1 (a i l) (b l j)).foldl field.2.2.1 field.1

private theorem fold_append (field : _root_.Application.Field F) (l r : List F) :
    (l ++ r).foldl field.2.2.1 field.1 =
      field.2.2.1 (l.foldl field.2.2.1 field.1) (r.foldl field.2.2.1 field.1) := by
  rw [List.foldl_append]
  suffices ∀ z, r.foldl field.2.2.1 z = field.2.2.1 z (r.foldl field.2.2.1 field.1) from this _
  let ring := (_root_.Application.toBookField field).1
  induction r with
  | nil => intro z; exact (ScalarAlgebra.add_zero F ring z).symm
  | cons a r ih =>
    intro z
    rw [List.foldl_cons, List.foldl_cons, show field.2.2.1 field.1 a = a from ScalarAlgebra.zero_add F ring a,
      ih, ih a]
    exact ScalarAlgebra.add_assoc F ring _ _ _

theorem values (p : MatrixMultiplicationProgram field m k n)
    (a : View F m k) (b : View F k n)
    (sound : ∀ {u v w} (block : Atomic.UnrolledProgram field u v w)
      (x : View F u v) (y : View F v w) (i : Fin u) (j : Fin w),
      view (Atomic.programEvalMatrix field block (pack x) (pack y)) i j = dot field x y i j)
    (i : Fin m) (j : Fin n) :
    (eval (fun x y => (field.2.2.1 x y, (1,0))) (fun x y => (field.2.2.2.2.1 x y, (0,1)))
      p a b).1 i j = dot field a b i j := by
  induction p with
  | leaf p =>
    simp only [eval]
    exact (Atomic.sameValues field p (pack a) (pack b) i j).symm.trans (sound p a b i j)
  | empty h =>
    rcases h with rfl | rfl | rfl
    · exact Fin.elim0 i
    · simp [eval, dot]
    · exact Fin.elim0 j
  | rows x y l r =>
    rw [eval]
    induction i using Fin.addCases with
    | left i => simp only [Fin.addCases_left]; exact l _ _ i j
    | right i => simp only [Fin.addCases_right]; exact r _ _ i j
  | columns x y l r =>
    rw [eval]
    induction j using Fin.addCases with
    | left j => simp only [Fin.addCases_left]; exact l _ _ i j
    | right j => simp only [Fin.addCases_right]; exact r _ _ i j
  | inner x y l r =>
    simp only [eval, merge, unpack, l, r]
    unfold dot
    rw [List.ofFn_add, fold_append]
    rfl

end Cuts

namespace Cuts
variable {F : Type} {field : _root_.Application.Field F} {m k n : Nat}

-- Reserve one addition per output. With that reserve, splitting any
-- one axis costs exactly the sum of the two children's charges.
def charge (x : MatrixMultiplicationProgram field m k n) : Nat :=
  (price x).1 + (price x).2 + m*n

structure Budget (field : _root_.Application.Field F) (m k n limit : Nat) where
  plan : MatrixMultiplicationProgram field m k n
  bound : charge plan ≤ limit

namespace Budget
variable {a b c i j l : Nat}

def relax (x : Budget field m k n a) (le : a ≤ b) : Budget field m k n b :=
  ⟨x.plan, Nat.le_trans x.bound le⟩

def reindex (x : Budget field m k n a) (e : m = i) (f : k = j) (g : n = l) :
    Budget field i j l a := by
  subst i j l
  exact x

def rows (x : Budget field m k n a) (y : Budget field i k n b) :
    Budget field (m+i) k n (a+b) := by
  by_cases e : i = 0
  · exact (x.reindex (by omega) rfl rfl).relax (Nat.le_add_right _ _)
  refine ⟨.rows x.plan y.plan, ?_⟩
  have hx := x.bound
  have hy := y.bound
  simp only [charge, price, plus, Nat.add_mul] at *
  omega

def columns (x : Budget field m k n a) (y : Budget field m k l b) :
    Budget field m k (n+l) (a+b) := by
  by_cases e : l = 0
  · exact (x.reindex rfl rfl (by omega)).relax (Nat.le_add_right _ _)
  refine ⟨.columns x.plan y.plan, ?_⟩
  have hx := x.bound
  have hy := y.bound
  simp only [charge, price, plus, Nat.mul_add] at *
  omega

def inner (x : Budget field m k n a) (y : Budget field m j n b) :
    Budget field m (k+j) n (a+b) := by
  by_cases h : j = 0
  · exact (x.reindex rfl (by omega) rfl).relax (Nat.le_add_right _ _)
  by_cases h' : k = 0
  · exact (y.reindex rfl (by omega) rfl).relax (Nat.le_add_left _ _)
  refine ⟨.inner x.plan y.plan, ?_⟩
  have hx := x.bound
  have hy := y.bound
  simp only [charge, price, plus] at *
  omega

-- Share the same plan across a run of equal blocks. Binary subdivision
-- keeps the depth logarithmic even for a very long row or column.
private def copies (T : Nat → Type) (x : T 1) (combine : ∀ i j, T i → T j → T (i+j))
    (q : Nat) (hq : 0 < q) : T q :=
  if one : q = 1 then one.symm ▸ x
  else
    let half := copies T x combine (q/2) (by omega)
    let both := combine _ _ half half
    if even : q/2 + q/2 = q then even ▸ both
    else
      have odd : q/2 + q/2 + 1 = q := by omega
      odd ▸ combine _ 1 both x
termination_by q
decreasing_by omega

def repeatRows (x : Budget field m k n a) (q : Nat) (hq : 0 < q) :
    Budget field (m*q) k n (q*a) :=
  copies (fun i => Budget field (m*i) k n (i*a)) (by simpa using x)
    (fun i j l r => by rw [Nat.mul_add, Nat.add_mul]; exact l.rows r) q hq

def repeatColumns (x : Budget field m k n a) (q : Nat) (hq : 0 < q) :
    Budget field m k (n*q) (q*a) :=
  copies (fun i => Budget field m k (n*i) (i*a)) (by simpa using x)
    (fun i j l r => by rw [Nat.mul_add, Nat.add_mul]; exact l.columns r) q hq

def repeatInner (x : Budget field m k n a) (q : Nat) (hq : 0 < q) :
    Budget field m (k*q) n (q*a) :=
  copies (fun i => Budget field m (k*i) n (i*a)) (by simpa using x)
    (fun i j l r => by rw [Nat.mul_add, Nat.add_mul]; exact l.inner r) q hq

end Budget

-- The coefficient table is shared by all nodes. The two estimates pay
-- for a restricted rank layer and an exact tensor power respectively.
structure Basis (field : _root_.Application.Field F) (b L H : Nat) where
  two : 2 ≤ b
  growth : 4 ≤ L
  positive : 1 ≤ H
  restrict : ∀ m k n, 0 < m → 0 < k → 0 < n → m ≤ b → k ≤ b → n ≤ b →
    Budget field m k n (H * (m*k*n))
  power : ∀ d, Budget field (b^d) (b^d) (b^d) (H * (b^d*b^d) * L^d)

namespace Basis
variable {b L H : Nat}

-- A panel contributes its actual length to a volume estimate, or one
-- unit to a count of rank layers. The cuts are identical in both cases.
private structure Measure (b : Nat) where
  tile : Nat → Nat
  total : Nat → Nat
  short : ∀ i, 0 < i → i ≤ b → tile i ≤ total i
  panels : ∀ n, n / b * tile b + (if n % b = 0 then 0 else tile (n % b)) ≤ total n

private def cover (hb : 2 ≤ b) (w : Measure b) (T : Nat → Nat → Type)
    (make : ∀ i, 0 < i → i ≤ b → T i (w.tile i))
    (combine : ∀ i j u v, T i u → T j v → T (i+j) (u+v))
    (relax : ∀ i u v, u ≤ v → T i u → T i v)
    (n : Nat) (hn : 0 < n) : T n (w.total n) := by
  by_cases h : n ≤ b
  · exact relax _ _ _ (w.short n hn h) (make n hn h)
  let panel := make b (by omega) (Nat.le_refl _)
  let full := Budget.copies (fun q => T (b*q) (q*w.tile b)) (by simpa using panel)
    (fun i j l r => by rw [Nat.mul_add, Nat.add_mul]; exact combine _ _ _ _ l r)
    (n/b) ((Nat.one_le_div_iff (by omega : 0 < b)).2 (by omega))
  have width := Nat.div_add_mod n b
  refine relax _ _ _ (w.panels n) ?_
  by_cases exactFit : n % b = 0
  · have e : b*(n/b) = n := by omega
    rw [ite_eq_left exactFit, Nat.add_zero]
    exact cast (congrArg (fun i => T i (n/b*w.tile b)) e) full
  rw [ite_eq_right exactFit]
  let edge := make (n%b) (by omega) (Nat.le_of_lt (Nat.mod_lt _ (by omega)))
  exact cast (congrArg (fun i => T i (n/b*w.tile b+w.tile (n%b))) width) (combine _ _ _ _ full edge)

private def fringeWith (hb : 2 ≤ b) (w : Measure b) (cost : Nat)
    (tile : ∀ i j l, 0 < i → 0 < j → 0 < l → i ≤ b → j ≤ b → l ≤ b →
      Budget field i j l (cost * (w.tile i * w.tile j * w.tile l)))
    (m k n : Nat) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) :
    Budget field m k n (cost * (w.total m * w.total k * w.total n)) := by
  refine cover hb w (fun i x => Budget field i k n (cost*(x*w.total k*w.total n))) ?_ ?_ ?_ m hm
  · intro i hi ai
    refine cover hb w (fun j y => Budget field i j n (cost*(w.tile i*y*w.total n))) ?_ ?_ ?_ k hk
    · intro j hj aj
      refine cover hb w (fun l z => Budget field i j l (cost*(w.tile i*w.tile j*z))) ?_ ?_ ?_ n hn
      · exact fun l hl al => tile i j l hi hj hl ai aj al
      · intro _ _ _ _ x y
        rw [Nat.mul_add, Nat.mul_add]
        exact x.columns y
      · exact fun _ _ _ h x => x.relax (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ h))
    · intro _ _ _ _ x y
      rw [Nat.mul_add, Nat.add_mul, Nat.mul_add]
      exact x.inner y
    · exact fun _ _ _ h x => x.relax (Nat.mul_le_mul_left _
        (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h)))
  · intro _ _ _ _ x y
    rw [Nat.add_mul, Nat.add_mul, Nat.mul_add]
    exact x.rows y
  · exact fun _ _ _ h x => x.relax (Nat.mul_le_mul_left _
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h)))

def allowance (b L H s d : Nat) := b * H * (s*s) * L^d

private theorem grid_le {t s x y z : Nat} (small : x ≤ b ∨ y ≤ b ∨ z ≤ b)
    (hx : t*x ≤ s) (hy : t*y ≤ s) (hz : t*z ≤ s) (d : Nat) :
    x * (z * (y * (H * (t*t) * L^d))) ≤ allowance b L H s d := by
  unfold allowance
  rcases small with h | h | h
  · calc
      _ = x * H * (t*y * (t*z)) * L^d := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.mul_le_mul_right _ h) (Nat.mul_le_mul hy hz))
  · calc
      _ = y * H * (t*x * (t*z)) * L^d := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.mul_le_mul_right _ h) (Nat.mul_le_mul hx hz))
  · calc
      _ = z * H * (t*x * (t*y)) * L^d := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.mul_le_mul_right _ h) (Nat.mul_le_mul hx hy))

private structure Grid (field : _root_.Application.Field F) (b L H s : Nat) where
  two : 2 ≤ b
  growth : 4 ≤ L
  positive : 1 ≤ H
  power : ∀ d, Budget field (b^d) (b^d) (b^d) (H * (b^d*b^d) * L^d)
  bottom : ∀ m k n, 0 < m → 0 < k → 0 < n → m ≤ s → k ≤ s → n ≤ s →
    (m < b ∨ k < b ∨ n < b) → Budget field m k n (4 * allowance b L H s 0)

private theorem fewBlocks {d : Nat} (hb : 0 < b)
    (small : m < b^d*b ∨ k < b^d*b ∨ n < b^d*b) :
    m/b^d ≤ b ∨ k/b^d ≤ b ∨ n/b^d ≤ b := by
  have aux : ∀ u, u < b^d*b → u/b^d ≤ b := by
    intro u h
    exact Nat.le_of_lt ((Nat.div_lt_iff_lt_mul (Nat.pow_pos hb)).2 (by rw [Nat.mul_comm]; exact h))
  exact small.imp (aux _) (Or.imp (aux _) (aux _))

-- Spend one allowance for each complete block along a short axis.
-- Each of the three remaining strips runs one level lower. The same
-- inner budget must suffice again at the next subdivision.
private def Grid.assemblePaid {s : Nat} (P : Grid field b L H s) (inner : Nat)
    (bottom : ∀ m k n, 0 < m → 0 < k → 0 < n → m ≤ s → k ≤ s → n ≤ s →
      (m < b ∨ k < b ∨ n < b) → Budget field m k n (allowance inner L H s 0))
    (step : b*L + 3*inner ≤ inner*L) (ip : 0 < inner)
    (d cap funds : Nat) (pos : 0 < funds)
    (room : cap*L + 3*inner ≤ funds*L) (base : 0 < d ∨ funds = inner)
    (m k n : Nat) (hm : m ≤ s) (hk : k ≤ s) (hn : n ≤ s)
    (small : m < b^d*b ∨ k < b^d*b ∨ n < b^d*b)
    (few : m/b^d ≤ cap ∨ k/b^d ≤ cap ∨ n/b^d ≤ cap) :
    Budget field m k n (allowance funds L H s d) := by
  have hb := P.two
  have hp := P.positive
  by_cases empty : m = 0 ∨ k = 0 ∨ n = 0
  · refine ⟨.empty empty, ?_⟩
    simp only [charge, price, Nat.zero_add]
    have one : 1 ≤ funds * H := Nat.mul_pos pos hp
    have pow : 1 ≤ L ^ d := Nat.pow_pos (by have := P.growth; omega)
    unfold allowance
    exact Nat.le_trans (Nat.mul_le_mul hm hn) (Nat.le_trans
      (Nat.le_mul_of_pos_left _ one) (Nat.le_mul_of_pos_right _ pow))
  cases d with
  | zero =>
    rw [base.resolve_left (Nat.lt_irrefl _)]
    exact bottom m k n (by omega) (by omega) (by omega) hm hk hn
      (by simpa only [Nat.pow_zero, Nat.one_mul] using small)
  | succ d =>
    let t := b^(d+1)
    have ht : 0 < t := Nat.pow_pos (by omega)
    have advance : allowance cap L H s (d+1) + 3 * allowance inner L H s d ≤
        allowance funds L H s (d+1) := by
      unfold allowance
      rw [Nat.pow_succ]
      calc
        _ = (cap*L+3*inner) * (H * (s*s) * L^d) := by rw [Nat.add_mul]; ac_rfl
        _ ≤ (funds*L) * (H * (s*s) * L^d) := Nat.mul_le_mul_right _ room
        _ = _ := by ac_rfl
    have bp : 0 < b := by omega
    by_cases thin : m < t ∨ k < t ∨ n < t
    · have smaller : m < b^d*b ∨ k < b^d*b ∨ n < b^d*b := by
        rw [← Nat.pow_succ]; exact thin
      exact (assemblePaid P inner bottom step ip d b inner ip step (.inr rfl)
        m k n hm hk hn smaller (fewBlocks bp smaller)).relax (by omega)
    have hm' := Nat.le_trans (Nat.mul_div_le m t) hm
    have hk' := Nat.le_trans (Nat.mul_div_le k t) hk
    have hn' := Nat.le_trans (Nat.mul_div_le n t) hn
    have r : ∀ u, u % t < b^d*b := by
      intro u; rw [← Nat.pow_succ]; exact Nat.mod_lt u ht
    have le : ∀ u, u ≤ s → u%t ≤ s := fun u h => Nat.le_trans (Nat.mod_le _ _) h
    let cube := P.power (d+1)
    let panel := cube.repeatInner (k/t) ((Nat.one_le_div_iff ht).2 (by omega))
    let grid := ((panel.repeatColumns (n/t) ((Nat.one_le_div_iff ht).2 (by omega))).repeatRows
      (m/t) ((Nat.one_le_div_iff ht).2 (by omega))).relax
      (grid_le few hm' hk' hn' (L := L) (H := H) (d+1))
    let panelEnd := assemblePaid P inner bottom step ip d b inner ip step (.inr rfl)
      (t*(m/t)) (k%t) (t*(n/t)) hm' (le k hk) hn' (.inr (.inl (r k)))
      (fewBlocks bp (.inr (.inl (r k))))
    let cols := assemblePaid P inner bottom step ip d b inner ip step (.inr rfl)
      (t*(m/t)) k (n%t) hm' hk (le n hn) (.inr (.inr (r n)))
      (fewBlocks bp (.inr (.inr (r n))))
    let rows := assemblePaid P inner bottom step ip d b inner ip step (.inr rfl) (m%t) k n (le m hm) hk hn (.inl (r m))
      (fewBlocks bp (.inl (r m)))
    let full := (grid.inner panelEnd).reindex rfl (Nat.div_add_mod k t) rfl
    let band := (full.columns cols).reindex rfl rfl (Nat.div_add_mod n t)
    exact ((band.rows rows).reindex (Nat.div_add_mod m t) rfl rfl).relax (by omega)
termination_by d

end Basis

private theorem bookAdd_eq (a b : Nat) : FiniteData.add a b = a + b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [FiniteData.add_succ, Nat.add_succ, ih]

private theorem bookMul_eq (a b : Nat) : FiniteData.mul a b = a * b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [FiniteData.mul_succ, Nat.mul_succ, bookAdd_eq, ih]

private theorem bookPow_eq (a b : Nat) : FiniteData.pow a b = a ^ b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [FiniteData.pow_succ, Nat.pow_succ, bookMul_eq, ih]

namespace ShortRecipe
open SquarePowerRates.UpperConstruction ScheduleData

-- Each new row reads its immediate predecessor. Only a midpoint needs
-- another index, the fixed left endpoint of the interval being halved.
private abbrev Move := CatalyticInduction.RowMove

private structure Row where
  x : Nat
  y : Nat
  num : Nat
  den : Nat
  move : Move

private def read (rs : Array Row) (i : Nat) : Row := rs.getD i ⟨0,0,0,0,.axis⟩

private def check (rs : Array Row) (i : Nat) : Bool :=
  let z := read rs i
  let b := read rs (i-1)
  decide (1 ≤ z.x ∧ 1 ≤ z.y ∧ 1 ≤ z.num ∧ 1 ≤ z.den) &&
    match z.move with
    | .axis => decide (z.num ≤ z.x*z.den)
    | .otherAxis => decide (z.num ≤ z.y*z.den)
    | .grow => decide (i-1 < i ∧ b.x ≤ z.x ∧ b.y ≤ z.y ∧ z.num*b.den ≤ b.num*z.den)
    | .swap => decide (i-1 < i ∧ z.x = b.y ∧ z.y = b.x ∧ z.num*b.den ≤ b.num*z.den)
    | .triple => decide (i-1 < i ∧ z.x = b.x ∧ z.y+1 = 3*b.y+z.x ∧ z.num*b.den ≤ 3*b.num*z.den)
    | .midpoint j =>
      let a := read rs j
      let d := z.y - a.y
      decide (j < i ∧ i-1 < i ∧ z.x = a.x ∧ z.x = b.x ∧
        1 ≤ d ∧ z.y = a.y+d ∧ b.y = z.y+d ∧
        2*z.num*a.den*b.den ≤ z.den*(a.num*b.den+b.num*a.den))

private def table (rs : Array Row) (s : Nat) (j : FiniteData.Fin (s+1)) : RecipeRow :=
  let r := read rs (FiniteData.finValue (s+1) j)
  ⟨r.x, r.y, r.num, r.den⟩

private theorem toRow (rs : Array Row) (s : Nat) (j : FiniteData.Fin (s+1))
    (ok : check rs (FiniteData.finValue (s+1) j) = true) :
    RecipeRowValid s (table rs s) j := by
  let i := FiniteData.finValue (s+1) j
  have earlier (k : Nat) (hk : k < i) :
      ∃ l : FiniteData.Fin (s+1), FiniteData.NatLT (FiniteData.finValue (s+1) l) i ∧
        FiniteData.finValue (s+1) l = k := by
    have hi : i < s+1 := NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ j)
    let h : FiniteData.NatLT k (s+1) := NaturalOrder.toBookLE _ _ (Nat.lt_trans hk hi)
    have readsK := FiniteData.finiteIndexFromStrictBound_value (s+1) k h
    refine ⟨FiniteData.finiteIndexFromStrictBound _ _ h, ?_, readsK⟩
    exact (congrArg (fun v => FiniteData.NatLT v i) readsK).mpr (NaturalOrder.toBookLE _ _ hk)
  unfold check at ok
  dsimp only at ok
  rw [Bool.and_eq_true, decide_eq_true_eq] at ok
  obtain ⟨⟨x,y,u,v⟩, step⟩ := ok
  refine ⟨NaturalOrder.toBookLE _ _ x, NaturalOrder.toBookLE _ _ y,
    NaturalOrder.toBookLE _ _ u, NaturalOrder.toBookLE _ _ v, ?_⟩
  cases h : (read rs (FiniteData.finValue (s+1) j)).move <;>
    rw [h] at step <;> simp only [decide_eq_true_eq] at step
  · refine Or.inl (Or.inl ?_)
    simp only [table, bookMul_eq]
    exact NaturalOrder.toBookLE _ _ step
  · refine Or.inl (Or.inr ?_)
    simp only [table, bookMul_eq]
    exact NaturalOrder.toBookLE _ _ step
  · obtain ⟨l,hl,el⟩ := earlier _ step.1
    refine Or.inr (Or.inl ⟨l,hl,?_⟩)
    simp only [table, el, bookMul_eq]
    exact ⟨NaturalOrder.toBookLE _ _ step.2.1, NaturalOrder.toBookLE _ _ step.2.2.1,
      NaturalOrder.toBookLE _ _ step.2.2.2⟩
  · obtain ⟨l,hl,el⟩ := earlier _ step.1
    refine Or.inr (Or.inr (Or.inl ⟨l,hl,?_⟩))
    simp only [table, el, bookMul_eq]
    exact ⟨step.2.1,step.2.2.1,NaturalOrder.toBookLE _ _ step.2.2.2⟩
  · obtain ⟨l,hl,el⟩ := earlier _ step.1
    refine Or.inr (Or.inr (Or.inr (Or.inr ⟨l,hl,?_⟩)))
    simp only [table, el, bookMul_eq, bookAdd_eq]
    exact ⟨step.2.1,step.2.2.1,NaturalOrder.toBookLE _ _ step.2.2.2⟩
  · obtain ⟨ha,hb,xa,xb,hd,ya,yb,pay⟩ := step
    obtain ⟨l,hl,el⟩ := earlier _ ha
    obtain ⟨r,hr,er⟩ := earlier _ hb
    refine Or.inr (Or.inr (Or.inr (Or.inl ⟨l,hl,r,hr,?_⟩)))
    simp only [table, el, er, bookMul_eq, bookAdd_eq]
    exact ⟨xa,xb,⟨_, NaturalOrder.toBookLE _ _ hd, ya, yb⟩, NaturalOrder.toBookLE _ _ pay⟩

-- Keep the untouched endpoint throughout each bisection. After j halvings
-- the rate is (2^j+2)/2^j times the input rate. Recording that fraction
-- directly avoids multiplying together the intermediate denominators.
private def interval (rs : Array Row) (depth : Nat) : Array Row := Id.run do
  let left := rs.size-1
  let a := read rs left
  let mut out := rs.push ⟨a.x, 3*a.y+a.x-1, 3*a.num, a.den, .triple⟩
  let mut scale := 1
  let mut gap := 2*a.y+a.x-1
  for _ in [:depth] do
    gap := gap/2
    scale := 2*scale
    out := out.push ⟨a.x, a.y+gap, (scale+2)*a.num, scale*a.den, .midpoint left⟩
  return out

-- Only the gap 2y+x-1 must be divisible by the subdivision scale.
-- Grow x by the least admissible residue, leaving the other axis alone.
private def alignedAxis (x y scale : Nat) :=
  x + (scale + 1 - (2*y+x)%scale)%scale

private def midpointRows (n x depth intervals : Nat) : Array Row := Id.run do
  let scale := 2^depth
  let mut rows : Array Row := #[⟨n,n,n,1,.axis⟩, ⟨x,1,x,1,.axis⟩]
  for i in [:intervals] do
    let a := read rows (rows.size-1)
    let z := alignedAxis a.x a.y scale
    if z != a.x then rows := rows.push ⟨z,a.y,a.num,a.den,.grow⟩
    rows := interval rows depth
    if i+1 < intervals then
      let b := read rows (rows.size-1)
      rows := rows.push ⟨b.y,b.x,b.num,b.den,.swap⟩
  return rows

-- If both axes are congruent to h and 3h = 1 mod t, then the gap
-- 2y+x-1 is divisible by t. Restore that congruence after transposing.
private def build (n : Nat) : Array Row := Id.run do
  let width := n*2^n
  let depth := max 2 ((n.log2-2)/2)
  let t := 2^depth
  let h := (if t%3 = 1 then 2*t+1 else t+1)/3
  let align := fun z => z + (h+t-z%t)%t
  let u := align n
  let mut rs : Array Row := #[⟨n,n,n,1,.axis⟩, ⟨u,u,u,1,.axis⟩]
  for _ in [:n*t] do
    let a := read rs (rs.size-1)
    let y := a.y + (2*a.y+a.x-1)/t
    if width < y then break
    rs := interval rs depth
    let b := read rs (rs.size-1)
    let z := align b.y
    if width < z then break
    rs := rs.push ⟨b.y,b.x,b.num,b.den,.swap⟩
    if z != b.y then rs := rs.push ⟨z,b.x,b.num,b.den,.grow⟩
  return rs

-- Start on the second axis. The first swap supplies the same
-- two-coordinate separation budget as every subsequent swap.
private def triples (n x k : Nat) : Array Row := Id.run do
  let mut rs : Array Row := #[⟨n,n,n,1,.axis⟩, ⟨1,x,x,1,.otherAxis⟩, ⟨x,1,x,1,.swap⟩]
  for i in [:k] do
    rs := interval rs 0
    if i+1 < k then
      let b := read rs (rs.size-1)
      rs := rs.push ⟨b.y,b.x,b.num,b.den,.swap⟩
  return rs

private def select (path : Array Row) (order : PolynomialGrowth.DoublingOrder)
    (big : FiniteData.NatLE 16 order.1) :
    Σ' s : Nat, Σ' rows : FiniteData.Array RecipeRow (s+1), RecipeRowsValidAtOrder order s rows := by
  let n := order.1
  -- RecipeRowsValidAtOrder asks for a square endpoint. This last
  -- witness certifies the recipe only. The fold stops at the last
  -- row of path, so it never applies this growth restriction.
  let terminal := read path (path.size-1)
  let rs := path.push ⟨n*2^n,n*2^n,terminal.num,terminal.den,.grow⟩
  let s := rs.size-1
  let first := read rs 0
  let last := read rs s
  let width := n*2^n
  -- The path is a search heuristic. Require both the individual row
  -- witnesses and the full terminal inequality before accepting the path.
  by_cases ok : first.x = n ∧ first.y = n ∧ first.num = n ∧ first.den = 1 ∧
      last.x = width ∧ last.y = width ∧ n^3*2^(4*n)*last.den^3 ≤ 8*last.num^3 ∧
      ∀ i : Fin (s+1), check rs i.val = true
  · obtain ⟨x,y,u,v,a,b,pay,all⟩ := ok
    refine ⟨s,table rs s,?_,x,y,u,v,?_⟩
    · intro j
      exact toRow rs s j (all ⟨FiniteData.finValue _ j,
        NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ j)⟩)
    · simp only [table, CatalyticInduction.terminalPositionValue,
        PolynomialGrowth.orderWidth, bookMul_eq, bookPow_eq]
      exact ⟨a,b,NaturalOrder.toBookLE _ _ pay⟩
  · exact doublingRecipeDataAtOrder order big

end ShortRecipe

-- The boundary recursion charges a factor L at each complete level.
-- An upper bound on L^(4p) suffices because the last level is restricted.
structure Seed (field : _root_.Application.Field F) (p : Nat) where
  b : Nat
  rank : Nat
  L : Nat
  data : ProgramConstruction.MatrixRankDecomposition F
    (_root_.Application.toBookField field).1 b b b rank
  large : 256 ≤ b
  growth : 4 ≤ L
  paid : rank + 1 ≤ b*b*L
  rate : L ^ (4*p) ≤ b ^ (p+1)

namespace Seed
variable {p : Nat}

private def published (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) : Seed field p := by
  let h := NaturalOrder.toBookLE _ _ hp
  let c := @rdpc.MatrixMultiplicationExponent.Application.squareCompiledRankCertificate F
    (_root_.Application.toBookField field) p h
  let b := FiniteData.pow c.1 (FiniteData.mul 8 p)
  let L := c.1 ^ (2*p+2)
  have two : 2 ≤ c.1 := NaturalOrder.fromBookLE _ _ c.2.2.1
  have be : b = c.1 ^ (8*p) := by simp only [b, bookPow_eq, bookMul_eq]
  refine ⟨b, c.2.1, L, c.2.2.2.1, ?_, ?_, ?_, ?_⟩
  · rw [be]
    exact Nat.le_trans (Nat.pow_le_pow_left two 8)
      (Nat.pow_le_pow_right (Nat.lt_of_lt_of_le (by decide : 0 < 2) two) (by omega : 8 ≤ 8*p))
  · exact Nat.le_trans (Nat.pow_le_pow_left two 2)
      (Nat.pow_le_pow_right (Nat.lt_of_lt_of_le (by decide : 0 < 2) two) (by omega : 2 ≤ 2*p+2))
  · have hr := NaturalOrder.fromBookLE _ _
      (PolynomialGrowth.integerSquareCostMajorantData p c.1 c.2.1 h c.2.2.1 c.2.2.2.2).2.2.1
    change c.2.1 + 1 ≤ FiniteData.pow c.1 (FiniteData.mul (FiniteData.add (FiniteData.mul 9 p) 1) 2) at hr
    simp only [bookPow_eq, bookMul_eq, bookAdd_eq] at hr
    unfold L
    rw [be, ← Nat.pow_add, ← Nat.pow_add, show 8*p + 8*p + (2*p+2) = (9*p+1)*2 by omega]
    exact hr
  · apply Nat.le_of_eq
    unfold L
    rw [be, ← Nat.pow_mul, ← Nat.pow_mul]
    congr 1
    rw [show 2*p+2 = 2*(p+1) by omega, show 8*p = 2*(4*p) by omega]
    ac_rfl

-- Raising the requested cost inequality to the eighth power leaves seven
-- side powers after paying for the leading term and coefficient descent.
-- Split them between the seed width and the linear interpolation reserve.
private def rounds (p B r a k v : Nat) := min a (max (34*p) (k*r/(v*B)+1))

private theorem roundsBounds {p B n r a k v e : Nat} (hp : 1 ≤ p) (hn : 72*p ≤ n)
    (hb : 16*n ≤ B) (sq : B ≤ a^2) (paid : 8*n*r ≤ 42*B*a)
    (price : e*k ≤ 8*n) (split : e*v = 42) :
    let x := rounds p B r a k v
    1 ≤ x ∧ x ≤ a ∧ 16*(72*p) ≤ x^2 ∧ k*r ≤ v*B*x := by
  have big : 16*(72*p) ≤ (34*p)^2 := by
    rw [Nat.mul_pow, Nat.pow_two p]
    have h := Nat.le_mul_of_pos_right p hp
    omega
  have enough : k*r ≤ v*B*a := by
    apply Nat.le_of_mul_le_mul_left _ (show 0 < e by
      apply Nat.pos_of_ne_zero; intro h
      rw [h, Nat.zero_mul] at split
      contradiction)
    rw [← Nat.mul_assoc, ← Nat.mul_assoc e, ← Nat.mul_assoc e, split]
    exact Nat.le_trans (Nat.mul_le_mul_right r price) paid
  have hv : 0 < v := Nat.pos_of_ne_zero (by intro h; rw [h, Nat.mul_zero] at split; contradiction)
  have hB : 0 < v*B := Nat.mul_pos hv (by omega)
  dsimp only [rounds]
  rw [Nat.min_def]
  split
  · exact ⟨Nat.pos_of_ne_zero (by intro e; subst a; simp at sq; omega), Nat.le_refl _, by omega, enough⟩
  · rename_i h
    refine ⟨by omega, by omega, Nat.le_trans big (Nat.pow_le_pow_left (Nat.le_max_left _ _) _), ?_⟩
    apply Nat.le_trans _ (Nat.mul_le_mul_left _ (Nat.le_max_right _ _))
    rw [Nat.mul_add, Nat.mul_one]
    have e := Nat.mod_add_div (k*r) (v*B)
    have l := Nat.mod_lt (k*r) (by omega : 0 < v*B)
    omega

private theorem rootLE {x y k : Nat} (hk : 0 < k) (h : x^k ≤ y^k) : x ≤ y :=
  Nat.le_of_not_lt fun bad => Nat.not_lt_of_le h (Nat.pow_lt_pow_left bad (by omega))

private theorem blockGrowth {B t n r a : Nat} (hn : 1 ≤ n) (ha : 1 ≤ a)
    (growth : 2^(n*(8*(B*a^2+r*a))) ≤ (t^(a^2))^3) : 2^B ≤ t := by
  apply rootLE (k := a^2*3) (Nat.mul_pos (Nat.pow_pos ha) (by decide))
  rw [← Nat.pow_mul t] at growth
  refine Nat.le_trans ?_ growth
  rw [← Nat.pow_mul, ← Nat.mul_assoc]
  apply Nat.pow_le_pow_right (by decide)
  have h := Nat.le_mul_of_pos_left (8*(B*a^2+r*a)) hn
  omega

-- Remove the positive reserve term from the reference rank before taking
-- the a²-th root. This isolates a bound independent of the repetition count.
private theorem referenceRate {p B a r t w : Nat} (ha : 1 ≤ a) (hB : 0 < B)
    (gap : (w^(6*(B*a^2+r*a)))^(8*p*4) < (t^(a^2))^(8*p*9+1)) :
    (w^(6*B))^(4*p*8) ≤ t^(72*p+1) := by
  have hw : 0 < w ∨ w = 0 := by omega
  have base : (w^(6*B))^(4*p*8) ≤ t^(72*p+1) := by
    apply rootLE (k := a^2) (Nat.pow_pos ha)
    rw [Nat.pow_right_comm, Nat.pow_right_comm t, ← Nat.pow_mul w, Nat.mul_assoc 6,
      show 4*p*8 = 8*p*4 by omega, show 72*p+1 = 8*p*9+1 by omega]
    apply Nat.le_trans _ (Nat.le_of_lt gap)
    apply Nat.pow_le_pow_left
    rcases hw with hw | hw
    · exact Nat.pow_le_pow_right hw (by omega)
    · subst w
      rw [Nat.zero_pow ((Nat.mul_pos (by decide : 0 < 6) (Nat.mul_pos hB (Nat.pow_pos ha : 0 < a^2))))]
      exact Nat.zero_le _
  exact base

private theorem payRank {p B x r t w k v : Nat} (hB : 0 < B)
    (ht : 0 < t) (paid : k*r ≤ v*B*x) (budget : 72*p+7 = k+v)
    (base : (w^(6*B))^(4*p*8) ≤ t^k) :
    (w^(6*(B*x^2+r*x)))^(4*p*8) ≤ (t^(x^2))^(72*p+7) := by
  apply rootLE hB
  have h := Nat.pow_le_pow_left base (B*x^2+r*x)
  rw [Nat.pow_right_comm _ (4*p*8), ← Nat.pow_mul w, Nat.mul_assoc 6,
    Nat.mul_comm B (B*x^2+r*x), ← Nat.mul_assoc 6, Nat.pow_mul w _ B, Nat.pow_right_comm _ B (4*p*8)] at h
  refine Nat.le_trans h ?_
  rw [← Nat.pow_mul, ← Nat.pow_mul t _ (72*p+7), ← Nat.pow_mul]
  apply Nat.pow_le_pow_right ht
  have use := Nat.mul_le_mul_right x paid
  rw [Nat.mul_assoc k, Nat.mul_assoc (v*B), ← Nat.pow_two] at use
  rw [Nat.mul_add, show x^2*(72*p+7)*B = k*(B*x^2) + v*B*x^2 by
    rw [budget, Nat.mul_add, Nat.add_mul]
    congr 1 <;> ac_rfl]
  exact Nat.add_le_add_left use _

private theorem layerRate {p B n r a t w d k v e : Nat} (hp : 1 ≤ p) (hn : 72*p ≤ n)
    (hb : 16*n ≤ B) (sq : B ≤ a^2) (paid : 8*n*r ≤ 42*B*a)
    (degree : d ≤ 2^(16*B))
    (base : 2^B ≤ t) (rate : (w^(6*B))^(4*p*8) ≤ t^k)
    (price : e*k ≤ 8*n) (split : e*v = 42) (budget : 72*p+7 = k+v) :
    let x := rounds p B r a k v
    let b := t^(x^2)
    let R := w^(6*(B*x^2+r*x))
    2^((16*(72*p))^2) ≤ b ∧ (5*(R*(d*d)))^(4*p) ≤ b^(9*p+1) ∧
      b ≤ t^(a^2) ∧ R ≤ w^(6*(B*a^2+r*a)) := by
  let x := rounds p B r a k v
  let b := t^(x^2)
  let R := w^(6*(B*x^2+r*x))
  have h := roundsBounds hp hn hb sq paid price split
  have hx : 1 ≤ x := h.1
  have within : x ≤ a := h.2.1
  have floor : 16*(72*p) ≤ x^2 := h.2.2.1
  have pos : 0 < t := Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) base
  have side : 2^(B*(16*(72*p))) ≤ b := by
    rw [Nat.pow_mul]
    exact Nat.le_trans (Nat.pow_le_pow_left base _) (Nat.pow_le_pow_right pos floor)
  refine ⟨Nat.le_trans (Nat.pow_le_pow_right (by decide) ?_) side, ?_,
    Nat.pow_le_pow_right pos (Nat.pow_le_pow_left within 2), ?_⟩
  · rw [Nat.pow_two]
    exact Nat.mul_le_mul_right _ (by omega)
  · have unit : 5 ≤ 2^(3*B) :=
      Nat.le_trans (by decide : 5 ≤ 2^3) (Nat.pow_le_pow_right (by decide) (by omega))
    have cost : 5*(d*d) ≤ 2^(35*B) := by
      refine Nat.le_trans (Nat.mul_le_mul unit (Nat.mul_le_mul degree degree)) ?_
      rw [← Nat.pow_add, ← Nat.pow_add, show 3*B+(16*B+16*B) = 35*B by omega]
      exact Nat.le_refl _
    have reserve : (5*(d*d))^(4*p*8) ≤ b := by
      refine Nat.le_trans (Nat.pow_le_pow_left cost _) (Nat.le_trans ?_ side)
      rw [← Nat.pow_mul, show 35*B*(4*p*8) = B*(1120*p) by
        rw [show 1120 = 35*4*8 by decide]; ac_rfl]
      exact Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left _ (by omega))
    have raw : R^(4*p*8) ≤ b^(72*p+7) := payRank (by omega) pos h.2.2.2 budget rate
    have both := Nat.mul_le_mul raw reserve
    rw [← Nat.pow_succ, show (72*p+7).succ = (9*p+1)*8 by omega, Nat.pow_mul b (9*p+1) 8,
      ← Nat.mul_pow, show R*(5*(d*d)) = 5*(R*(d*d)) by ac_rfl, Nat.pow_mul] at both
    exact rootLE (by decide : 0 < 8) both
  · by_cases hw : w = 0
    · subst w
      change 0^(6*(B*x^2+r*x)) ≤ _
      have posB : 0 < B*x^2 := Nat.mul_pos (by omega) (Nat.pow_pos hx)
      rw [Nat.zero_pow (show 0 < 6*(B*x^2+r*x) by omega)]
      exact Nat.zero_le _
    exact Nat.pow_le_pow_right (by omega) (Nat.mul_le_mul_left _
      (Nat.add_le_add (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left within 2))
        (Nat.mul_le_mul_left _ within)))

private theorem referenceFloor {n C b : Nat} (growth : 2^(n*(8*C)) ≤ b^3) :
    2^(2*n*C) ≤ b := by
  apply rootLE (k := 3) (by decide)
  rw [← Nat.pow_mul, show 2*n*C*3 = n*(6*C) by rw [show 6 = 2*3 by decide]; ac_rfl]
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide)
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by decide : 6 ≤ 8)))) growth

private theorem directBoundary {p b r : Nat} (hb : 0 < b) (area : b*b ≤ r)
    (cost : (5*r)^(4*p) ≤ b^(9*p+1)) :
    r+1 ≤ b*b*(4 + r/(b*b)) ∧ (4 + r/(b*b))^(4*p) ≤ b^(p+1) := by
  have pos := Nat.mul_pos hb hb
  have div := Nat.mod_add_div r (b*b)
  have rem := Nat.mod_lt r pos
  constructor
  · rw [Nat.mul_add]; omega
  · apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos pos : 0 < (b*b)^(4*p))
    rw [← Nat.mul_pow, show (b*b)^(4*p) = b^(2*(4*p)) by rw [Nat.pow_mul b 2, Nat.pow_two],
        ← Nat.pow_add, show 2*(4*p)+(p+1) = 9*p+1 by omega]
    apply Nat.le_trans _ cost
    apply Nat.pow_le_pow_left
    rw [Nat.mul_add]; omega

private def packed (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :=
  @rdpc.MatrixMultiplicationExponent.Application.directCompilerSeed F
    (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)

private theorem referenceBounds (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    let c := packed field p hp
    let b := c.1
    let R := c.2.1
    let d := c.2.2.1
    let old := published field p hp
    R^(8*p*4) < b^(8*p*9+1) ∧ b < old.b ∧ R*(d*d) ≤ old.rank := by
  let h := NaturalOrder.toBookLE _ _ hp
  let c := packed field p hp
  let b := c.1
  let R := c.2.1
  let d := c.2.2.1
  let shorter := @rdpc.MatrixMultiplicationExponent.Application.compilerOneStrideSeedAtPrecision F
    (_root_.Application.toBookField field) p h
  have delta := @rdpc.MatrixMultiplicationExponent.Application.compilerOneStrideImprovesSealedGeometry F
    (_root_.Application.toBookField field) p h
  obtain ⟨B, hB, _, hb, hg, base, rank⟩ :=
    @rdpc.MatrixMultiplicationExponent.Application.directCompilerBounds F
      (_root_.Application.toBookField field) p h
  have floor : 16*(72*p) ≤ B := by
    have x : FiniteData.mul 16 (FiniteData.mul 72 p) ≤ B := NaturalOrder.fromBookLE _ _ hB
    simpa only [bookMul_eq] using x
  have side : 2^(B^2) ≤ b := by
    have x : FiniteData.pow 2 (FiniteData.pow B 2) ≤ b := NaturalOrder.fromBookLE _ _ hb
    simpa only [bookPow_eq] using x
  have gap : R^(8*p*4) < b^(8*p*9+1) := by
    have x : FiniteData.pow R (FiniteData.mul (FiniteData.mul 8 p) 4) <
        FiniteData.pow b (FiniteData.add (FiniteData.mul (FiniteData.mul 8 p) 9) 1) :=
      NaturalOrder.fromBookLE _ _ hg
    simpa only [bookAdd_eq, bookMul_eq, bookPow_eq] using x
  have bs : B ≤ B^2 := by rw [Nat.pow_two]; exact Nat.le_mul_of_pos_right _ (by omega)
  have baseFloor : 16*(72*1) ≤ B := Nat.le_trans
    (Nat.mul_le_mul_left 16 (Nat.mul_le_mul_left 72 hp)) floor
  have eight : 8 ≤ B^2 := Nat.le_trans (Nat.le_trans (by decide : 8 ≤ 16*(72*1)) baseFloor) bs
  have large : 256 ≤ b := Nat.le_trans (by decide : 256 ≤ 2^8)
    (Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) eight) side)
  refine ⟨gap, ?_, ?_⟩
  · have better : shorter.1 < (published field p hp).b := NaturalOrder.fromBookLE _ _ delta.1
    refine Nat.lt_trans ?_ better
    change shorter.1 = FiniteData.pow b (FiniteData.mul 4 p) at base
    rw [base, bookPow_eq, bookMul_eq]
    have square : b < b^2 := by
      rw [Nat.pow_two]
      exact Nat.lt_of_le_of_lt (Nat.le_of_eq (Nat.mul_one b).symm)
        (Nat.mul_lt_mul_of_pos_left (Nat.lt_of_lt_of_le (by decide : 1 < 256) large) (Nat.lt_of_lt_of_le (by decide : 0 < 256) large))
    exact Nat.lt_of_lt_of_le square (Nat.pow_le_pow_right (Nat.lt_of_lt_of_le (by decide : 0 < 256) large) (by omega : 2 ≤ 4*p))
  · have better : shorter.2.1 ≤ (published field p hp).rank := NaturalOrder.fromBookLE _ _ delta.2
    refine Nat.le_trans ?_ better
    change shorter.2.1 = FiniteData.mul (FiniteData.pow R (FiniteData.mul 4 p))
      (FiniteData.mul d d) at rank
    rw [rank, bookMul_eq, bookMul_eq, bookPow_eq, bookMul_eq]
    apply Nat.mul_le_mul_right
    exact Nat.le_pow (by omega)

-- Leave the rows over the coefficient ring so a caller can restrict them
-- before descent. The rank charge includes both coordinates of the basis.
-- A frame describes the actual packed rows. Its raw rank is kept separate
-- from the proof of the uniform radix. A restriction need only fit inside
-- that radix's rank budget, even when the full rate needs many repetitions.
open RankComplexity.RingBasisDescent in
private structure Frame (field : _root_.Application.Field F) where
  b : Nat
  raw : Unit → Nat
  degree : Nat
  -- Ground-field rows already have the charged rank. Only extension
  -- rows require basis indices and a descent after cropping.
  rows : Unit → Sum
    (ProgramConstruction.MatrixRankDecomposition F (_root_.Application.toBookField field).1
      b b b (raw () * (degree*degree)))
    (Σ' K : Type, Σ' ring : ScalarAlgebra.CommRing K,
    Σ' embed : ScalarAlgebra.RingHom F K (_root_.Application.toBookField field).1 ring,
    Σ' _project : NormalizedRetraction F K (_root_.Application.toBookField field).1 ring embed,
    Σ' _basis : CoordinateFrame F K (_root_.Application.toBookField field).1 ring embed degree,
      ProgramConstruction.MatrixRankDecomposition K ring b b b (raw ()))

private def Frame.rank (f : Frame field) := f.raw () * (f.degree*f.degree)

private structure Layer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) (required : Nat)
    extends Frame field where
  restrict : Nat → Option (Frame field)
  size : 2^required ≤ b
  cost : (5*((raw ())*(degree*degree)))^(4*p) ≤ b^(9*p+1)
  improves : (b < (published field p hp).b ∧
      (raw ())*(degree*degree) ≤ (published field p hp).rank) ∨
    (raw ())*(degree*degree) < (published field p hp).b

-- Compare the exact prices, including the reserve and basis descent.
-- The reference layer has no restriction and never forces its raw rank here.
private def fit {hp : 1 ≤ p} {required : Nat} (l : Layer field p hp required)
    (side : Nat) (h : side ≤ l.b) :
    {f : Frame field // side ≤ f.b ∧ f.rank ≤ l.toFrame.rank} := by
  let full := fun _ : Unit => (⟨l.toFrame, h, Nat.le_refl _⟩ :
    {f : Frame field // side ≤ f.b ∧ f.rank ≤ l.toFrame.rank})
  match l.restrict side with
  | none => exact full ()
  | some f =>
    by_cases ok : side ≤ f.b ∧ f.rank ≤ l.toFrame.rank
    · exact ⟨f,ok⟩
    · exact full ()

private def referenceLayer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (within : required ≤ (16*(72*p))^2) : Layer field p hp required := by
  let base := _root_.Application.toBookField field
  let h := NaturalOrder.toBookLE _ _ hp
  let c := @rdpc.MatrixMultiplicationExponent.Application.directCompilerSeed F base p h
  let family := @rdpc.MatrixMultiplicationExponent.Application.compilerPowerFamily F base p h
  let n := family.1
  let B := family.2.1
  let t := family.2.2.1
  let w := family.2.2.2.1
  let a := family.2.2.2.2.1
  let r := family.2.2.2.2.2.1
  let d := family.2.2.2.2.2.2.1
  let x := rounds p B r a (72*p+1) 6
  obtain ⟨ho, hf, ha, hs, hc, hd, hg, es, er, ed⟩ := family.2.2.2.2.2.2.2.2
  have hn : 72*p ≤ n := by
    have u := NaturalOrder.fromBookLE _ _ ho
    simp only [bookMul_eq] at u
    exact u
  have hb : 16*n ≤ B := by
    have u := NaturalOrder.fromBookLE _ _ hf
    simp only [bookMul_eq] at u
    exact u
  have square : B ≤ a^2 := by
    have u := NaturalOrder.fromBookLE _ _ hs
    simp only [bookPow_eq] at u
    exact u
  have paid : 8*n*r ≤ 42*B*a := by
    have u := NaturalOrder.fromBookLE _ _ hc
    simp only [bookMul_eq, bookAdd_eq] at u
    exact u
  have degree : d ≤ 2^(16*B) := by
    have u := NaturalOrder.fromBookLE _ _ hd
    simp only [bookMul_eq, bookPow_eq, bookAdd_eq] at u
    exact u
  have growth : 2^(n*(8*(B*a^2+r*a))) ≤ (t^(a^2))^3 := by
    have u := NaturalOrder.fromBookLE _ _ hg
    simp only [bookMul_eq, bookPow_eq, bookAdd_eq] at u
    exact u
  have side : t^(a^2) = c.1 := by simpa only [bookPow_eq] using es
  have rank : w^(6*(B*a^2+r*a)) = c.2.1 := by
    simpa only [bookMul_eq, bookPow_eq, bookAdd_eq] using er
  have ref := referenceBounds field p hp
  have gap : (w^(6*(B*a^2+r*a)))^(8*p*4) < (t^(a^2))^(8*p*9+1) := by
    rw [side, rank]
    exact ref.1
  have positive : 1 ≤ a := NaturalOrder.fromBookLE _ _ ha
  have nPos : 1 ≤ n := Nat.le_trans (by omega : 1 ≤ 72*p) hn
  have bPos : 0 < B := Nat.lt_of_lt_of_le (Nat.mul_pos (by decide : 0 < 16) nPos) hb
  have base := blockGrowth nPos positive growth
  have rate := referenceRate positive bPos gap
  have cap : 7*(72*p+1) ≤ 8*n := by omega
  have price := layerRate hp hn hb square paid degree base rate cap (by decide : 7*6 = 42) (by omega)
  have valid := roundsBounds hp hn hb square paid cap (by decide : 7*6 = 42)
  refine ⟨⟨t^(x^2), fun _ => w^(6*(B*x^2+r*x)), d, fun _ => .inr ?_⟩, fun _ => none, Nat.le_trans (Nat.pow_le_pow_right (by decide) within) price.1, price.2.1, Or.inl ⟨?_, ?_⟩⟩
  · have rows := family.2.2.2.2.2.2.2.1 x (NaturalOrder.toBookLE _ _ valid.1)
      (NaturalOrder.toBookLE _ _ valid.2.1)
    refine ⟨rows.1, rows.2.1, rows.2.2.1, rows.2.2.2.1, rows.2.2.2.2.1, ?_⟩
    have data := rows.2.2.2.2.2
    simp only [bookMul_eq, bookPow_eq, bookAdd_eq] at data
    exact data
  · exact Nat.lt_of_le_of_lt price.2.2.1 (side.symm ▸ ref.2.1)
  · refine Nat.le_trans (Nat.mul_le_mul_right (d*d) price.2.2.2) ?_
    rw [rank, show d = c.2.2.1 from ed]
    exact ref.2.2

-- This lower bound on the published side needs only counts. In particular,
-- comparing certificates never evaluates a terminal power or a rank.
private def referenceBits (p : Nat) (hp : 1 ≤ p) : Nat :=
  let recipe := SquarePowerRates.UpperConstruction.doublingRecipeData p
    (NaturalOrder.toBookLE _ _ hp)
  2 * PolynomialGrowth.doublingSeedParameter p *
    SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies p recipe.1

-- The reference uses B ≥ 16n and at least B copies of a block of size B.
-- Try this floor first so a small candidate never builds the reference path.
private def referenceMinimum (p : Nat) : Nat :=
  let n := PolynomialGrowth.doublingSeedParameter p
  2*n*(16*n*(16*n))

private def fitsReference (p : Nat) (hp : 1 ≤ p) (cost : Nat) : Bool :=
  if cost ≤ referenceMinimum p then true else decide (cost ≤ referenceBits p hp)

open SquarePowerRates.UpperConstruction ScheduleData in
private theorem fitsReference_sound {p cost : Nat} {hp : 1 ≤ p}
    (fits : fitsReference p hp cost = true) : cost ≤ referenceBits p hp := by
  unfold fitsReference at fits
  split at fits
  · rename_i small
    let order := PolynomialGrowth.certificateOrder p
    let s := (doublingRecipeData p (NaturalOrder.toBookLE _ _ hp)).1
    have block := NaturalOrder.fromBookLE _ _ (compilerBlockBoundsAtOrder order s).2.1
    have square := NaturalOrder.fromBookLE _ _ (interpolationPowerBoundsAtOrder order s).2.2.2
    simp only [bookMul_eq, bookAdd_eq] at block
    simp only [bookPow_eq] at square
    refine Nat.le_trans small (Nat.mul_le_mul_left _ ?_)
    change 16*order.1*(16*order.1) ≤ interpolationCopies p s
    unfold interpolationCopies
    simp only [bookAdd_eq, bookMul_eq, bookPow_eq]
    exact Nat.le_trans (Nat.mul_le_mul block (Nat.le_trans block square)) (Nat.le_add_right _ _)
  · exact of_decide_eq_true fits

private theorem referenceSide (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    2^(referenceBits p hp) < (published field p hp).b := by
  let family := @rdpc.MatrixMultiplicationExponent.Application.compilerPowerFamily F
    (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)
  obtain ⟨_, _, _, _, _, _, hg, es, _, _⟩ := family.2.2.2.2.2.2.2.2
  let t := family.2.2.1
  let a := family.2.2.2.2.1
  let recipe := SquarePowerRates.UpperConstruction.doublingRecipeData p
    (NaturalOrder.toBookLE _ _ hp)
  let C := SquarePowerRates.UpperConstruction.ScheduleData.interpolationCopies p recipe.1
  have size : 2^(family.1*(8*C)) ≤ (t^(a^2))^3 := by
    have g : FiniteData.pow 2 (FiniteData.mul family.1 (FiniteData.mul 8 C)) ≤
        FiniteData.pow (FiniteData.pow t (FiniteData.pow a 2)) 3 :=
      NaturalOrder.fromBookLE _ _ hg
    simpa only [bookPow_eq, bookMul_eq] using g
  have side : t^(a^2) = (packed field p hp).1 := by
    simp only [bookPow_eq] at es
    exact es
  exact Nat.lt_of_le_of_lt (referenceFloor size) (side.symm ▸ (referenceBounds field p hp).2.1)

-- Bound the interpolation grid, catalyst and rank by powers of two. All
-- comparisons below use exponents even when the rank itself is too large.
private def bits (n : Nat) := n.log2 + 1

private theorem fitsBits (n : Nat) : n ≤ 2^bits n :=
  Nat.le_of_lt Nat.lt_log2_self

private theorem enoughDiagonal {u v z n s samples a c : Nat}
    (room : (bits samples + 6*s*u)*v + (bits a + bits c*3)*u ≤ n*6*z) :
    (samples * (64^s)^u)^v * (a*c^3)^u ≤ (2^(n*6))^z := by
  have catalyst := Nat.mul_le_mul (fitsBits a) (Nat.pow_le_pow_left (fitsBits c) 3)
  have block := Nat.mul_le_mul (fitsBits samples)
    (Nat.le_refl (((2^6)^s)^u))
  refine Nat.le_trans (Nat.mul_le_mul (Nat.pow_le_pow_left block v)
    (Nat.pow_le_pow_left catalyst u)) ?_
  simp only [← Nat.pow_mul, ← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) room

-- Price sixteen copies together so rounding the width costs at most
-- one bit per group. The extension degree is already available.
private def copyBits (w : Nat) := bits (w^(6*16))

private def rankBits (group degree copies : Nat) := (group*copies+15)/16 + degree

private theorem fitsRank (w d copies : Nat) :
    w^(6*copies)*(d*d) ≤ 2^rankBits (copyBits w) (bits (d*d)) copies := by
  unfold rankBits
  rw [Nat.pow_add]
  refine Nat.mul_le_mul ?_ (fitsBits _)
  apply (Nat.pow_le_pow_iff_left (by decide : 16 ≠ 0)).mp
  rw [← Nat.pow_mul, ← Nat.pow_mul,
    show 6*copies*16 = 6*16*copies by omega, Nat.pow_mul w]
  have h : (w^(6*16))^copies ≤ (2^copyBits w)^copies :=
    Nat.pow_le_pow_left (fitsBits _) _
  rw [← Nat.pow_mul 2] at h
  exact Nat.le_trans h (Nat.pow_le_pow_right (by decide) (by omega))

-- Take a binary bound on the actual rank through exactly the same
-- rate comparison, including the five copies needed at the boundary.
private theorem payLayer {p r rank t total required : Nat} (pos : t ≠ 0)
    (bound : rank ≤ 2^r) (size : required ≤ t.log2*total)
    (rate : (3+r)*(4*p) ≤ t.log2*total*(9*p+1)) :
    2^required ≤ t^total ∧ (5*rank)^(4*p) ≤ (t^total)^(9*p+1) := by
  have base := Nat.pow_le_pow_left (Nat.log2_self_le pos) total
  rw [← Nat.pow_mul] at base
  refine ⟨Nat.le_trans (Nat.pow_le_pow_right (by decide) size) base, ?_⟩
  refine Nat.le_trans (Nat.pow_le_pow_left
    (Nat.mul_le_mul (by decide : 5 ≤ 2^3) bound) _) ?_
  apply Nat.le_trans _ (Nat.pow_le_pow_left base _)
  rw [← Nat.pow_add, ← Nat.pow_mul, ← Nat.pow_mul]
  exact Nat.pow_le_pow_right (by decide) rate

-- Use the entire output power for the last comparison. This rounds
-- the side down only once across all inner repetitions and charges
-- the bit length of 5^(4p) once across the whole inequality.
private theorem wholeLayer {p b rank r : Nat} (positive : b ≠ 0) (bound : rank ≤ 2^r)
    (rate : bits (5^(4*p)) + r*(4*p) ≤ b.log2*(9*p+1)) :
    (5*rank)^(4*p) ≤ b^(9*p+1) := by
  rw [Nat.mul_pow]
  refine Nat.le_trans (Nat.mul_le_mul (fitsBits _) (Nat.pow_le_pow_left bound _)) ?_
  rw [← Nat.pow_mul, ← Nat.pow_add]
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide) rate)
    (by rw [Nat.pow_mul]; exact Nat.pow_le_pow_left (Nat.log2_self_le positive) _)

private theorem fitsLayer {p w d t copies total required : Nat} (pos : t ≠ 0)
    (size : required ≤ t.log2*total)
    (rate : (3+rankBits (copyBits w) (bits (d*d)) copies)*(4*p) ≤ t.log2*total*(9*p+1)) :
    2^required ≤ t^total ∧
      (5*(w^(6*copies)*(d*d)))^(4*p) ≤ (t^total)^(9*p+1) :=
  payLayer pos (fitsRank w d copies) size rate

private def ceilRatio (a b : Nat) := (a+b-1)/b

-- For fixed v the price inequality is linear in u. Solve it in that
-- direction since a shared diagonal often needs just one or two blocks.
-- Check both integers around the continuous minimum and the original
-- balanced shape. priceRecipe checks the exact integer inequalities.
private def blockShape (p n B s A H terminalBits group degree size : Nat) : Nat × Nat := Id.run do
  let unit := 4*p*group
  let capacity := n*6
  let margin := capacity*(16*terminalBits*(9*p+1) - unit*B) - unit*(6*s)
  let fixed := capacity*(4*p*(16*(3+degree)+15)) + unit*(capacity-1)
  let u := min B (max 1 (ceilRatio (2*unit*A) margin))
  let v := max (ceilRatio (unit*H*u+fixed) (margin*u-unit*A)) (ceilRatio size (terminalBits*u))
  let price := fun i j => B*(i*j) + ceilRatio ((A+6*s*i)*j+H*i) capacity
  let mut best := (u,v)
  let center := ceilRatio (2*unit*H) margin
  for j in [center-1:center+1] do
    if margin*j ≤ unit*H then continue
    let i := max (ceilRatio (unit*A*j+fixed) (margin*j-unit*H)) (ceilRatio size (terminalBits*j))
    if i ≤ B && (margin*best.1 ≤ unit*A || price i j < price best.1 best.2) then
      best := (i,j)
  return best

-- The continuous estimate rounds several costs up independently.
-- Test the neighbouring repetition counts with the actual sample
-- product, including the integer ceiling on the diagonal charge.
private def priceBlock (p n B s H L group required : Nat)
    (degree sampleBits : Nat → Nat) : Nat × Nat :=
  let (u,v) := blockShape p n B s (sampleBits B) H L group (degree B) required
  let rec descend (fuel i : Nat) :=
    match fuel with
    | 0 => i
    | fuel+1 =>
      let j := i-1
      let z := ceilRatio ((sampleBits j+6*s*j)*v+H*j) (n*6)
      if 1 ≤ j ∧ required ≤ L*(j*v) ∧
          (3+rankBits group (degree j) (B*(j*v)+z))*(4*p) ≤ L*(j*v)*(9*p+1)
      then descend fuel j else i
  (descend u u, v)

-- Estimate the bit length of a power from the leading bits. Only
-- the search uses this estimate. The certificate recomputes all powers.
private def powerBits (x exponent : Nat) : Nat :=
  let shift := x.log2 - 20
  shift*exponent + bits ((x >>> shift)^exponent)

-- Share one sieve across the block search. All prime factors of a
-- balanced word count are at most the block size.
private def trialDivisors (limit : Nat) : Array Nat := Id.run do
  let mut composite := Array.replicate (limit+1) false
  let mut primes := #[]
  for d in [2:limit+1] do
    if composite[d]! then continue
    primes := primes.push d
    for k in [d:limit/d+1] do
      composite := composite.set! (d*k) true
  return primes

-- The factor list is built in reverse order, so balancing consumes
-- the larger factors first. Keep the product invariant in both passes.
private def balanceWords : (ds : List Nat) → (x y : Nat) →
    {q : Nat × Nat // q.1*q.2 = x*y*ds.prod}
  | [], x, y => ⟨(x,y),by simp⟩
  | d::ds, x, y => by
    by_cases left : x ≤ y
    · let z := balanceWords ds (x*d) y
      exact ⟨z.val,by rw [z.property,List.prod_cons]; ac_rfl⟩
    · let z := balanceWords ds x (y*d)
      exact ⟨z.val,by rw [z.property,List.prod_cons]; ac_rfl⟩

private def wordRectangle (primes : Array Nat) (words : Nat) :
    {q : Nat × Nat // q.1*q.2 = words} := Id.run do
  let mut state : {s : Nat × List Nat // s.1*s.2.prod = words} := ⟨(words,[]),by simp⟩
  for d in primes do
    if state.val.1 ≤ 1 then break
    for _ in [:bits state.val.1] do
      let r := state.val.1
      if h : r % d = 0 then
        have exactFactor : r/d*d = r := by
          have div := Nat.mod_add_div r d
          rw [h,Nat.zero_add,Nat.mul_comm] at div
          exact div
        state := ⟨(r/d,d::state.val.2),by
          change r/d * (d::state.val.2).prod = words
          rw [List.prod_cons,← Nat.mul_assoc,exactFactor]
          exact state.property⟩
      else break
  let z := balanceWords state.val.2 state.val.1 1
  return ⟨z.val,by rw [z.property,Nat.mul_one]; exact state.property⟩

private def wordCoordinates (primes : Array Nat) (words : Nat) : Σ' _ : Nat, Nat :=
  let q := (wordRectangle primes words).val
  ⟨q.1-1,q.2-1⟩

private def separationDegree (last : Nat) :=
  6*(last^2 + (2*last+1)*(last+1))

-- Keep the proposed grid with the repetition count that priced it.
-- Increasing that count would require a larger interpolation grid.
private structure GridPlan where
  limit : Nat
  rounds : Nat
  blocks : Nat

-- Only the positions of the middle sector need separate labels.
-- When floor(B/3) increases, the binomial recurrence divides by
-- that new count. Otherwise it divides by the number of outer slots.
private def refineBlock (p w x k seed required : Nat) : Nat × GridPlan × Nat := Id.run do
  let group := copyBits w
  let n := w.log2
  let s := 2*k+1
  let mut groups := 1
  let mut best : Nat × GridPlan := (seed,⟨0,0,0⟩)
  let mut price := 0
  let primes := trialDivisors (seed*4/3+1)
  for B in [1:seed*4/3+2] do
    let middle := B/3
    let outer := B-middle
    groups := groups*B / (if B%3 = 0 then middle else outer)
    if B < max (max 64 n) (seed*3/4) then continue
    let gain := groups * 2^outer
    let L := powerBits x (2*B) + powerBits gain (2*k) - 2
    let H := bits (groups^6) + 3
    let split := wordCoordinates primes groups
    let D := min (separationDegree (groups-1))
      (separationDegree split.1 + separationDegree split.2)
    let sampleBits := fun i => powerBits (1+6*B*i) k + powerBits (1+D*i) k - 1
    let high := max (6*B) D
    let degree := fun i =>
      let m := max (w-1) (i*high)
      bits ((m*(m+1)/2+2)^2)
    let (u,v) := priceBlock p n B s H L group required degree sampleBits
    let z := ceilRatio ((sampleBits u+6*s*u)*v+H*u) (n*6)
    let cost := rankBits group (degree u) (B*(u*v)+z)
    if 1 ≤ u ∧ u ≤ B ∧ required ≤ L*(u*v) ∧
        (3+cost)*(4*p) ≤ L*(u*v)*(9*p+1) ∧ (price = 0 ∨ cost < price) then
      best := (B,⟨u*high,u,v⟩)
      price := cost
  return (best.1,best.2,price)

-- The central weighted class has gain of order 3^B / sqrt(B).
-- Its binomial label count loses another 2^outer. Use these bit
-- estimates only to rank paths before refining the winning block.
private def triplePrice (p n k logRate B group required : Nat) : Option Nat := do
  let s := 2*k+1
  let L := 2*logRate*B/n - k*bits B
  let labelBits := bits (3^n)*B/n - (B-B/3) - bits B/2
  let H := 6*labelBits + 4
  let high := bits (36*B)+labelBits
  let degree := 4 * max (n+1) high
  let A := (bits (6*B*B+1)+high)*k
  let (u,v) := blockShape p n B s A H L group degree required
  let z := ceilRatio ((A+6*s*u)*v+H*u) (n*6)
  let cost := rankBits group degree (B*(u*v)+z)
  guard ((3+cost)*(4*p) ≤ L*(u*v)*(9*p+1))
  return cost

-- The search and its lower bound use the same transition, terminal tests
-- and price. Here r is the growth rate for the path.
private theorem powerIndexLE {a b : Nat} (q : 2^a ≤ 2^b) : a ≤ b := by
  apply Nat.le_of_not_gt
  intro e
  have hinc : ∀ i j : Nat, i < j → 2^i < 2^j := by
    intro i j ij
    apply Nat.lt_of_lt_of_le _ (Nat.pow_le_pow_right (by decide : 0 < 2) ij)
    rw [Nat.pow_succ]
    have pos : 0 < 2^i := Nat.pow_pos (by decide)
    omega
  exact Nat.not_le_of_lt (hinc _ _ e) q

namespace Tripling

public abbrev lastStart : Nat := 4

public structure State where
  a : Nat
  b : Nat
  r : Nat

@[inline] public def initial (x : Nat) : State := ⟨x,1,x⟩

@[inline] public def next (s : State) : State := ⟨s.a+3*s.b-1,s.a,s.r*3⟩

public def run (s : State) : Nat → State
  | 0 => s
  | k+1 => next (run s k)

@[inline] public def width (s : State) := s.a+s.b-1

public abbrev fits (s : State) (n : Nat) := s.a ≤ n*2^n
public abbrev fastEnough (s : State) (n : Nat) := n^3*2^(4*n) ≤ 8*s.r^3

@[inline] public def quote (s : State) (p k required : Nat) : Nat → Option Nat :=
  let w := width s
  let group := copyBits w
  let logRate := (s.r^w.log2).log2
  fun B => triplePrice p w.log2 k logRate B group required

end Tripling

-- Price a path before constructing its tensors. At depth j the two
-- endpoint weights are proportional to 2^j and 2^j+4. Push the active
-- multiplicity down to the tripling row and remember each exact split.
-- The Pascal recurrence is used only to prove the bound. Evaluate
-- a single entry by exact successive quotients.
private def pascalCount : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | a+1, b+1 => pascalCount a (b+1) + pascalCount (a+1) b

private theorem pascal_ratio (a b : Nat) :
    pascalCount (a+1) b * (a+1) = pascalCount a b * (b+a+1) := by
  induction a generalizing b with
  | zero =>
    induction b with
    | zero => simp [pascalCount]
    | succ b ih =>
      simp only [pascalCount,Nat.one_mul,Nat.add_zero] at *
      omega
  | succ a ih =>
    induction b with
    | zero => simp [pascalCount]
    | succ b prev =>
      rw [pascalCount, Nat.add_mul, prev]
      have h : pascalCount (a+1) (b+1) * (b+1) = pascalCount (a+1) b * (b+a+2) := by
        have eq := ih (b+1)
        rw [show b+1+a+1 = (a+1)+(b+1) by omega, Nat.mul_add _ (a+1) (b+1)] at eq
        rw [pascalCount, Nat.add_mul] at eq
        rw [pascalCount, Nat.add_mul, show b+a+2 = (a+1)+(b+1) by omega,
          Nat.mul_add (pascalCount (a+1) b) (a+1) (b+1)]
        omega
      rw [show b+1+(a+1)+1 = (a+2)+(b+1) by omega, Nat.mul_add _ (a+2), h,
        show b+(a+1)+1 = b+a+2 by omega]

private def wordLoop (b : Nat) : Nat → Nat → Nat → Nat
  | 0, _, count => count
  | a+1, i, count => wordLoop b a (i+1) (count*(b+i+1)/(i+1))

private def wordBinomial (b a : Nat) := wordLoop b a 0 1

private theorem word_exact (b a : Nat) : wordBinomial b a = pascalCount a b := by
  have loop : ∀ n i, wordLoop b n i (pascalCount i b) = pascalCount (i+n) b := by
    intro n
    induction n with
    | zero => intro i; rfl
    | succ n ih =>
      intro i
      rw [wordLoop,← pascal_ratio,Nat.mul_div_cancel _ (Nat.succ_pos _), ih,
        show i+1+n = i+(n+1) by omega]
  have eq := loop a 0
  rw [pascalCount, Nat.zero_add] at eq
  exact eq

private theorem weightedWords (a b x y : Nat) :
    wordBinomial b a * x^a * y^b ≤ (x+y)^(a+b) := by
  rw [word_exact]
  induction a generalizing b with
  | zero =>
    simp only [pascalCount,Nat.pow_zero,Nat.one_mul,Nat.zero_add]
    exact Nat.pow_le_pow_left (Nat.le_add_left _ _) _
  | succ a ih =>
    induction b with
    | zero =>
      simp only [pascalCount,Nat.pow_zero,Nat.one_mul,Nat.mul_one,Nat.add_zero]
      exact Nat.pow_le_pow_left (Nat.le_add_right _ _) _
    | succ b prev =>
      have h := Nat.add_le_add (Nat.mul_le_mul_right x (ih (b+1)))
        (Nat.mul_le_mul_right y prev)
      rw [show a+1+b = a+(b+1) by omega,← Nat.mul_add, ← Nat.pow_succ] at h
      rw [pascalCount,show a+1+(b+1) = a+(b+1)+1 by omega]
      refine Nat.le_trans (Nat.le_of_eq ?_) h
      simp only [Nat.pow_succ,Nat.add_mul]
      ac_rfl

-- A class with multiplicities a,b retains only its own weighted
-- term of the binomial expansion. Measure lost bits in units of 1/32.
private def term (a b x y : Nat) := wordBinomial b a * x^a * y^b

private def loss (a b x y : Nat) :=
  (((x+y)^(a+b))^32 / (term a b x y)^32).log2

private theorem loss_le (a b x y : Nat) :
    2^loss a b x y * (term a b x y)^32 ≤ ((x+y)^(a+b))^32 := by
  let q := (term a b x y)^32
  by_cases z : q = 0
  · change 2^_ * q ≤ _
    rw [z,Nat.mul_zero]
    exact Nat.zero_le _
  have pos := Nat.pos_of_ne_zero z
  apply (Nat.le_div_iff_mul_le pos).1
  exact Nat.log2_self_le (Nat.ne_of_gt ((Nat.one_le_div_iff pos).2
    (Nat.pow_le_pow_left (weightedWords a b x y) 32)))

private theorem pascal_symm (a b : Nat) : pascalCount a b = pascalCount b a := by
  induction a generalizing b with
  | zero => cases b <;> simp [pascalCount]
  | succ a ih =>
    induction b with
    | zero => simp [pascalCount]
    | succ b prev =>
      rw [pascalCount, pascalCount.eq_3 b a, ih, prev, Nat.add_comm]

private theorem term_pos (a b x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    0 < term a b x y := by
  have h : 0 < pascalCount a b := by
    induction a generalizing b with
    | zero => simp [pascalCount]
    | succ a ih =>
      cases b with
      | zero => simp [pascalCount]
      | succ b =>
        rw [pascalCount]
        exact Nat.lt_of_lt_of_le (ih _) (Nat.le_add_right _ _)
  unfold term
  rw [word_exact]
  exact Nat.mul_pos (Nat.mul_pos h (Nat.pow_pos hx)) (Nat.pow_pos hy)

private theorem loss_left (a b x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (h : (a+b+1)*x ≤ (a+1)*(x+y)) :
    loss a b x y ≤ loss (a+1) b x y := by
  have grow : term (a+1) b x y ≤ term a b x y * (x+y) := by
    unfold term
    rw [word_exact, word_exact, Nat.pow_succ]
    apply Nat.le_of_mul_le_mul_right _ (show 0 < a+1 from Nat.succ_pos a)
    calc
      _ = (pascalCount (a+1) b*(a+1)) * x^a * y^b * x := by ac_rfl
      _ = pascalCount a b*x^a*y^b*((a+b+1)*x) := by
        rw [pascal_ratio, Nat.add_comm b a]; ac_rfl
      _ ≤ _ := Nat.le_trans (Nat.mul_le_mul_left _ h) (Nat.le_of_eq (by ac_rfl))
  have pos : 0 < (term (a+1) b x y)^32 := Nat.pow_pos (term_pos _ _ _ _ hx hy)
  have inc : 2^loss a b x y ≤ ((x+y)^(a+1+b))^32 / (term (a+1) b x y)^32 := by
    apply (Nat.le_div_iff_mul_le pos).2
    refine Nat.le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left grow 32)) ?_
    rw [show a+1+b = a+b+1 by omega,Nat.pow_succ _ (a+b),Nat.mul_pow,Nat.mul_pow,← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (loss_le _ _ _ _)
  exact (Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le
    (Nat.pow_pos (by decide : 0 < 2)) inc))).2 inc

private theorem loss_symm (a b x y : Nat) : loss a b x y = loss b a y x := by
  unfold loss term
  rw [Nat.add_comm x y, Nat.add_comm a b,word_exact,word_exact,pascal_symm a b,
    Nat.mul_right_comm (pascalCount b a)]

-- The chosen multiplicity is a mode. Increasing the mass increments
-- one coordinate, and the exact adjacent quotient bounds its growth
-- by x+y. Hence the fraction retained cannot increase.
private theorem loss_step {m i j x y : Nat} (hx : 0 < x) (hy : 0 < y)
    (small : i ≤ m) (step : i ≤ j ∧ j ≤ i+1)
    (mode : i*(x+y) ≤ (m+1)*x ∧ (m+1)*x ≤ (i+1)*(x+y)) :
    loss i (m-i) x y ≤ loss j (m+1-j) x y := by
  by_cases same : i = j
  · subst j
    rw [loss_symm i,loss_symm i,show m+1-i = m-i+1 by omega]
    apply loss_left _ _ _ _ hy hx
    have h := mode.1
    rw [Nat.mul_add] at h
    rw [show m-i+i+1 = m+1 by omega, Nat.add_comm y x, show m-i+1 = m+1-i by omega,
      Nat.sub_mul, Nat.mul_add, Nat.mul_add i]
    omega
  · rw [show j = i+1 by omega, show m+1-(i+1) = m-i by omega]
    apply loss_left _ _ _ _ hx hy
    rw [show i+(m-i)+1 = m+1 by omega]
    exact mode.2

private def splitAtMass (d B : Nat) :=
  let t := 2^(d+1)
  (B+1)*t/(2*t+4)

private def intervalLoss : Nat → Nat → Nat
  | 0, B => loss (B/3) (B-B/3) 1 2
  | d+1, B =>
    let t := 2^(d+1)
    let l := splitAtMass d B
    loss l (B-l) t (t+4) + intervalLoss d (B-l)

private theorem split_increment (d B : Nat) :
    splitAtMass d B ≤ splitAtMass d (B+1) ∧ splitAtMass d (B+1) ≤ splitAtMass d B+1 := by
    let t := 2^(d+1)
    let i := splitAtMass d B
    let j := splitAtMass d (B+1)
    have hx : 0 < t := Nat.pow_pos (by decide)
    have hy : 0 < t+4 := by omega
    have den : 0 < 2*t+4 := by omega
    have hi : (B+1)*t < (i+1)*(2*t+4) :=
      (Nat.div_lt_iff_lt_mul den).1 (Nat.lt_succ_self i)
    refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right t (Nat.le_succ _)),
      Nat.le_of_lt_succ ((Nat.div_lt_iff_lt_mul den).2 ?_)⟩
    change (B+1+1)*t < (i+1+1)*(2*t+4)
    rw [Nat.succ_mul (B+1), Nat.succ_mul (i+1)]
    omega

private theorem loss_next (d B : Nat) :
    intervalLoss d B ≤ intervalLoss d (B+1) := by
  induction d generalizing B with
  | zero =>
    simp only [intervalLoss]
    apply loss_step (by decide) (by decide)
    · omega
    · constructor <;> omega
    · constructor <;> omega
  | succ d ih =>
    let t := 2^(d+1)
    let i := splitAtMass d B
    let j := splitAtMass d (B+1)
    have hx : 0 < t := Nat.pow_pos (by decide)
    have hy : 0 < t+4 := by omega
    have den : 0 < 2*t+4 := by omega
    have small : i ≤ B := Nat.le_of_lt_succ ((Nat.div_lt_iff_lt_mul den).2
      (Nat.mul_lt_mul_of_pos_left (by omega : t < 2*t+4) (Nat.succ_pos B)))
    have hi : (B+1)*t < (i+1)*(2*t+4) :=
      (Nat.div_lt_iff_lt_mul den).1 (Nat.lt_succ_self i)
    have step := split_increment d B
    have mode : i*(t+(t+4)) ≤ (B+1)*t ∧ (B+1)*t ≤ (i+1)*(t+(t+4)) := by
      rw [show t+(t+4) = 2*t+4 by omega]
      exact ⟨Nat.div_mul_le_self _ _,Nat.le_of_lt hi⟩
    simp only [intervalLoss]
    refine Nat.add_le_add (loss_step hx hy small step mode) ?_
    change intervalLoss d (B-i) ≤ intervalLoss d (B+1-j)
    by_cases same : i = j
    · rw [show B+1-j = B-i+1 by omega]
      exact ih _
    · rw [show B+1-j = B-i by omega]
      exact Nat.le_refl _

private theorem loss_mono (d : Nat) {a b : Nat} (h : a ≤ b) :
    intervalLoss d a ≤ intervalLoss d b := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (loss_next _ _)

-- Squared label gains turn the thirty-seconds above into sixteenths
-- of a bit of side. Keep the common scale through all quotients.
private def retained (l x y : Nat) := x^16 * 2^l ≤ y^16

private theorem retained_scale {l x y : Nat} (h : retained l x y) (z : Nat) :
    retained l (x*z) (y*z) := by
  unfold retained at *
  rw [Nat.mul_pow,Nat.mul_pow,Nat.mul_right_comm]
  exact Nat.mul_le_mul_right _ h

private theorem retained_chain {l m x y z : Nat} (h : retained l x y)
    (k : retained m y z) : retained (m+l) x z := by
  unfold retained at *
  rw [Nat.add_comm m, Nat.pow_add,← Nat.mul_assoc]
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) k

private theorem retained_class (a b x y : Nat) :
    retained (loss a b x y) ((term a b x y)^2) (((x+y)^(a+b))^2) := by
  unfold retained
  rw [← Nat.pow_mul,← Nat.pow_mul, Nat.mul_comm _ (2^_)]
  exact loss_le _ _ _ _

-- Test a product of powers against the two enclosing powers of two
-- without expanding every product. The guard bits affect work only.
private structure BinaryBounds where
  low : Nat
  high : Nat
  shift : Nat

namespace BinaryBounds
private def covers (b : BinaryBounds) (n : Nat) :=
  b.low * 2^b.shift ≤ n ∧ n ≤ b.high * 2^b.shift

private def leading (n k : Nat) : BinaryBounds :=
  let s := n.log2 - (32 + bits k)
  let a := n >>> s
  ⟨a^k,(if s = 0 then a else a+1)^k,s*k⟩

private theorem leading_covers (n k : Nat) : (leading n k).covers (n^k) := by
  let s := n.log2 - (32 + bits k)
  let a := n >>> s
  have pos : 0 < 2^s := Nat.pow_pos (by decide)
  have lo : a*2^s ≤ n := by
    unfold a
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_mul_le_self _ _
  have hi : n ≤ (if s = 0 then a else a+1)*2^s := by
    unfold a
    rw [Nat.shiftRight_eq_div_pow]
    by_cases z : s = 0
    · simp [z]
    rw [ite_eq_right z]
    exact Nat.le_of_lt ((Nat.div_lt_iff_lt_mul pos).1 (Nat.lt_succ_self _))
  have l := Nat.pow_le_pow_left lo k
  have h := Nat.pow_le_pow_left hi k
  rw [Nat.mul_pow, ← Nat.pow_mul] at l h
  exact ⟨l,h⟩

private def times (a b : BinaryBounds) : BinaryBounds :=
  ⟨a.low*b.low,a.high*b.high,a.shift+b.shift⟩

private theorem product {a b : BinaryBounds} {m n : Nat}
    (h : a.covers m) (g : b.covers n) : (a.times b).covers (m*n) := by
  unfold covers times
  dsimp only
  rw [Nat.pow_add]
  exact ⟨Nat.le_trans (Nat.le_of_eq (by ac_rfl)) (Nat.mul_le_mul h.1 g.1),
    Nat.le_trans (Nat.mul_le_mul h.2 g.2) (Nat.le_of_eq (by ac_rfl))⟩

-- Enclose a right shift, including the discarded remainder at each
-- midpoint. Keep a bounded mantissa even across long interval chains.
private def reduce (b : BinaryBounds) (n : Nat) : BinaryBounds :=
  let d := max (b.high.log2-64) (n-b.shift)
  ⟨b.low >>> d,(b.high >>> d)+1,d+b.shift-n⟩

private theorem reduce_covers {b : BinaryBounds} {x : Nat} (h : b.covers x) (n : Nat) :
    (b.reduce n).covers (x >>> n) := by
  let d := max (b.high.log2-64) (n-b.shift)
  have e : d + b.shift - n + n = d+b.shift := by unfold d; omega
  have pd : 0 < 2^d := Nat.pow_pos (by decide)
  have pn : 0 < 2^n := Nat.pow_pos (by decide)
  change ((b.low >>> d)*2^(d+b.shift-n) ≤ x >>> n ∧
    x >>> n ≤ ((b.high >>> d)+1)*2^(d+b.shift-n))
  simp only [Nat.shiftRight_eq_div_pow]
  constructor
  · apply (Nat.le_div_iff_mul_le pn).2
    rw [Nat.mul_assoc,← Nat.pow_add,e,Nat.pow_add,← Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)) h.1
  · apply Nat.le_of_mul_le_mul_right _ pn
    rw [Nat.mul_assoc _ (2^(d+b.shift-n)),← Nat.pow_add,e,Nat.pow_add,← Nat.mul_assoc]
    refine Nat.le_trans (Nat.div_mul_le_self _ _) (Nat.le_trans h.2 ?_)
    exact Nat.mul_le_mul_right _ (Nat.le_of_lt
      ((Nat.div_lt_iff_lt_mul pd).1 (Nat.lt_succ_self _)))

private def width (b : BinaryBounds) (full : Unit → Nat) (h : b.covers (full ())) :
    {i : Nat // i = bits (full ())} := by
  if ok : 0 < b.low ∧ b.low.log2 = b.high.log2 then
    refine ⟨b.low.log2 + b.shift + 1,?_⟩
    have nz := Nat.ne_of_gt (Nat.lt_of_lt_of_le
      (Nat.mul_pos ok.1 (Nat.pow_pos (by decide : 0 < 2))) h.1)
    unfold bits
    apply congrArg Nat.succ
    apply Nat.le_antisymm
    · apply (Nat.le_log2 nz).2
      rw [Nat.pow_add]
      exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.log2_self_le (Nat.ne_of_gt ok.1))) h.1
    · have hi := Nat.lt_of_le_of_lt h.2 (Nat.mul_lt_mul_of_pos_right
        Nat.lt_log2_self (Nat.pow_pos (by decide : 0 < 2)))
      rw [← Nat.pow_add, Nat.add_right_comm, ← ok.2] at hi
      apply Nat.le_of_not_lt
      intro lt
      exact Nat.not_le_of_gt hi (Nat.le_trans (Nat.pow_le_pow_right (by decide) lt)
        (Nat.log2_self_le nz))
  else
    exact ⟨bits (full ()),rfl⟩
end BinaryBounds

private structure MidpointInterval (depth B : Nat) where
  copies : Nat
  labels : Nat
  splits : Array (Nat × Nat)
  step : Nat → Nat
  enclose : ∀ b : BinaryBounds, {c : BinaryBounds // ∀ s, b.covers s → c.covers (step s)}
  bound : ∀ s, retained (intervalLoss depth B)
    (step s * (2^depth)^(2*B)) (s*(2^depth+2)^(2*B))

-- Descend from the final midpoint to the triple. Unwind the actual
-- quotients in the opposite order. At each split the two endpoint
-- weights sum to twice the new midpoint weight.
private def intervalCounts : (depth B : Nat) → MidpointInterval depth B
  | 0, B => by
    let l := B/3
    let r := B-l
    have sum : l+r = B := by unfold r l; omega
    let w := wordBinomial r l
    let gain := (w*2^r)^2
    let g := BinaryBounds.leading gain 1
    refine ⟨B,w,#[],fun s => s*gain,fun b => ⟨(b.times g).reduce 0,?_⟩,?_⟩
    · intro s h
      have hg : g.covers gain := by simpa only [Nat.pow_one] using BinaryBounds.leading_covers gain 1
      simpa using BinaryBounds.reduce_covers (BinaryBounds.product h hg) 0
    intro s
    have h := retained_scale (retained_class l r 1 2) s
    unfold term at h
    rw [Nat.one_pow,Nat.mul_one,sum,← Nat.pow_mul,Nat.mul_comm B 2] at h
    simp only [Nat.pow_zero,Nat.one_pow,Nat.mul_one]
    rw [Nat.mul_comm s, Nat.mul_comm s]
    exact h
  | d+1, B => by
    let t := 2^(d+1)
    let l := (B+1)*t/(2*t+4)
    have small : l ≤ B := by
      apply Nat.le_of_lt_succ
      rw [Nat.div_lt_iff_lt_mul (by omega : 0 < 2*t+4)]
      exact Nat.mul_lt_mul_of_pos_left (by omega) (Nat.succ_pos _)
    let r := B-l
    have sum : l+r = B := by unfold r; omega
    let child := intervalCounts d r
    let w := wordBinomial r l
    let ww := w*w
    let g := BinaryBounds.leading ww 1
    refine ⟨child.copies,child.labels,child.splits.push (B,w),
      fun s => (child.step s*ww) >>> (2*B),
      fun b => ⟨((child.enclose b).val.times g).reduce (2*B),?_⟩,?_⟩
    · intro s h
      have hg : g.covers ww := by simpa only [Nat.pow_one] using BinaryBounds.leading_covers ww 1
      exact BinaryBounds.reduce_covers (BinaryBounds.product ((child.enclose _).property s h) hg) _
    intro s
    have hc : retained (intervalLoss d r) (child.step s*t^(2*r)) (s*(t+4)^(2*r)) := by
      have et : t = 2^d*2 := Nat.pow_succ _ _
      rw [show t+4 = (2^d+2)*2 by omega,et,Nat.mul_pow,Nat.mul_pow,
        ← Nat.mul_assoc,← Nat.mul_assoc]
      exact retained_scale (child.bound s) _
    have floor : ((child.step s*ww) >>> (2*B))*2^(2*B) ≤ child.step s*ww := by
      rw [Nat.shiftRight_eq_div_pow]
      exact Nat.div_mul_le_self _ _
    have hw := retained_scale (retained_class l r t (t+4)) s
    rw [sum,show t+(t+4) = 2*(t+2) by omega] at hw
    have ha := retained_scale hc (ww*t^(2*l))
    have e : s*(t+4)^(2*r)*(ww*t^(2*l)) = (term l r t (t+4))^2*s := by
      unfold ww w term
      rw [Nat.mul_comm 2 r,Nat.mul_comm 2 l,Nat.pow_mul,Nat.pow_mul]
      simp only [Nat.pow_two]
      ac_rfl
    rw [e] at ha
    have both := retained_chain ha hw
    rw [show child.step s*t^(2*r)*(ww*t^(2*l)) = child.step s*ww*t^(2*B) by
      rw [show 2*B = 2*l+2*r by omega,Nat.pow_add]; ac_rfl,
      show ((2*(t+2))^B)^2*s = s*(t+2)^(2*B)*2^(2*B) by
        rw [← Nat.pow_mul,Nat.mul_comm B 2,Nat.mul_pow]; ac_rfl] at both
    unfold retained at *
    apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (Nat.pow_pos (by decide : 0 < 2) (n := 2*B)) (n := 16))
    rw [Nat.mul_right_comm, ← Nat.mul_pow, ← Nat.mul_pow, Nat.mul_right_comm _ (t^(2*B))]
    exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left
      (Nat.mul_le_mul_right _ floor) _)) both

private def repeatInterval {depth B : Nat} (t : MidpointInterval depth B) :
    Nat → Nat → Nat
  | 0, s => s
  | k+1, s => repeatInterval t k (t.step s)

private def boundedRepeat {depth B : Nat} (t : MidpointInterval depth B) :
    (k : Nat) → (b : BinaryBounds) →
      {c : BinaryBounds // ∀ s, b.covers s → c.covers (repeatInterval t k s)}
  | 0,b => ⟨b,fun _ h => h⟩
  | k+1,b =>
    let next := t.enclose b
    let rest := boundedRepeat t k next.val
    ⟨rest.val,fun s h => rest.property (t.step s) (next.property s h)⟩

private def intervalLog {depth B : Nat} (t : MidpointInterval depth B) (k start : Nat) :
    {i : Nat // i = (repeatInterval t k start).log2} :=
  let b := boundedRepeat t k (BinaryBounds.leading start 1)
  let h := b.property start (by simpa only [Nat.pow_one] using BinaryBounds.leading_covers start 1)
  let w := b.val.width (fun _ => repeatInterval t k start) h
  ⟨w.val-1, by rw [w.property]; exact Nat.add_sub_cancel _ _⟩

private theorem repeated_gain {depth B : Nat} (t : MidpointInterval depth B) (k s : Nat) :
    retained (intervalLoss depth B*k) (repeatInterval t k s * ((2^depth)^(2*B))^k)
      (s*((2^depth+2)^(2*B))^k) := by
  induction k generalizing s with
  | zero => simp [repeatInterval,retained]
  | succ k ih =>
    rw [repeatInterval,Nat.pow_succ _ k,Nat.pow_succ _ k,← Nat.mul_assoc,
      Nat.mul_succ, Nat.add_comm]
    refine retained_chain (retained_scale (ih (t.step s)) _) ?_
    rw [Nat.mul_right_comm, ← Nat.mul_assoc s, Nat.mul_right_comm s]
    exact retained_scale (t.bound s) _

private def gainCeiling (depth x k : Nat) :=
  bits ((x*(2^depth+2)^k)^32) - 32*depth*k

private theorem height_ceiling {depth B : Nat} (t : MidpointInterval depth B) (x k : Nat)
    (pos : 0 < repeatInterval t k (x^(2*B))) :
    16*(repeatInterval t k (x^(2*B))).log2 + intervalLoss depth B*k ≤
      gainCeiling depth x k * B := by
  let side := repeatInterval t k (x^(2*B))
  let top := x*(2^depth+2)^k
  have h : retained (intervalLoss depth B*k) (2^(side.log2+depth*(2*B)*k)) (top^(2*B)) := by
    unfold top
    rw [Nat.pow_add,Nat.pow_mul 2 _ k,Nat.pow_mul 2 depth,Nat.mul_pow x,
      ← Nat.pow_mul (2^depth+2),Nat.mul_comm k (2*B), Nat.pow_mul _ (2*B) k]
    unfold retained
    exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left
      (Nat.mul_le_mul_right _ (Nat.log2_self_le (Nat.ne_of_gt pos))) _))
      (repeated_gain t k _)
  unfold retained at h
  have bound := Nat.le_trans h (show (top^(2*B))^16 ≤ (2^bits (top^32))^B by
    rw [← Nat.pow_mul, show 2*B*16 = 32*B by omega, Nat.pow_mul]
    exact Nat.pow_le_pow_left (Nat.le_of_lt Nat.lt_log2_self) _)
  rw [← Nat.pow_mul,← Nat.pow_add,← Nat.pow_mul] at bound
  have le := powerIndexLE bound
  change 16*side.log2 + _ ≤ (bits (top^32)-32*depth*k)*B
  rw [Nat.sub_mul]
  rw [Nat.add_mul, show depth*(2*B)*k*16 = 32*depth*k*B by
    rw [show 32 = 2*16 by rfl]; ac_rfl] at le
  omega

-- All intervals of the path carry the same mass. Only a genuine
-- transposition immediately before a triple lets the two coordinates
-- share its separation stage. A crop consumes that reserve.
private def intervalModes (depth x k : Nat) : {modes : List Bool // modes.length = k} := by
  let t := 2^depth
  let step := fun (state : Nat × Nat × List Bool) (_ : Nat) =>
    let (a,b,modes) := state
    let z := ShortRecipe.alignedAxis a b t
    (b+(2*b+z-1)/t,z,decide (modes ≠ [] ∧ z = a) :: modes)
  let result := (List.range k).foldl step (x,1,[])
  refine ⟨result.2.2.reverse,?_⟩
  have count : ∀ (l : List Nat) init,
      (l.foldl step init).2.2.length = init.2.2.length + l.length := by
    intro l
    induction l with
    | nil => intro init; rfl
    | cons i rest ih =>
      rintro ⟨a,b,modes⟩
      rw [List.foldl_cons, ih]
      simp only [step,List.length_cons]
      omega
  rw [List.length_reverse]
  unfold result
  rw [count,List.length_range]
  simp

-- Group equal intervals for pricing, retaining the product in the
-- order in which the stages would be charged as its specification.
private def intervalSamples (modes : List Bool) (common single joint : Nat) :
    {q : Nat // q = modes.foldr
      (fun paired rest => common * (if paired then joint else single) * rest) 1} := by
  refine ⟨common^modes.length * single^(modes.count false) * joint^(modes.count true), ?_⟩
  induction modes with
  | nil => simp
  | cons b bs ih =>
    rw [List.foldr_cons, ← ih]
    cases b <;> simp [Nat.pow_succ] <;> ac_rfl

private def intervalWidth (modes : List Bool) (common single joint : Nat) :
    {i : Nat // i = bits (intervalSamples modes common single joint).val} :=
  let b := ((BinaryBounds.leading common modes.length).times
    (BinaryBounds.leading single (modes.count false))).times
    (BinaryBounds.leading joint (modes.count true))
  b.width (fun _ => (intervalSamples modes common single joint).val)
    (BinaryBounds.product (BinaryBounds.product (BinaryBounds.leading_covers _ _)
      (BinaryBounds.leading_covers _ _)) (BinaryBounds.leading_covers _ _))

private structure MidpointCounts where
  diagonal : Nat
  catalyst : Nat
  side : Nat
  samples : Nat
  deriving DecidableEq

private def MidpointCounts.reserve (q : MidpointCounts) (s u v : Nat) :=
  (q.samples * (64^s)^u)^v * (q.diagonal*q.catalyst^3)^u

private def sampleFactors (m : Nat) (steps : List (Nat × Nat)) (u : Nat) :=
  steps.foldr (fun pair rest =>
    (1+6*pair.1*u)*(1+separationDegree (pair.2-1)*u)*rest) (1+6*m*u)

private theorem factors_mono (m : Nat) (steps : List (Nat × Nat)) {i j : Nat} (h : i ≤ j) :
    sampleFactors m steps i ≤ sampleFactors m steps j := by
  unfold sampleFactors
  induction steps with
  | nil => exact Nat.add_le_add_left (Nat.mul_le_mul_left _ h) _
  | cons pair rest ih =>
    exact Nat.mul_le_mul (Nat.mul_le_mul
      (Nat.add_le_add_left (Nat.mul_le_mul_left _ h) _)
      (Nat.add_le_add_left (Nat.mul_le_mul_left _ h) _)) ih

-- Doubling u adds at most the one-round charge to the sample bit
-- length. This gives a finite starting search even when u must exceed B.
private theorem stage_double (d u : Nat) :
    1+d*(2*u) ≤ (1+d*u)*(1+d*1) := by
  by_cases zero : d = 0
  · simp [zero]
  have h := Nat.mul_le_mul_left (d*u) (Nat.pos_of_ne_zero zero)
  rw [Nat.mul_one] at h
  rw [Nat.mul_one, Nat.mul_add, Nat.mul_one, Nat.add_mul 1, Nat.one_mul,
    Nat.mul_left_comm d 2 u]
  omega

private theorem factors_double (m : Nat) (steps : List (Nat × Nat)) (u : Nat) :
    sampleFactors m steps (2*u) ≤ sampleFactors m steps u * sampleFactors m steps 1 := by
  unfold sampleFactors
  induction steps with
  | nil => exact stage_double _ _
  | cons pair rest ih =>
    simp only [List.foldr_cons]
    refine Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul (stage_double _ _)
      (stage_double _ _)) ih) (Nat.le_of_eq ?_)
    ac_rfl

private theorem power_double {x y z : Nat} (h : x ≤ y*z) (k : Nat) :
    x^k ≤ y^k*z^k := by
  rw [← Nat.mul_pow]
  exact Nat.pow_le_pow_left h _

private theorem product_bits {x y z : Nat} (h : x ≤ y*z) :
    bits x ≤ bits y + bits z := by
  have bound : x < 2^(bits y + bits z) := by
    rw [Nat.pow_add]
    exact Nat.lt_of_le_of_lt h (Nat.mul_lt_mul_of_lt_of_lt Nat.lt_log2_self Nat.lt_log2_self)
  by_cases zero : x = 0
  · rw [zero]
    unfold bits
    have : Nat.log2 0 = 0 := rfl
    omega
  apply Nat.lt_of_not_ge
  intro e
  exact Nat.not_lt_of_ge (Nat.le_trans (Nat.pow_le_pow_right (by decide) e)
    (Nat.log2_self_le zero)) bound

-- In the multiplicative binomial recurrence each factor is at least
-- two for a ≤ b, and the first min(a,b/3) factors are at least four.
private theorem manyLabels (a b : Nat) (le : a ≤ b) :
    2^(a+min a (b/3)) ≤ wordBinomial b a := by
  rw [word_exact]
  induction a with
  | zero => simp [pascalCount]
  | succ a ih =>
    have prev := ih (by omega)
    apply Nat.le_of_mul_le_mul_right _ (Nat.succ_pos a)
    rw [pascal_ratio]
    by_cases early : a+1 ≤ b/3
    · rw [show a+1+min (a+1) (b/3) = a+min a (b/3)+2 by omega, Nat.pow_add,
        Nat.mul_assoc]
      exact Nat.mul_le_mul prev (by omega)
    · rw [show a+1+min (a+1) (b/3) = a+min a (b/3)+1 by omega, Nat.pow_succ,
        Nat.mul_assoc]
      exact Nat.mul_le_mul prev (by omega)

-- The last bisection assigns between a quarter and a half of the
-- mass to its left endpoint. Its own two stages already cost 2^B
-- samples at one round, including the integer loss in the split.
private theorem split_samples (d B : Nat) :
    let t := 2^(d+1)
    let a := (B+1)*t/(2*t+4)
    let w := wordBinomial (B-a) a
    2^B ≤ (1+6*B*1)*(1+separationDegree (w-1)*1) := by
  intro t a w
  have ht : 2 ≤ t := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.succ_pos d)
  have den : 0 < 2*t+4 := by omega
  have low : B/4 ≤ a := by
    apply (Nat.le_div_iff_mul_le den).2
    have h := Nat.mul_le_mul_left (B/4) (show 2*t+4 ≤ 4*t by omega)
    rw [← Nat.mul_assoc] at h
    exact Nat.le_trans h (Nat.mul_le_mul_right _ (Nat.le_trans
      (Nat.div_mul_le_self _ _) (Nat.le_succ _)))
  have high : a ≤ B-a := by
    have h : a*(2*t+4) ≤ (B+1)*t := (Nat.le_div_iff_mul_le den).1 (Nat.le_refl a)
    rw [Nat.mul_add, ← Nat.mul_assoc] at h
    by_cases zero : a = 0
    · omega
    have hh : a*2 < B+1 := by
      apply Nat.lt_of_not_ge
      intro rev
      have := Nat.mul_le_mul_right t rev
      omega
    omega
  by_cases small : B = 0
  · rw [small]; simp
  have h := manyLabels a (B-a) high
  have ww : 2^B ≤ 16*(w*w) := by
    refine Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2)
      (show B ≤ 4 + (a+min a ((B-a)/3))*2 by omega)) ?_
    rw [Nat.pow_add, Nat.pow_mul, Nat.pow_two]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul h h)
  let z := w-1
  have hz : w*w ≤ z^2+(2*z+1)*(z+1) := Nat.le_trans
    (Nat.mul_le_mul (by omega : w ≤ 2*z+1) (by omega : w ≤ z+1)) (Nat.le_add_left _ _)
  refine Nat.le_trans ww (Nat.le_trans (Nat.mul_le_mul_right _
    (show 16 ≤ (1+6*B*1)*6 by omega)) ?_)
  rw [Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ (by unfold separationDegree; unfold z at hz; omega)

private def splitMass (steps : List (Nat × Nat)) := (steps.map Prod.fst).sum

private theorem split_cost (d B : Nat) :
    let t := intervalCounts (d+1) B
    B ≤ splitMass t.splits.toList ∧ 2^B ≤ sampleFactors t.copies t.splits.toList 1 := by
  let scale := 2^(d+1)
  let a := (B+1)*scale/(2*scale+4)
  let child := intervalCounts d (B-a)
  let w := wordBinomial (B-a) a
  have h := split_samples d B
  change 2^B ≤ (1+6*B*1)*(1+separationDegree (w-1)*1) at h
  change B ≤ splitMass (child.splits.push (B,w)).toList ∧
    2^B ≤ sampleFactors child.copies (child.splits.push (B,w)).toList 1
  rw [Array.toList_push]
  refine ⟨by simp [splitMass],?_⟩
  generalize child.splits.toList = steps
  unfold sampleFactors
  induction steps with
  | nil => exact Nat.le_trans h (Nat.le_mul_of_pos_right _ (show 0 < 1+6*child.copies*1 by omega))
  | cons pair rest ih =>
    exact Nat.le_trans ih (Nat.le_mul_of_pos_left _
      (Nat.mul_pos (Nat.lt_of_lt_of_le (by decide : 0 < 1) (Nat.le_add_right _ _))
        (Nat.lt_of_lt_of_le (by decide : 0 < 1) (Nat.le_add_right _ _))))

private theorem positive_split (d B : Nat) (hd : 0 < d) :
    let t := intervalCounts d B
    B ≤ splitMass t.splits.toList ∧ 2^B ≤ sampleFactors t.copies t.splits.toList 1 := by
  cases d with
  | zero => omega
  | succ d => exact split_cost d B

-- At fixed depth both child multiplicities are nondecreasing in
-- the parent mass. Pascal's recurrence then compares their label sets.
private theorem word_le {a b c d : Nat} (h : a ≤ c) (k : b ≤ d) :
    wordBinomial b a ≤ wordBinomial d c := by
  have one : ∀ i j, pascalCount i j ≤ pascalCount (i+1) j := by
    intro i j
    cases j with
    | zero => cases i <;> simp [pascalCount]
    | succ j =>
      rw [pascalCount.eq_3]
      exact Nat.le_add_right _ _
  have many : ∀ {i j}, i ≤ j → ∀ l, pascalCount i l ≤ pascalCount j l := by
    intro i j ij l
    induction ij with
    | refl => exact Nat.le_refl _
    | step _ ih => exact Nat.le_trans ih (one _ _)
  rw [word_exact,word_exact]
  refine Nat.le_trans (many h b) ?_
  rw [pascal_symm c b, pascal_symm c d]
  exact many k c

private def splitWords (steps : List (Nat × Nat)) := (steps.map Prod.snd).prod

private theorem labels_le (depth : Nat) {a b : Nat} (ab : a ≤ b) :
    let l := intervalCounts depth a
    let r := intervalCounts depth b
    l.labels ≤ r.labels ∧ splitWords l.splits.toList ≤ splitWords r.splits.toList ∧
      splitMass l.splits.toList ≤ splitMass r.splits.toList := by
  induction depth generalizing a b with
  | zero =>
    simp only [intervalCounts]
    exact ⟨word_le (by omega) (by omega), Nat.le_refl _, Nat.le_refl _⟩
  | succ d ih =>
    have left : splitAtMass d a ≤ splitAtMass d b :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.succ_le_succ ab))
    have right : a-splitAtMass d a ≤ b-splitAtMass d b := by
      clear left
      induction ab with
      | refl => exact Nat.le_refl _
      | @step y _ prev =>
        have step := split_increment d y
        change a-splitAtMass d a ≤ y+1-splitAtMass d (y+1)
        omega
    obtain ⟨lab,words,mass⟩ := ih right
    simp only [intervalCounts,Array.toList_push]
    refine ⟨lab,?_,?_⟩
    · simp only [splitWords,List.map_append,List.prod_append,List.map_cons,List.map_nil,
        List.prod_cons,List.prod_nil,Nat.mul_one]
      exact Nat.mul_le_mul words (word_le left right)
    · simp only [splitMass,List.map_append,List.sum_append,List.map_cons,List.map_nil,
        List.sum_cons,List.sum_nil,Nat.add_zero]
      exact Nat.add_le_add mass ab

private theorem label_square (w : Nat) :
    w*w ≤ 1+separationDegree (w-1)*1 := by
  let z := w-1
  have h : w*w ≤ (2*z+1)*(z+1) := Nat.mul_le_mul (by omega) (by omega)
  unfold separationDegree
  unfold z at h
  omega

private theorem factor_labels (m : Nat) (steps : List (Nat × Nat)) :
    splitWords steps * splitWords steps ≤ sampleFactors m steps 1 := by
  unfold splitWords sampleFactors
  induction steps with
  | nil => simp
  | cons p steps ih =>
    simp only [List.map_cons,List.prod_cons,List.foldr_cons]
    rw [Nat.mul_mul_mul_comm]
    exact Nat.mul_le_mul (Nat.le_trans (label_square _) (Nat.le_mul_of_pos_left _
      (Nat.lt_of_lt_of_le Nat.zero_lt_one (Nat.le_add_right _ _)))) ih

-- Even when a transposition allows a split, both coordinates
-- together must separate every label. This estimate survives the
-- minimum with the single-coordinate price.
private theorem paired_floor (primes : Array Nat) (w : Nat) :
    let c := wordCoordinates primes w
    w ≤ 1 + min (separationDegree (w-1))
      (separationDegree c.1 + separationDegree c.2) * 1 := by
  let q := wordRectangle primes w
  let x := q.val.1
  let y := q.val.2
  have square : ∀ z, z*z ≤ separationDegree (z-1) := by
    intro z
    have h : z*z ≤ (2*(z-1)+1)*(z-1+1) := Nat.mul_le_mul (by omega) (by omega)
    unfold separationDegree
    omega
  have area : w ≤ separationDegree (x-1) + separationDegree (y-1) := by
    have eq : x*y = w := q.property
    cases Nat.le_total x y with
    | inl h =>
      exact Nat.le_trans (Nat.le_of_eq eq.symm) (Nat.le_trans (Nat.mul_le_mul_right y h)
        (Nat.le_trans (square y) (Nat.le_add_left _ _)))
    | inr h =>
      exact Nat.le_trans (Nat.le_of_eq eq.symm) (Nat.le_trans (Nat.mul_le_mul_left x h)
        (Nat.le_trans (square x) (Nat.le_add_right _ _)))
  have one : w ≤ separationDegree (w-1) := by
    by_cases z : w = 0
    · omega
    exact Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero z)) (square w)
  exact Nat.le_trans (Nat.le_min.mpr ⟨one,area⟩) (by rw [Nat.mul_one]; exact Nat.le_add_left _ 1)

-- Every midpoint pays the full separation. At a triple count
-- one label bit per bit of word count on each paired interval
-- and twice that on each unpaired interval.
private def intervalCharges (d k singles pairs B : Nat) :=
  let t := intervalCounts d B
  let z := splitWords t.splits.toList
  (z.log2*2*k + t.labels.log2*2*singles + t.labels.log2*pairs,
    (t.labels*z).log2*(6*k) + 6*(splitMass t.splits.toList*k))

private theorem charge_order (d k singles pairs : Nat) {a b : Nat} (ab : a ≤ b) :
    (intervalCharges d k singles pairs a).1 ≤ (intervalCharges d k singles pairs b).1 ∧
    (intervalCharges d k singles pairs a).2 ≤ (intervalCharges d k singles pairs b).2 := by
  have mono : ∀ {i j : Nat}, i ≤ j → i.log2 ≤ j.log2 := by
    intro i j ij
    by_cases z : i = 0
    · rw [z]; exact Nat.zero_le _
    exact (Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.pos_of_ne_zero z) ij))).2
      (Nat.le_trans (Nat.log2_self_le z) ij)
  obtain ⟨w,z,m⟩ := labels_le d ab
  exact ⟨Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_right k (Nat.mul_le_mul_right 2 (mono z)))
    (Nat.mul_le_mul_right singles (Nat.mul_le_mul_right 2 (mono w)))) (Nat.mul_le_mul_right pairs (mono w)),
    Nat.add_le_add (Nat.mul_le_mul_right _ (mono (Nat.mul_le_mul w z)))
      (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ m))⟩

private theorem words_pos (b a : Nat) : 0 < wordBinomial b a := by
  have h := term_pos a b 1 1 Nat.zero_lt_one Nat.zero_lt_one
  simpa only [term,Nat.one_pow,Nat.mul_one] using h

private theorem labels_pos (d B : Nat) :
    let t := intervalCounts d B
    0 < t.labels ∧ 0 < splitWords t.splits.toList := by
  induction d generalizing B with
  | zero => exact ⟨words_pos _ _, Nat.zero_lt_one⟩
  | succ d ih =>
    simp only [intervalCounts,Array.toList_push]
    refine ⟨(ih _).1,?_⟩
    simp only [splitWords,List.map_append,List.prod_append,List.map_cons,List.map_nil,
      List.prod_cons,List.prod_nil,Nat.mul_one]
    exact Nat.mul_pos (ih _).2 (words_pos _ _)

private structure IntervalCost where
  words : Nat
  diagonalPower : Nat
  catalystPower : Nat
  fullSide : Unit → Nat
  sideLog : {i : Nat // i = (fullSide ()).log2}
  peak : Nat
  samples : Nat → Nat
  sampleWidth : ∀ u, {i : Nat // i = bits (samples u)}
  lower : ∀ u, 1 ≤ u → samples 1 ≤ samples u
  grow : ∀ u, bits (samples (2*u)) ≤ bits (samples u) + bits (samples 1)

private def IntervalCost.side (c : IntervalCost) := c.fullSide ()
private def IntervalCost.diagonal (c : IntervalCost) := c.words^c.diagonalPower
private def IntervalCost.catalyst (c : IntervalCost) := 4^c.catalystPower

private def powerWidth (n k : Nat) : {i : Nat // i = bits (n^k)} :=
  (BinaryBounds.leading n k).width (fun _ => n^k) (BinaryBounds.leading_covers n k)

-- Reverse the allocation order to form the result side. Each quotient
-- belongs to its own midpoint. The next interval starts with that integer.
private def intervalCost (depth x k B : Nat) :
    Option {c : IntervalCost // 16*c.side.log2 + intervalLoss depth B*k ≤ gainCeiling depth x k * B ∧
      (0 < depth → B*k ≤ bits (c.samples 1) ∧
        6*(B*k) ≤ bits c.diagonal + 3*bits c.catalyst) ∧
      (∀ a, a ≤ B →
        let t := intervalCharges depth k ((intervalModes depth x k).val.count false)
          ((intervalModes depth x k).val.count true) a
        t.1 ≤ bits (c.samples 1) ∧ t.2 ≤ bits c.diagonal + 3*bits c.catalyst)} := do
  let t := intervalCounts depth B
  let w := t.labels
  let m := t.copies
  let steps := t.splits
  let start := x^(2*B)
  let side := fun _ : Unit => repeatInterval t k start
  let L := intervalLog t k start
  if hp : 0 < L.val ∨ 0 < side () then
    have pos : 0 < side () := by
      rcases hp with h | h
      · rw [L.property] at h
        apply Nat.pos_of_ne_zero
        intro eq
        change side () = 0 at eq
        change 0 < (side ()).log2 at h
        rw [eq] at h
        exact Nat.not_lt_zero _ h
      · exact h
    let words := w * splitWords steps.toList
    let massSum := splitMass steps.toList
    let mut peak := max (6*B) (separationDegree (w-1))
    for (mass,labels) in steps do
      peak := max peak (separationDegree (labels-1))
    let schedule := intervalModes depth x k
    let modes := schedule.val
    let cut := wordCoordinates (trialDivisors m) w
    let single := separationDegree (w-1)
    let joint := min single (separationDegree cut.1 + separationDegree cut.2)
    let factors := sampleFactors m steps.toList
    let samples := fun u =>
      (intervalSamples modes (factors u) (1+single*u) (1+joint*u)).val
    let width := fun u => intervalWidth modes (factors u) (1+single*u) (1+joint*u)
    have mono : ∀ u, 1 ≤ u → samples 1 ≤ samples u := by
      intro u h
      exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.pow_le_pow_left (factors_mono m _ h) _)
        (Nat.pow_le_pow_left (Nat.add_le_add_left (Nat.mul_le_mul_left single h) _) _))
        (Nat.pow_le_pow_left (Nat.add_le_add_left (Nat.mul_le_mul_left joint h) _) _)
    have grow : ∀ u, bits (samples (2*u)) ≤ bits (samples u) + bits (samples 1) := by
      intro u
      apply product_bits
      unfold samples intervalSamples
      dsimp only
      refine Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul
        (power_double (factors_double m steps.toList u) _)
        (power_double (stage_double single u) _)) (power_double (stage_double joint u) _))
        (Nat.le_of_eq ?_)
      unfold factors
      ac_rfl
    have charges : 0 < depth → B*k ≤ bits (samples 1) ∧
        6*(B*k) ≤ bits (words^(6*k)) + 3*bits (4^(massSum*k)) := by
      intro deep
      have h : B ≤ massSum ∧ 2^B ≤ factors 1 := by
        exact positive_split depth B deep
      constructor
      · apply powerIndexLE
        refine Nat.le_trans ?_ (fitsBits _)
        rw [Nat.pow_mul]
        have hm : modes.length = k := schedule.property
        have charge := Nat.pow_le_pow_left h.2 k
        rw [← hm] at charge ⊢
        refine Nat.le_trans charge ?_
        unfold samples intervalSamples
        dsimp only
        exact Nat.le_trans (Nat.le_mul_of_pos_right _
          (Nat.pow_pos (Nat.lt_of_lt_of_le (by decide : 0 < 1) (Nat.le_add_right _ _))))
          (Nat.le_mul_of_pos_right _
            (Nat.pow_pos (Nat.lt_of_lt_of_le (by decide : 0 < 1) (Nat.le_add_right _ _))))
      · have room : 2*(B*k) ≤ bits (4^(massSum*k)) := by
          apply powerIndexLE
          rw [Nat.pow_mul]
          exact Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2^2)
            (Nat.mul_le_mul_right k h.1)) (fitsBits _)
        omega
    have allCharges : ∀ a, a ≤ B →
        let c := intervalCharges depth k (modes.count false) (modes.count true) a
        c.1 ≤ bits (samples 1) ∧
          c.2 ≤ bits (words^(6*k)) + 3*bits (4^(massSum*k)) := by
      intro a le
      obtain ⟨sa,da⟩ := charge_order depth k (modes.count false) (modes.count true) le
      have wp : 0 < w := (labels_pos depth B).1
      let z := splitWords steps.toList
      have zp : 0 < z := (labels_pos depth B).2
      have pair : 2^(z.log2*2) ≤ factors 1 := by
        rw [Nat.pow_mul,Nat.pow_two]
        exact Nat.le_trans (Nat.mul_le_mul (Nat.log2_self_le (Nat.ne_of_gt zp))
          (Nat.log2_self_le (Nat.ne_of_gt zp))) (factor_labels _ _)
      have sep : 2^(w.log2*2) ≤ 1+single*1 := by
        rw [Nat.pow_mul,Nat.pow_two]
        exact Nat.le_trans (Nat.mul_le_mul (Nat.log2_self_le (Nat.ne_of_gt wp))
          (Nat.log2_self_le (Nat.ne_of_gt wp))) (label_square w)
      refine ⟨Nat.le_trans sa ?_,Nat.le_trans da ?_⟩
      · apply powerIndexLE
        refine Nat.le_trans ?_ (fitsBits _)
        have split : 2^w.log2 ≤ 1+joint*1 :=
          Nat.le_trans (Nat.log2_self_le (Nat.ne_of_gt wp))
            (paired_floor (trialDivisors m) w)
        change 2^(z.log2*2*k+w.log2*2*modes.count false+w.log2*modes.count true) ≤ _
        rw [Nat.pow_add,Nat.pow_add,Nat.pow_mul 2 _ k,Nat.pow_mul 2 _ (modes.count false),
          Nat.pow_mul 2 _ (modes.count true)]
        have c := Nat.mul_le_mul (Nat.pow_le_pow_left pair k)
          (Nat.pow_le_pow_left sep (modes.count false))
        rw [← (show modes.length = k from schedule.property)] at c ⊢
        exact Nat.mul_le_mul c (Nat.pow_le_pow_left split _)
      · have wbits : words.log2*(6*k) ≤ bits (words^(6*k)) := by
          apply powerIndexLE
          rw [Nat.pow_mul]
          exact Nat.le_trans (Nat.pow_le_pow_left
            (Nat.log2_self_le (Nat.ne_of_gt (Nat.mul_pos wp zp))) _) (fitsBits _)
        have cbits : 2*(massSum*k) ≤ bits (4^(massSum*k)) := by
          apply powerIndexLE
          rw [Nat.pow_mul]
          exact fitsBits _
        exact Nat.add_le_add wbits (show 6*(massSum*k) ≤ 3*bits (4^(massSum*k)) by omega)
    return ⟨⟨words,6*k,massSum*k,side,L,peak,samples,width,mono,grow⟩,height_ceiling t x k pos,
      charges,allCharges⟩
  none

private structure MidpointSeed where
  depth : Nat
  start : Nat
  intervals : Nat
  mass : Nat
  rows : Nat
  width : Nat
  price : Nat

private structure MidpointPlan where
  depth : Nat
  start : Nat
  intervals : Nat
  mass : Nat
  rounds : Nat
  blocks : Nat
  price : Nat
  limit : Nat
  realize : Unit → MidpointCounts

private def MidpointPlan.counts (m : MidpointPlan) := m.realize ()

private theorem ceil_spec {v w : Nat} (hw : 0 < w) :
    v ≤ ceilRatio v w * w ∧ ∀ u, v ≤ u*w → ceilRatio v w ≤ u := by
  unfold ceilRatio
  constructor
  · have h := (Nat.div_lt_iff_lt_mul hw).1 (Nat.lt_succ_self ((v+w-1)/w))
    rw [Nat.succ_mul] at h
    omega
  · intro u h
    exact Nat.le_of_lt_succ ((Nat.div_lt_iff_lt_mul hw).2 (by rw [Nat.succ_mul]; omega))

-- Fix a path, block mass and inner repetition count. For v outer
-- repetitions the diagonal charge is ceil((variable*v+shared)/capacity).
-- The two ceilings in the price can make the rate test non-monotone.
private structure BlockBill where
  capacity : Nat
  group : Nat
  degree : Nat
  copies : Nat
  variableCost : Nat
  shared : Nat
  height : Nat

namespace BlockBill

private def price (b : BlockBill) (v : Nat) :=
  rankBits b.group b.degree
    (b.copies*v + ceilRatio (b.variableCost*v+b.shared) b.capacity)

private def charge (b : BlockBill) (p v : Nat) := (3+b.price v)*(4*p)
private def rate (b : BlockBill) (p : Nat) := b.height*(9*p+1)
private def fits (b : BlockBill) (p required v : Nat) : Prop :=
  required ≤ v*b.height ∧ b.charge p v ≤ v*b.rate p

private theorem price_mono (b : BlockBill) {v w : Nat} (h : v ≤ w) :
    b.price v ≤ b.price w := by
  unfold price rankBits ceilRatio
  exact Nat.add_le_add_right (Nat.div_le_div_right (Nat.add_le_add_right
    (Nat.mul_le_mul_left _ (Nat.add_le_add (Nat.mul_le_mul_left _ h)
      (Nat.div_le_div_right (Nat.sub_le_sub_right (Nat.add_le_add_right
        (Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _) _) _)))) _)) _

private def slope (b : BlockBill) (p : Nat) :=
  (b.copies*b.capacity+b.variableCost)*b.group*(4*p)
private def intercept (b : BlockBill) (p : Nat) :=
  (b.shared*b.group + (3+b.degree)*16*b.capacity)*(4*p)
private def slack (b : BlockBill) (p : Nat) :=
  ((b.capacity-1)*b.group + 15*b.capacity)*(4*p)
private def margin (b : BlockBill) (p : Nat) :=
  b.rate p*16*b.capacity - b.slope p

-- Clear both denominators. This leaves an affine lower bound and an
-- upper bound separated by at most the two rounding remainders.
private theorem bounds (b : BlockBill) (p v : Nat) (hc : 0 < b.capacity) :
    b.slope p*v+b.intercept p ≤ b.charge p v*16*b.capacity ∧
    b.charge p v*16*b.capacity ≤ b.slope p*v+b.intercept p+b.slack p := by
  let a := b.variableCost*v+b.shared
  let z := ceilRatio a b.capacity
  let g := b.group*(b.copies*v+z)
  let r := (g+15)/16
  have low : a ≤ z*b.capacity := (ceil_spec hc).1
  have high : z*b.capacity ≤ a+(b.capacity-1) := by
    have h := Nat.div_mul_le_self (a+b.capacity-1) b.capacity
    unfold z ceilRatio
    omega
  have lo : g ≤ r*16 := by unfold r; omega
  have hi : r*16 ≤ g+15 := Nat.div_mul_le_self _ _
  let f := fun x => (x + (3+b.degree)*16*b.capacity)*(4*p)
  have fm : ∀ {i j}, i ≤ j → f i ≤ f j :=
    fun h => Nat.mul_le_mul_right _ (Nat.add_le_add_right h _)
  have eq : b.charge p v*16*b.capacity = f (r*16*b.capacity) := by
    change (3+(r+b.degree))*(4*p)*16*b.capacity = _
    unfold f
    simp only [Nat.add_mul]
    ac_rfl
  rw [eq]
  constructor
  · refine Nat.le_trans ?_ (fm (Nat.mul_le_mul_right _ lo))
    have h := fm (Nat.mul_le_mul_left b.group (Nat.add_le_add_left low (b.copies*v*b.capacity)))
    rw [← Nat.add_mul] at h
    unfold g
    rw [Nat.mul_assoc b.group]
    refine Nat.le_trans (Nat.le_of_eq ?_) h
    unfold slope intercept f a
    simp only [Nat.add_mul,Nat.mul_add]
    ac_rfl
  · refine Nat.le_trans (fm (Nat.mul_le_mul_right _ hi)) ?_
    have h := fm (Nat.add_le_add_right (Nat.mul_le_mul_left b.group
      (Nat.add_le_add_left high (b.copies*v*b.capacity))) (15*b.capacity))
    rw [← Nat.add_mul] at h
    unfold g
    rw [Nat.add_mul, Nat.mul_assoc b.group]
    refine Nat.le_trans h (Nat.le_of_eq ?_)
    unfold slope intercept slack f a
    simp only [Nat.add_mul,Nat.mul_add]
    ac_rfl

private theorem floor_le (b : BlockBill) {p required v : Nat} (hc : 0 < b.capacity)
    (h : b.fits p required v) : b.intercept p ≤ v*b.margin p := by
  have bound := Nat.le_trans (b.bounds p v hc).1
    (Nat.mul_le_mul_right b.capacity (Nat.mul_le_mul_right 16 h.2))
  unfold margin
  rw [Nat.mul_sub, ← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_comm v (b.slope p)]
  omega

private theorem ceiling_fits (b : BlockBill) {p required v : Nat}
    (hc : 0 < b.capacity) (hm : 0 < b.margin p)
    (size : required ≤ v*b.height) (large : b.intercept p+b.slack p ≤ v*b.margin p) :
    b.fits p required v := by
  have room : b.slope p*v + v*b.margin p = v*b.rate p*16*b.capacity := by
    unfold margin at *
    rw [Nat.mul_comm (b.slope p), ← Nat.mul_add, Nat.add_sub_of_le (by omega)]
    ac_rfl
  refine ⟨size, Nat.le_of_mul_le_mul_right
    (Nat.le_of_mul_le_mul_right (Nat.le_trans (b.bounds p v hc).2 ?_) hc) (by decide : 0 < 16)⟩
  rw [← room, Nat.add_assoc]
  exact Nat.add_le_add_left large _

-- If v fails, its price is a lower bound for all subsequent prices.
-- Jump to the first index that can pay even that charge. Keep the
-- exclusion proof through every jump, including across rounding steps.
private def advance (b : BlockBill) (p required top : Nat)
    (hr : 0 < b.rate p) (ok : b.fits p required top)
    (fuel v : Nat) (size : required ≤ v*b.height)
    (lower : ∀ w, b.fits p required w → v ≤ w) (span : top ≤ v+fuel) :
    {i : Nat // b.fits p required i ∧
      ∀ w, b.fits p required w → i ≤ w ∧ b.price i ≤ b.price w} := by
  by_cases paid : b.charge p v ≤ v*b.rate p
  · exact ⟨v,⟨size,paid⟩,fun w h => ⟨lower w h,b.price_mono (lower w h)⟩⟩
  let j := ceilRatio (b.charge p v) (b.rate p)
  have jump : v < j := by
    apply Nat.lt_of_not_ge
    intro h
    exact paid (Nat.le_trans (ceil_spec hr).1 (Nat.mul_le_mul_right _ h))
  have next : ∀ w, b.fits p required w → j ≤ w := by
    intro w h
    exact (ceil_spec hr).2 w (Nat.le_trans
      (Nat.mul_le_mul_right _ (Nat.add_le_add_left (b.price_mono (lower w h)) 3)) h.2)
  match fuel with
  | 0 => have := next top ok; omega
  | n+1 =>
    exact advance b p required top hr ok n j
      (Nat.le_trans size (Nat.mul_le_mul_right _ (Nat.le_of_lt jump))) next (by omega)
termination_by structural fuel

private def least (b : BlockBill) (p required : Nat)
    (hc : 0 < b.capacity) (hh : 0 < b.height) (hm : 0 < b.margin p) :
    {i : Nat // b.fits p required i ∧
      ∀ w, b.fits p required w → i ≤ w ∧ b.price i ≤ b.price w} := by
  let start := max (ceilRatio required b.height) (ceilRatio (b.intercept p) (b.margin p))
  let top := max (ceilRatio required b.height)
    (ceilRatio (b.intercept p+b.slack p) (b.margin p))
  have cover : ∀ x, required ≤ max (ceilRatio required b.height) x*b.height :=
    fun x => Nat.le_trans (ceil_spec hh).1 (Nat.mul_le_mul_right _ (Nat.le_max_left _ x))
  have paid : b.fits p required top := b.ceiling_fits hc hm (cover _)
    (Nat.le_trans (ceil_spec hm).1 (Nat.mul_le_mul_right _ (Nat.le_max_right _ _)))
  refine b.advance p required top (Nat.mul_pos hh (Nat.succ_pos _)) paid
    (top-start) start (cover _) ?_ (by omega)
  intro w h
  exact Nat.max_le.mpr ⟨(ceil_spec hh).2 _ h.1,(ceil_spec hm).2 _ (b.floor_le hc h)⟩

-- The returned side is a single credit per inner copy, independent of
-- the number of outer blocks. Its rate contribution therefore reduces
-- the intercept. Keep the full charge, including the catalyst, in price.
private def covers (b : BlockBill) (p required gain v : Nat) : Prop :=
  0 < v ∧ required ≤ v*b.height+gain ∧ b.charge p v ≤ v*b.rate p + gain*(9*p+1)

private def nextCovered (b : BlockBill) (p required gain top : Nat)
    (hr : 0 < b.rate p) (ok : b.covers p required gain top)
    (fuel v : Nat) (hv : 0 < v) (size : required ≤ v*b.height+gain)
    (lower : ∀ w, b.covers p required gain w → v ≤ w) (span : top ≤ v+fuel) :
    {i : Nat // b.covers p required gain i ∧
      ∀ w, b.covers p required gain w → i ≤ w ∧ b.price i ≤ b.price w} := by
  let bonus := gain*(9*p+1)
  by_cases paid : b.charge p v ≤ v*b.rate p + bonus
  · exact ⟨v,⟨hv,size,paid⟩,fun w h => ⟨lower w h,b.price_mono (lower w h)⟩⟩
  let j := ceilRatio (b.charge p v - bonus) (b.rate p)
  have jump : v < j := by
    apply Nat.lt_of_not_ge
    intro h
    have lt := Nat.le_trans (ceil_spec hr).1 (Nat.mul_le_mul_right _ h)
    omega
  have next : ∀ w, b.covers p required gain w → j ≤ w := by
    intro w h
    have cap := Nat.le_trans
      (Nat.mul_le_mul_right _ (Nat.add_le_add_left (b.price_mono (lower w h)) 3)) h.2.2
    exact (ceil_spec hr).2 w (Nat.sub_le_iff_le_add.mpr cap)
  match fuel with
  | 0 => have := next top ok; omega
  | n+1 =>
    exact nextCovered b p required gain top hr ok n j (by omega)
      (Nat.le_trans size (Nat.add_le_add_right (Nat.mul_le_mul_right _ (Nat.le_of_lt jump)) _))
      next (by omega)
termination_by structural fuel

-- At a fixed inner repetition count, find the *least* positive number
-- of blocks that covers the dimension and the rate with this credit.
private def leastCovered (b : BlockBill) (p required gain : Nat)
    (hc : 0 < b.capacity) (hh : 0 < b.height) (hm : 0 < b.margin p) :
    {i : Nat // b.covers p required gain i ∧
      ∀ w, b.covers p required gain w → i ≤ w ∧ b.price i ≤ b.price w} := by
  let credit := gain*(9*p+1)*16*b.capacity
  let need := max 1 (ceilRatio (required-gain) b.height)
  let start := max need (ceilRatio (b.intercept p-credit) (b.margin p))
  let top := max need (ceilRatio (b.intercept p+b.slack p-credit) (b.margin p))
  have cover : ∀ x, 0 < max need x ∧ required ≤ max need x*b.height + gain := by
    intro x
    have h := Nat.le_trans (ceil_spec (v := required-gain) hh).1
      (Nat.mul_le_mul_right _ (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left need x)))
    exact ⟨by unfold need; omega,Nat.sub_le_iff_le_add.mp h⟩
  have scaled (v : Nat) : (v*b.rate p + gain*(9*p+1))*16*b.capacity =
      b.slope p*v + v*b.margin p + credit := by
    rw [Nat.add_mul,Nat.add_mul, Nat.mul_comm (b.slope p), ← Nat.mul_add]
    unfold margin at *
    rw [Nat.add_sub_of_le (by omega)]
    unfold credit
    ac_rfl
  have cap : b.covers p required gain top := by
    have upper : b.intercept p + b.slack p - credit ≤ top*b.margin p :=
      Nat.le_trans (ceil_spec hm).1 (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))
    refine ⟨(cover _).1, (cover _).2, Nat.le_of_mul_le_mul_right
      (Nat.le_of_mul_le_mul_right (Nat.le_trans (b.bounds p top hc).2 ?_) hc) (by decide : 0 < 16)⟩
    rw [scaled]
    omega
  refine b.nextCovered p required gain top (Nat.mul_pos hh (Nat.succ_pos _)) cap
    (top-start) start (cover _).1 (cover _).2 ?_ (by omega)
  intro w h
  have lower := Nat.le_trans (b.bounds p w hc).1
    (Nat.mul_le_mul_right b.capacity (Nat.mul_le_mul_right 16 h.2.2))
  rw [scaled] at lower
  exact Nat.max_le.mpr ⟨Nat.max_le.mpr ⟨h.1,(ceil_spec hh).2 w
    (Nat.sub_le_iff_le_add.mpr h.2.1)⟩,(ceil_spec hm).2 w (by omega)⟩

-- Each bit length includes one leading bit. The two components of
-- H = bits d + 3 bits c thus give floor(log₂ d)/3 + floor(log₂ c)
-- bits in the returned side, with the division rounded down.
private def returnedBits (H : Nat) := (H-4)/3

-- The mass search pays the unreduced bill. At its selected mass and
-- inner count, re-solve the integer problem with the returned output.
-- The old number of blocks is feasible, even when the credit is zero.
private def shorten (b : BlockBill) (p required gain v : Nat)
    (hc : 0 < b.capacity) (hh : 0 < b.height) (hv : 0 < v) (ok : b.fits p required v) :
    {w : Nat // b.covers p required gain w ∧ w ≤ v ∧ b.price w ≤ b.price v} := by
  have accepted : b.covers p required gain v :=
    ⟨hv,Nat.le_trans ok.1 (Nat.le_add_right _ _),Nat.le_trans ok.2 (Nat.le_add_right _ _)⟩
  by_cases hm : 0 < b.margin p
  · let j := b.leastCovered p required gain hc hh hm
    exact ⟨j.val,j.property.1,j.property.2 v accepted⟩
  · exact ⟨v,accepted,Nat.le_refl _,Nat.le_refl _⟩

end BlockBill

-- For each path and mass, minimise the rounded price jointly over
-- the two positive repetition counts. For competitive pairs the terms
-- paid per copy, per outer block and per inner repetition give
--   base*u*v + outer*v + inner*u ≤ (3 + price)*16*capacity.
private structure RoundSearch where
  p : Nat
  required : Nat
  cap : Nat
  group : Nat
  mass : Nat
  rowCost : Nat
  diagonal : Nat
  height : Nat
  degree : Nat → Nat
  samples : Nat → Nat
  sampleWidth : ∀ u, {i : Nat // i = bits (samples u)}
  floorBits : Nat
  lower : ∀ u, 1 ≤ u → floorBits ≤ bits (samples u)
  first : bits (samples 1) ≤ floorBits
  grow : ∀ u, bits (samples (2*u)) ≤ bits (samples u) + floorBits
  precision : 0 < p
  capacity : 0 < cap
  width : 0 < group
  positive : 0 < mass
  shared : 0 < diagonal
  gain : 0 < height

namespace RoundSearch
private def bill (f : RoundSearch) (u : Nat) : BlockBill :=
  ⟨f.cap,f.group,f.degree u,f.mass*u,(f.sampleWidth u).val+f.rowCost*u,f.diagonal*u,f.height*u⟩

private def feasible (f : RoundSearch) (u v : Nat) :=
  0 < u ∧ 0 < v ∧ (f.bill u).fits f.p f.required v

private def base (f : RoundSearch) := (f.mass*f.cap+f.rowCost)*f.group
private def outer (f : RoundSearch) := f.floorBits*f.group
private def inner (f : RoundSearch) := f.diagonal*f.group
private def budget (f : RoundSearch) (r : Nat) := (3+r)*16*f.cap
private def net (f : RoundSearch) := f.height*(9*f.p+1)*16*f.cap - f.base*(4*f.p)

-- Ignoring the sample term, net is the surplus per inner round.
-- If it is positive, doubling until that surplus pays for the samples
-- terminates since each doubling adds at most one round of sample bits.
private theorem margin_eq (f : RoundSearch) (u : Nat) :
    (f.bill u).margin f.p = f.net*u - bits (f.samples u)*f.group*(4*f.p) := by
  unfold BlockBill.margin BlockBill.rate BlockBill.slope bill net base
  dsimp only
  rw [(f.sampleWidth u).property, Nat.sub_mul, Nat.sub_sub]
  congr 1
  · ac_rfl
  · simp only [Nat.add_mul]
    ac_rfl

private theorem eventually (a r : Nat) (big : 4+2*a ≤ r) : (r+1)*a < 2^r := by
  have square : ∀ n, 4 ≤ n → n*n ≤ 2^n := by
    intro n hn
    induction n with
    | zero => omega
    | succ n ih =>
      by_cases h : 4 ≤ n
      · have step := ih h
        have bound := Nat.mul_le_mul_left n h
        rw [Nat.pow_succ, Nat.succ_mul, Nat.mul_succ]
        omega
      · have eq : n = 3 := by omega
        subst n
        decide
  have h := Nat.mul_le_mul_left (r+1) big
  rw [Nat.mul_add,Nat.mul_left_comm (r+1) 2, Nat.add_mul  r 1 r, Nat.one_mul] at h
  exact Nat.lt_of_lt_of_le (by omega) (square r (by omega))

private def seek (f : RoundSearch) (hn : 0 < f.net) (fuel r : Nat)
    (span : 4+2*(f.floorBits*f.group*(4*f.p)) ≤ r+fuel)
    (small : bits (f.samples (2^r)) ≤ (r+1)*f.floorBits) :
    {u : Nat // 0 < u ∧ 0 < (f.bill u).margin f.p} := by
  by_cases hm : 0 < (f.bill (2^r)).margin f.p
  · exact ⟨2^r,Nat.pow_pos (by decide),hm⟩
  match fuel with
  | 0 =>
    have charge := Nat.mul_le_mul_right (4*f.p) (Nat.mul_le_mul_right f.group small)
    rw [Nat.mul_assoc (r+1),Nat.mul_assoc (r+1)] at charge
    have paid := Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt charge (eventually _ _ span))
      (Nat.le_mul_of_pos_left _ hn)
    exact False.elim (hm (by rw [margin_eq]; exact Nat.sub_pos_of_lt paid))
  | n+1 =>
    refine seek f hn n (r+1) (by omega) ?_
    rw [Nat.pow_succ, Nat.mul_comm _ 2, Nat.succ_mul (r+1)]
    exact Nat.le_trans (f.grow _) (Nat.add_le_add_right small _)
termination_by structural fuel

private def start (f : RoundSearch) (guess : Nat) (hn : 0 < f.net) :
    {u : Nat // 0 < u ∧ 0 < (f.bill u).margin f.p} :=
  if h : 0 < guess ∧ 0 < (f.bill guess).margin f.p then ⟨guess,h⟩
  else f.seek hn (4+2*(f.floorBits*f.group*(4*f.p))) 0 (by omega) (by
    rw [Nat.pow_zero, Nat.one_mul]
    exact f.first)

private theorem base_pos (f : RoundSearch) : 0 < f.base :=
  Nat.mul_pos (Nat.lt_of_lt_of_le (Nat.mul_pos f.positive f.capacity)
    (Nat.le_add_right _ _)) f.width

private theorem floor_price (f : RoundSearch) {u v : Nat} (h : f.feasible u v) :
    f.base*u*v + f.outer*v + f.inner*u ≤ f.budget ((f.bill u).price v) := by
  have h₀ := ((f.bill u).bounds f.p v f.capacity).1
  apply Nat.le_of_mul_le_mul_right _ (show 0 < 4*f.p from Nat.mul_pos (by decide) f.precision)
  refine Nat.le_trans ?_ (Nat.le_trans h₀ (Nat.le_of_eq ?_))
  · have extra := Nat.mul_le_mul_right (4*f.p) (Nat.mul_le_mul_right v
      (Nat.mul_le_mul_right f.group (f.lower u h.1)))
    let a := (f.base*u*v+f.inner*u)*(4*f.p)
    refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_trans (Nat.add_le_add_left extra a) ?_)
    · unfold a outer
      simp only [Nat.add_mul]
      ac_rfl
    · unfold BlockBill.slope BlockBill.intercept bill
      dsimp only
      rw [(f.sampleWidth u).property, Nat.add_mul (f.diagonal*u*f.group), ← Nat.add_assoc]
      refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_add_right _ _)
      unfold a base inner
      simp only [Nat.add_mul]
      ac_rfl
  · unfold BlockBill.charge budget
    change (3+(f.bill u).price v)*(4*f.p)*16*f.cap = _
    ac_rfl

private theorem tradeoff (f : RoundSearch) {u v : Nat} (h : f.feasible u v) :
    f.outer*(4*f.p)*v + f.inner*(4*f.p)*u ≤ f.net*u*v := by
  have lower := Nat.mul_le_mul_right (4*f.p) (f.floor_price h)
  have upper := Nat.mul_le_mul_right f.cap (Nat.mul_le_mul_right 16 h.2.2.2)
  have bound : f.base*(4*f.p)*u*v + (f.outer*(4*f.p)*v + f.inner*(4*f.p)*u) ≤
      f.height*(9*f.p+1)*16*f.cap*u*v := by
    refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_trans lower
      (Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_trans upper (Nat.le_of_eq ?_))))
    · simp only [Nat.add_mul]
      ac_rfl
    · unfold budget BlockBill.charge
      ac_rfl
    · unfold BlockBill.rate
      change v*(f.height*u*(9*f.p+1))*16*f.cap = _
      ac_rfl
  unfold net
  rw [Nat.sub_mul, Nat.sub_mul]
  omega

-- For all u ≤ x, the rate forces the same lower bound on v.
-- Apply the price budget with this bound to jump over an entire
-- interval of inner counts that cannot beat the incumbent.
private def ceiling (f : RoundSearch) (r x : Nat) :=
  let room := f.net*x - f.outer*(4*f.p)
  if room = 0 then 0 else
    let v := max (ceilRatio f.required (f.height*x))
      (ceilRatio (f.inner*(4*f.p)*x) room)
    (f.budget r - f.outer*v)/(f.base*v+f.inner)

private theorem ceiling_ok (f : RoundSearch) {u v x r : Nat} (h : f.feasible u v)
    (limit : u ≤ x) (better : (f.bill u).price v ≤ r) :
    u ≤ f.ceiling r x := by
  let a := f.outer*(4*f.p)
  let b := f.inner*(4*f.p)
  have bp : 0 < b := Nat.mul_pos (Nat.mul_pos f.shared f.width)
    (Nat.mul_pos (by decide) f.precision)
  have xp := Nat.lt_of_lt_of_le h.1 limit
  have relax : a*v + b*x ≤ f.net*x*v := by
    apply Nat.le_of_mul_le_mul_right _ h.1
    have grow := Nat.mul_le_mul_left (a*v) limit
    rw [Nat.add_mul]
    refine Nat.le_trans (Nat.add_le_add grow (Nat.le_of_eq
      (show b*x*u = b*u*x by ac_rfl))) ?_
    rw [← Nat.add_mul]
    exact Nat.le_trans (Nat.mul_le_mul_right x (f.tradeoff h)) (Nat.le_of_eq (by ac_rfl))
  have enough : b*x ≤ v*(f.net*x-a) := by
    rw [Nat.mul_comm v, Nat.sub_mul]
    omega
  have room : 0 < f.net*x-a := by
    apply Nat.pos_of_ne_zero
    intro hzero
    rw [hzero,Nat.mul_zero] at enough
    exact Nat.not_le_of_lt (Nat.mul_pos bp xp) enough
  let z := max (ceilRatio f.required (f.height*x)) (ceilRatio (b*x) (f.net*x-a))
  have zv : z ≤ v := Nat.max_le.mpr ⟨(ceil_spec (Nat.mul_pos f.gain xp)).2 v
    (Nat.le_trans h.2.2.1 (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ limit))),
    (ceil_spec room).2 _ enough⟩
  have price := Nat.le_trans (f.floor_price h)
    (show f.budget ((f.bill u).price v) ≤ f.budget r from
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.add_le_add_left better _)))
  have fit := Nat.le_trans (Nat.add_le_add_right (Nat.add_le_add
    (Nat.mul_le_mul_left (f.base*u) zv) (Nat.mul_le_mul_left f.outer zv)) _) price
  unfold ceiling
  dsimp only
  rw [ite_eq_right (Nat.ne_of_gt room)]
  change u ≤ (f.budget r - f.outer*z)/(f.base*z+f.inner)
  have ip : 0 < f.inner := Nat.mul_pos f.shared f.width
  apply (Nat.le_div_iff_mul_le (Nat.lt_of_lt_of_le ip (Nat.le_add_left f.inner _))).2
  rw [Nat.mul_add, show u*(f.base*z) = f.base*u*z by ac_rfl, Nat.mul_comm u f.inner]
  omega

private structure Pair (f : RoundSearch) where
  u : Nat
  v : Nat
  r : Nat
  ok : f.feasible u v
  exactPrice : r = (f.bill u).price v

private theorem positive_charge (f : RoundSearch) (u v : Nat) :
    0 < (f.bill u).charge f.p v :=
  Nat.mul_pos (Nat.lt_of_lt_of_le (by decide : 0 < 3) (Nat.le_add_right _ _))
    (Nat.mul_pos (by decide) f.precision)

private def improve (f : RoundSearch) (best : Pair f) (u : Nat) (hu : 0 < u) :
    {t : Pair f // t.r ≤ best.r ∧ ∀ v, f.feasible u v → t.r ≤ (f.bill u).price v} := by
  let b := f.bill u
  by_cases hm : 0 < b.margin f.p
  · let pick := b.least f.p f.required f.capacity (Nat.mul_pos f.gain hu) hm
    have hv : 0 < pick.val := by
      have h := Nat.lt_of_lt_of_le (f.positive_charge u pick.val) pick.property.1.2
      exact Nat.pos_of_mul_pos_right h
    let r := b.price pick.val
    by_cases better : r < best.r
    · exact ⟨⟨u,pick.val,r,⟨hu,hv,pick.property.1⟩,rfl⟩,Nat.le_of_lt better,
        fun v h => (pick.property.2 v h.2.2).2⟩
    · exact ⟨best,Nat.le_refl _,fun v h => Nat.le_trans
        (Nat.le_of_not_lt better) (pick.property.2 v h.2.2).2⟩
  · refine ⟨best,Nat.le_refl _,?_⟩
    intro v h
    have bound : b.intercept f.p ≤ v*b.margin f.p := b.floor_le f.capacity h.2.2
    rw [Nat.eq_zero_of_not_pos hm,Nat.mul_zero] at bound
    have pos : 0 < b.intercept f.p :=
      Nat.mul_pos (Nat.lt_of_lt_of_le
        (Nat.mul_pos (Nat.mul_pos f.shared hu) f.width) (Nat.le_add_right _ _))
        (Nat.mul_pos (by decide) f.precision)
    omega

private def descend (f : RoundSearch) (fuel x : Nat) (span : x ≤ fuel) (best : Pair f) :
    {t : Pair f // t.r ≤ best.r ∧
      ∀ u v, u ≤ x → f.feasible u v → t.r ≤ (f.bill u).price v} := by
  let y := min x (f.ceiling best.r x)
  have narrow : ∀ u v, u ≤ x → f.feasible u v → (f.bill u).price v < best.r → u ≤ y :=
    fun _ _ h ok cheaper => Nat.le_min.mpr ⟨h,f.ceiling_ok ok h (Nat.le_of_lt cheaper)⟩
  by_cases pos : 0 < y
  · match fuel with
    | 0 => have := Nat.min_le_left x (f.ceiling best.r x); omega
    | n+1 =>
      have bound : y ≤ x := Nat.min_le_left _ _
      let step := f.improve best y pos
      let tail := descend f n (y-1) (by omega) step.val
      have le := Nat.le_trans tail.property.1 step.property.1
      refine ⟨tail.val,le,?_⟩
      intro u v ux ok
      by_cases cheaper : (f.bill u).price v < best.r
      · have := narrow u v ux ok cheaper
        by_cases eq : u = y
        · subst u
          exact Nat.le_trans tail.property.1 (step.property.2 v ok)
        exact tail.property.2 u v (by omega) ok
      exact Nat.le_trans le (Nat.le_of_not_lt cheaper)
  · refine ⟨best,Nat.le_refl _,?_⟩
    intro u v ux ok
    exact Nat.le_of_not_lt fun h => pos (Nat.lt_of_lt_of_le ok.1 (narrow u v ux ok h))
termination_by structural fuel

private def minimum (f : RoundSearch) (start : Pair f) :
    {t : Pair f // ∀ u v, f.feasible u v → t.r ≤ (f.bill u).price v} := by
  let x := f.budget start.r / f.base
  let pick := f.descend x x (Nat.le_refl _) start
  refine ⟨pick.val,?_⟩
  intro u v h
  by_cases cheaper : (f.bill u).price v < start.r
  · refine pick.property.2 u v ((Nat.le_div_iff_mul_le f.base_pos).2 ?_) h
    rw [Nat.mul_comm]
    have floor := f.floor_price h
    have cost : f.budget ((f.bill u).price v) ≤ f.budget start.r :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _
        (Nat.add_le_add_left (Nat.le_of_lt cheaper) _))
    have := Nat.le_mul_of_pos_right (f.base*u) h.2.1
    omega
  exact Nat.le_trans pick.property.1 (Nat.le_of_not_lt cheaper)

private theorem net_pos (f : RoundSearch) {u v : Nat} (h : f.feasible u v) :
    0 < f.net := by
  have bound := f.tradeoff h
  have pos : 0 < f.inner*(4*f.p)*u :=
    Nat.mul_pos (Nat.mul_pos (Nat.mul_pos f.shared f.width)
      (Nat.mul_pos (by decide) f.precision)) h.1
  exact Nat.pos_of_mul_pos_right (Nat.pos_of_mul_pos_right
    (Nat.lt_of_lt_of_le pos (Nat.le_trans (Nat.le_add_left _ _) bound)))

-- A failure means no positive pair meets both requirements.
private def choose (f : RoundSearch) (guess : Nat) :
    {result : Option (Pair f) // ∀ u v, f.feasible u v →
      match result with
      | none => False
      | some t => t.r ≤ (f.bill u).price v} := by
  by_cases hn : 0 < f.net
  · let start := f.start guess hn
    let u := start.val
    have hu := start.property.1
    let bill := f.bill u
    let v := bill.least f.p f.required f.capacity (Nat.mul_pos f.gain hu) start.property.2
    have pos : 0 < v.val := Nat.pos_of_mul_pos_right
      (Nat.lt_of_lt_of_le (f.positive_charge u v.val) v.property.1.2)
    let pick := f.minimum ⟨u,v.val,bill.price v.val,⟨hu,pos,v.property.1⟩,rfl⟩
    exact ⟨some pick.val,pick.property⟩
  · refine ⟨none,?_⟩
    intro u v h
    exact hn (f.net_pos h)

-- Eliminate both repetition counts from the rate inequality. The
-- minimum cross term comes from balancing the sample and diagonal
-- charges, even when that balance cannot be attained by integers.
private theorem cross_term (a b : Nat) : 4*a*b ≤ (a+b)*(a+b) := by
  have ordered : ∀ x y : Nat, x ≤ y → 4*x*y ≤ (x+y)*(x+y) := by
    intro x y h
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_assoc 4, Nat.mul_comm d x]
    omega
  cases Nat.le_total a b with
  | inl h => exact ordered _ _ h
  | inr h =>
    rw [Nat.mul_right_comm, Nat.add_comm a b]
    exact ordered _ _ h

-- Write T = u*v, C = outer*v + inner*u and W = 4*p.
-- Then 4*outer*inner*T ≤ C² and W*C ≤ net*T. Cancelling T gives
-- bounds on both T and C. Add them before rounding the result.
private theorem eliminate (a b w n u v : Nat) (hu : 0 < u) (hv : 0 < v)
    (rate : a*w*v+b*w*u ≤ n*u*v) :
    4*a*b*w ≤ n*(a*v+b*u) ∧ 4*a*b*w*w ≤ n*n*(u*v) := by
  let c := a*v+b*u
  have pay : w*c ≤ n*(u*v) := by
    unfold c
    rw [Nat.mul_add, Nat.mul_assoc n] at *
    exact Nat.le_trans (Nat.le_of_eq (by ac_rfl)) rate
  have floor : 4*a*b*w ≤ n*c := by
    apply Nat.le_of_mul_le_mul_right _ (Nat.mul_pos hu hv)
    calc
      4*a*b*w*(u*v) = 4*(a*v)*(b*u)*w := by ac_rfl
      _ ≤ c*c*w := Nat.mul_le_mul_right _ (cross_term _ _)
      _ = c*(w*c) := by ac_rfl
      _ ≤ c*(n*(u*v)) := Nat.mul_le_mul_left _ pay
      _ = n*c*(u*v) := by ac_rfl
  refine ⟨floor,Nat.le_trans (Nat.mul_le_mul_right _ floor) ?_⟩
  rw [Nat.mul_assoc n, Nat.mul_comm c, Nat.mul_assoc n]
  exact Nat.mul_le_mul_left _ pay

private def massFloor (f : RoundSearch) :=
  4*f.outer*f.inner*(4*f.p)*(f.base*(4*f.p)+f.net)

private theorem massFloor_le (f : RoundSearch) {u v : Nat} (h : f.feasible u v) :
    f.massFloor ≤ f.net*f.net*f.budget ((f.bill u).price v) := by
  obtain ⟨c,t⟩ := eliminate _ _ _ _ _ _ h.1 h.2.1 (f.tradeoff h)
  refine Nat.le_trans ?_ (Nat.mul_le_mul_left _ (f.floor_price h))
  calc
    f.massFloor = f.base*(4*f.outer*f.inner*(4*f.p)*(4*f.p)) +
        f.net*(4*f.outer*f.inner*(4*f.p)) := by
      unfold massFloor
      rw [Nat.mul_add]
      ac_rfl
    _ ≤ f.base*(f.net*f.net*(u*v)) + f.net*(f.net*(f.outer*v+f.inner*u)) :=
      Nat.add_le_add (Nat.mul_le_mul_left _ t) (Nat.mul_le_mul_left _ c)
    _ = _ := by
      rw [Nat.add_assoc (f.base*u*v), Nat.mul_add (f.net*f.net)]
      ac_rfl

-- No strict improvement can survive a failed comparison. The empty
-- result may also mean that this mass has no feasible repetitions.
private def improveMass (f : RoundSearch) (guess : Unit → Nat) (limit : Nat) :
    {result : Option (Pair f) // ∀ u v, f.feasible u v → (f.bill u).price v < limit →
      match result with
      | none => False
      | some t => t.r ≤ (f.bill u).price v} := by
  by_cases keep : f.massFloor ≤ f.net*f.net*f.budget (limit-1)
  · let pick := f.choose (guess ())
    exact ⟨pick.val,fun u v h _ => pick.property u v h⟩
  · refine ⟨none,?_⟩
    intro u v h better
    have bound : (f.bill u).price v ≤ limit-1 := by omega
    exact keep (Nat.le_trans (f.massFloor_le h) (Nat.mul_le_mul_left _
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.add_le_add_left bound _)))))

end RoundSearch

-- Every feasible block has to pay both the row cost and the class
-- loss of every smaller mass. Each jump applies to the entire interval
-- starting at its argument, even if the class labels change within it.
private def MidpointSeed.fees (s : MidpointSeed) (p lo : Nat) :=
  let cap := s.width.log2*6
  let cost := copyBits s.width*(4*p)
  6*s.rows*cost + intervalLoss s.depth lo*s.intervals*(9*p+1)*cap

private def MidpointSeed.room (s : MidpointSeed) (p : Nat) :=
  let cap := s.width.log2*6
  let rate := gainCeiling s.depth s.start s.intervals*(9*p+1)*cap
  rate - cap*(copyBits s.width*(4*p))

private def MidpointSeed.jump (s : MidpointSeed) (p : Nat) : Nat → Nat → Nat
  | 0, lo => lo
  | fuel+1, lo =>
    let next := s.fees p lo / s.room p + 1
    if next ≤ lo then lo else s.jump p fuel next

private def MidpointSeed.minimumMass (s : MidpointSeed) (p : Nat) :=
  s.jump p (bits s.mass) 0

private theorem MidpointSeed.allowance (s : MidpointSeed) {p B L : Nat}
    (bound : 16*L + intervalLoss s.depth B*s.intervals ≤ gainCeiling s.depth s.start s.intervals*B)
    {net : Nat} (paid : (B*(s.width.log2*6)+6*s.rows)*copyBits s.width*(4*p) + net ≤
      L*(9*p+1)*16*(s.width.log2*6)) (lo : Nat) (within : lo ≤ B) :
    s.fees p lo + net ≤ B*s.room p := by
  let cap := s.width.log2*6
  let cost := copyBits s.width*(4*p)
  let rate := gainCeiling s.depth s.start s.intervals*(9*p+1)*cap
  have height := Nat.le_trans (Nat.add_le_add_left
    (Nat.mul_le_mul_right s.intervals (loss_mono s.depth within)) (16*L)) bound
  have scaled := Nat.mul_le_mul_right cap (Nat.mul_le_mul_right (9*p+1) height)
  rw [Nat.add_mul, Nat.add_mul] at scaled
  have h : B*(cap*cost)+s.fees p lo+net ≤ B*rate := by
    have h₀ := Nat.add_le_add_right paid
      (intervalLoss s.depth lo*s.intervals*(9*p+1)*cap)
    rw [show L*(9*p+1)*16*(s.width.log2*6) = 16*L*(9*p+1)*cap by unfold cap; ac_rfl] at h₀
    refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_trans h₀ (Nat.le_trans scaled (Nat.le_of_eq ?_)))
    · unfold fees cap cost
      simp only [Nat.add_mul]
      ac_rfl
    · unfold rate
      ac_rfl
  change s.fees p lo + net ≤ B*(rate-cap*cost)
  rw [Nat.mul_sub]
  omega

private theorem MidpointSeed.mass_needed (s : MidpointSeed) (p B L : Nat)
    (bound : 16*L + intervalLoss s.depth B*s.intervals ≤ gainCeiling s.depth s.start s.intervals*B)
    (paid : 0 < L*(9*p+1)*16*(s.width.log2*6) -
      (B*(s.width.log2*6)+6*s.rows)*copyBits s.width*(4*p)) :
    s.minimumMass p ≤ B := by
  have loop : ∀ fuel lo, lo ≤ B → s.jump p fuel lo ≤ B := by
    intro fuel
    induction fuel with
    | zero => exact fun _ h => h
    | succ n ih =>
      intro lo h
      have room := s.allowance (p := p) (net := 1) bound (Nat.lt_of_sub_pos paid) lo h
      rw [jump]
      split
      · exact h
      · apply ih
        exact (Nat.div_lt_iff_lt_mul (Nat.pos_of_mul_pos_left
          (Nat.lt_of_lt_of_le (Nat.succ_pos _) room))).2 room
  exact loop _ _ (Nat.zero_le _)

-- The sample and catalyst terms each grow at least linearly in B,
-- while the available rate surplus grows at most linearly. The price
-- floor therefore excludes the entire tail above an incumbent.
private def classCharge (group p A H : Nat) :=
  4*(A*group)*(H*group)*(4*p)*(group*(4*p))

private theorem RoundSearch.charge_le (f : RoundSearch) {u v r A H : Nat}
    (h : f.feasible u v) (le : (f.bill u).price v ≤ r)
    (samples : A ≤ f.floorBits) (shared : H ≤ f.diagonal) :
    classCharge f.group f.p A H * f.mass ≤ f.net*f.net*((3+r)*16) := by
  have outer : A*f.group ≤ f.outer := Nat.mul_le_mul_right _ samples
  have inner : H*f.group ≤ f.inner := Nat.mul_le_mul_right _ shared
  have base : f.mass*f.cap*f.group ≤ f.base :=
    Nat.mul_le_mul_right _ (Nat.le_add_right _ _)
  have floor := Nat.mul_le_mul (Nat.mul_le_mul_right (4*f.p)
    (Nat.mul_le_mul (Nat.mul_le_mul_left 4 outer) inner))
    (Nat.le_trans (Nat.mul_le_mul_right (4*f.p) base) (Nat.le_add_right _ f.net))
  have budget : f.budget ((f.bill u).price v) ≤ f.budget r :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.add_le_add_left le _))
  apply Nat.le_of_mul_le_mul_right _ f.capacity
  refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.le_trans floor (Nat.le_trans (f.massFloor_le h)
    (Nat.le_trans (Nat.mul_le_mul_left _ budget) (Nat.le_of_eq ?_))))
  · unfold classCharge
    ac_rfl
  · unfold RoundSearch.budget
    ac_rfl

private def massCharge (group k p : Nat) :=
  4*(k*group)*(6*k*group)*(4*p)*(group*(4*p))

-- Keep the power of B on each side. This comparison is valid before
-- relaxing the net rate to its linear upper bound.
private theorem RoundSearch.cubic (f : RoundSearch) {u v k r : Nat}
    (h : f.feasible u v) (le : (f.bill u).price v ≤ r) (hk : 0 < k)
    (samples : f.mass*k ≤ f.floorBits) (shared : 6*(f.mass*k) ≤ f.diagonal) :
    0 < massCharge f.group k f.p ∧
    massCharge f.group k f.p*f.mass*(f.mass*f.mass) ≤ f.net*f.net*((3+r)*16) := by
  have pos : 0 < massCharge f.group k f.p :=
    Nat.mul_pos (Nat.mul_pos (Nat.mul_pos
      (Nat.mul_pos (by decide) (Nat.mul_pos hk f.width))
      (Nat.mul_pos (Nat.mul_pos (by decide) hk) f.width))
      (Nat.mul_pos (by decide) f.precision))
      (Nat.mul_pos f.width (Nat.mul_pos (by decide) f.precision))
  refine ⟨pos,Nat.le_trans (Nat.le_of_eq ?_) (f.charge_le h le samples shared)⟩
  unfold massCharge classCharge
  ac_rfl

-- Write D for the coefficient of B³ and R for the scaled incumbent.
-- If the current interval starts at a, the cubic inequality gives
-- sqrt(D*a/R)*B ≤ net. Only the integer lower approximation is used.
private def rateFloor (D R a : Nat) : {q : Nat // q*q*R ≤ D*a} :=
  let q := (D*a/R).sqrt
  if h : q*q*R ≤ D*a then ⟨q,h⟩ else ⟨0,by simp⟩

private theorem affordable_slope {D R B a net : Nat} (hr : 0 < R)
    (small : a ≤ B) (budget : D*B*(B*B) ≤ net*net*R) :
    B*(rateFloor D R a).val ≤ net := by
  let q := (rateFloor D R a).val
  have floor := Nat.le_trans (rateFloor D R a).property (Nat.mul_le_mul_left D small)
  have square : (B*q)*(B*q) ≤ net*net := by
    apply Nat.le_of_mul_le_mul_right _ hr
    rw [show B*q*(B*q)*R = q*q*R*(B*B) by ac_rfl]
    exact Nat.le_trans (Nat.mul_le_mul_right _ floor) budget
  change B*q ≤ net
  apply Nat.le_of_not_gt
  intro lt
  have hm := Nat.mul_le_mul lt lt
  rw [Nat.succ_mul,Nat.mul_succ] at hm
  omega

-- Conversely, an upper endpoint b makes floor(fees(a)/b) a
-- compulsory charge per copy throughout the interval.
private theorem affordable_mass {D R B net slope : Nat} (hd : 0 < D) (hb : 0 < B)
    (budget : D*B*(B*B) ≤ net*net*R) (room : net ≤ B*slope) :
    B ≤ slope*slope*R/D := by
  apply (Nat.le_div_iff_mul_le hd).2
  apply Nat.le_of_mul_le_mul_right _ (Nat.mul_pos hb hb)
  rw [Nat.mul_comm B D]
  refine Nat.le_trans budget (Nat.le_trans
    (Nat.mul_le_mul_right _ (Nat.mul_le_mul room room)) (Nat.le_of_eq ?_))
  ac_rfl

private structure MassRange where
  lo : Nat
  hi : Nat
  deriving DecidableEq

private def MassRange.contains (i : MassRange) (B : Nat) := i.lo ≤ B ∧ B ≤ i.hi

-- On [a,b], every candidate pays at least fees(a). Use that cost
-- once to bound the minimum affordable mass and again as a per-copy
-- charge at b. Repeat only while an endpoint is changing.
private def MassRange.cut (i : MassRange) (fees : Nat → Nat) (slope D R : Nat) :=
  let cost := fees i.lo
  let need := (rateFloor D R i.lo).val
  let left := ceilRatio cost (max 1 (slope-need))
  let residual := slope - cost/i.hi
  let right := residual*residual*R/D
  MassRange.mk (max i.lo left) (min i.hi right)

private theorem MassRange.cut_keeps (i : MassRange) {fees : Nat → Nat} {slope D R B net : Nat}
    (hd : 0 < D) (hr : 0 < R) (hb : 0 < B)
    (budget : D*B*(B*B) ≤ net*net*R)
    (room : ∀ a, a ≤ B → fees a + net ≤ B*slope)
    (within : i.contains B) : (i.cut fees slope D R).contains B := by
  have pay := room _ within.1
  have need := affordable_slope hr within.1 budget
  have lo : fees i.lo ≤ B*(slope-(rateFloor D R i.lo).val) := by
    rw [Nat.mul_sub]
    omega
  have fee : B*(fees i.lo/i.hi) ≤ fees i.lo := by
    rw [Nat.mul_comm]
    exact Nat.le_trans (Nat.mul_le_mul_left _ within.2) (Nat.div_mul_le_self _ _)
  have hi : net ≤ B*(slope-fees i.lo/i.hi) := by
    rw [Nat.mul_sub]
    omega
  exact ⟨Nat.max_le.mpr ⟨within.1,(ceil_spec (Nat.lt_of_lt_of_le
    (Nat.zero_lt_one) (Nat.le_max_left _ _))).2 _
      (Nat.le_trans lo (Nat.mul_le_mul_left B (Nat.le_max_right _ _)))⟩,
    Nat.le_min.mpr ⟨within.2,affordable_mass hd hb budget hi⟩⟩

private def narrowMass (fees : Nat → Nat) (slope D R : Nat) :
    Nat → MassRange → MassRange
  | 0, i => i
  | fuel+1, i =>
    if i.hi ≤ i.lo then i else
      let next := i.cut fees slope D R
      if i = next then i else narrowMass fees slope D R fuel next

private theorem narrow_keeps {fees : Nat → Nat} {slope D R B net : Nat}
    (hd : 0 < D) (hr : 0 < R) (hb : 0 < B)
    (budget : D*B*(B*B) ≤ net*net*R)
    (room : ∀ a, a ≤ B → fees a + net ≤ B*slope)
    (fuel : Nat) (i : MassRange) (within : i.contains B) :
    (narrowMass fees slope D R fuel i).contains B := by
  induction fuel generalizing i with
  | zero => exact within
  | succ n ih =>
    rw [narrowMass]
    split
    · exact within
    · dsimp only
      split
      · exact within
      · exact ih _ (i.cut_keeps hd hr hb budget room within)

-- For any subinterval [a,b], use the class counts at a and the
-- greatest affordable surplus per copy at b. Neither endpoint has
-- to admit a feasible plan.
private theorem RoundSearch.class_bound (f : RoundSearch) {u v r A H b slope fee : Nat}
    (h : f.feasible u v) (le : (f.bill u).price v ≤ r)
    (samples : A ≤ f.floorBits) (shared : H ≤ f.diagonal)
    (large : f.mass ≤ b) (pay : fee+f.net ≤ f.mass*slope) :
    classCharge f.group f.p A H ≤ b*(slope-fee/b)*(slope-fee/b)*((3+r)*16) := by
  let t := slope-fee/b
  have upper : f.net ≤ f.mass*t := by
    have paid := Nat.le_trans (Nat.mul_le_mul_left (fee/b) large) (Nat.div_mul_le_self _ _)
    unfold t
    rw [Nat.mul_sub,Nat.mul_comm f.mass (fee/b)]
    omega
  apply Nat.le_of_mul_le_mul_right _ f.positive
  refine Nat.le_trans (f.charge_le h le samples shared) (Nat.le_trans
    (Nat.mul_le_mul_right _ (Nat.mul_le_mul upper upper)) ?_)
  refine Nat.le_trans (Nat.le_of_eq ?_) (Nat.mul_le_mul_right _
    (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ large))))
  unfold t
  ac_rfl

-- Keep the same mass and surplus in both factors of the rate test.
-- For m ≤ b and fee+n ≤ m*slope, the endpoint surplus w satisfies
-- b*n ≤ m*w. This compares the two prices without rounding fee/b or
-- discarding the row charge or the surplus in the numerator.
private theorem jointRate {m b n slope fee c row X R : Nat} (pos : 0 < n)
    (large : m ≤ b) (pay : fee+n ≤ m*slope)
    (bound : X*(m*c+row+n) ≤ n*n*R) :
    let w := b*slope-fee
    X*(b*c+row+w) ≤ w*w*R := by
  let w := b*slope-fee
  have top : n ≤ w := by
    have := Nat.le_trans pay (Nat.mul_le_mul_right slope large)
    unfold w
    omega
  have common : b*n ≤ m*w := by
    have h := Nat.mul_le_mul_left b pay
    rw [Nat.mul_add,← Nat.mul_assoc b m,Nat.mul_comm b m,Nat.mul_assoc] at h
    have := Nat.mul_le_mul_right fee large
    unfold w
    rw [Nat.mul_sub]
    omega
  have compare : (b*c+row+w)*n ≤ (m*c+row+n)*w := by
    rw [Nat.add_mul,Nat.add_mul,Nat.add_mul (m*c+row),Nat.add_mul,
      Nat.mul_right_comm b,Nat.mul_right_comm m,Nat.mul_comm w n]
    exact Nat.add_le_add_right (Nat.add_le_add (Nat.mul_le_mul_right c common)
      (Nat.mul_le_mul_left row top)) _
  change X*(b*c+row+w) ≤ w*w*R
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [Nat.mul_assoc]
  refine Nat.le_trans (Nat.mul_le_mul_left X compare) ?_
  rw [← Nat.mul_assoc]
  refine Nat.le_trans (Nat.mul_le_mul_right w bound) ?_
  exact Nat.le_trans (Nat.mul_le_mul_right w (Nat.mul_le_mul_right R
    (Nat.mul_le_mul_right n top))) (Nat.le_of_eq (by ac_rfl))

private def jointCharge (group p A H cap rows b w : Nat) :=
  4*(A*group)*(H*group)*(4*p)*(b*(cap*group*(4*p)) + rows*group*(4*p) + w)

private theorem RoundSearch.joint_bound (f : RoundSearch) {u v r A H b slope fee : Nat}
    (h : f.feasible u v) (le : (f.bill u).price v ≤ r)
    (samples : A ≤ f.floorBits) (shared : H ≤ f.diagonal)
    (large : f.mass ≤ b) (pay : fee+f.net ≤ f.mass*slope) :
    let w := b*slope-fee
    jointCharge f.group f.p A H f.cap f.rowCost b w ≤ w*w*f.budget r := by
  apply jointRate (f.net_pos h) large pay
  rw [show f.mass*(f.cap*f.group*(4*f.p)) + f.rowCost*f.group*(4*f.p) =
      f.base*(4*f.p) by unfold base; simp only [Nat.add_mul]; ac_rfl]
  have outer : A*f.group ≤ f.outer := Nat.mul_le_mul_right _ samples
  have inner : H*f.group ≤ f.inner := Nat.mul_le_mul_right _ shared
  have budget : f.budget ((f.bill u).price v) ≤ f.budget r :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.add_le_add_left le _))
  exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right (4*f.p)
    (Nat.mul_le_mul (Nat.mul_le_mul_left 4 outer) inner)))
    (Nat.le_trans (f.massFloor_le h) (Nat.mul_le_mul_left _ budget))

private def MidpointSeed.possible (s : MidpointSeed) (p r : Nat) (paired : Bool) :=
  let modes := (intervalModes s.depth s.start s.intervals).val
  let singles := modes.count false
  let pairs := if paired then modes.count true else 0
  let group := copyBits s.width
  let slope := s.room p
  fun a b =>
    let (A,H) := intervalCharges s.depth s.intervals singles pairs a
    let fee := s.fees p a
    if paired then
      let w := b*slope-fee
      let cap := s.width.log2*6
      decide (jointCharge group p A H cap (6*s.rows) b w ≤ w*w*((3+r)*16*cap))
    else
      let t := slope - fee/b
      decide (classCharge group p A H ≤ b*t*t*((3+r)*16))

-- Shrink a strip from either end. A failed exclusion halves the
-- strip, while a successful one removes every mass in it at once.
private def trimMass (test : Nat → Nat → Bool) (upper : Bool) :
    Nat → Nat → MassRange → MassRange
  | 0, _, i => i
  | n+1, width, i =>
    if width = 0 ∨ i.hi ≤ i.lo then i else
      let w := min width ((i.hi-i.lo+1)/2)
      let a := if upper then i.hi+1-w else i.lo
      let b := if upper then i.hi else i.lo+w-1
      if test a b then trimMass test upper n (w/2) i
      else trimMass test upper n w
        (if upper then ⟨i.lo,i.hi-w⟩ else ⟨i.lo+w,i.hi⟩)

private theorem trim_keeps {test : Nat → Nat → Bool} {B : Nat}
    (safe : ∀ a b, a ≤ B → B ≤ b → test a b = true)
    (upper : Bool) (fuel width : Nat) (i : MassRange) (h : i.contains B) :
    (trimMass test upper fuel width i).contains B := by
  induction fuel generalizing width i with
  | zero => exact h
  | succ n ih =>
    rw [trimMass]
    split
    · exact h
    · cases upper <;> simp only [Bool.false_eq_true,ite_false,ite_true] <;> split
      · exact ih _ _ h
      · rename_i miss
        apply ih
        unfold MassRange.contains at *
        dsimp only
        refine ⟨?_,h.2⟩
        apply Nat.le_of_not_gt
        exact fun bad => miss (safe _ _ h.1 (by omega))
      · exact ih _ _ h
      · rename_i miss
        apply ih
        unfold MassRange.contains at *
        dsimp only
        refine ⟨h.1,?_⟩
        apply Nat.le_of_not_gt
        exact fun bad => miss (safe _ _ (by omega) h.2)

private structure MassWindow where
  probes : MassRange
  candidates : MassRange

private def MassWindow.contains (w : MassWindow) (B : Nat) :=
  w.probes.contains B ∧ w.candidates.contains B

-- Predict with the coordinate-independent charges. Applying the
-- stronger paired test to the predictor itself moves the secant
-- endpoints, and can lose a good proposal when the bounds improve.
private def MidpointSeed.rangeAt (s : MidpointSeed) (p r : Nat) : MassWindow :=
  let D := massCharge (copyBits s.width) s.intervals p
  let R := (3+r)*16
  let slope := s.room p
  let band := narrowMass (s.fees p) slope D R (bits s.mass)
    ⟨s.minimumMass p,slope*slope*R/D⟩
  let trim := fun paired (i : MassRange) =>
    let test := s.possible p r paired
    let high := trimMass test true (bits s.mass) i.hi i
    trimMass test false (bits s.mass) (max 1 (i.lo/2)) high
  let probes := trim false band
  ⟨probes,trim true probes⟩

private structure MeasuredMass (seed : MidpointSeed) (p B : Nat) where
  search : RoundSearch
  cost : IntervalCost
  large : ∀ u v, search.feasible u v → seed.minimumMass p ≤ B
  within : 0 < seed.depth → 0 < seed.intervals → ∀ u v r, search.feasible u v →
    (search.bill u).price v ≤ r → (seed.rangeAt p r).contains B ∧
      ∀ a b, a ≤ B → B ≤ b → seed.possible p r true a b = true

private def measureMass (p required : Nat) (seed : MidpointSeed) (B : Nat) :
    Option (MeasuredMass seed p B) := do
  let w := seed.width
  let n := w.log2
  let s := seed.rows
  let group := copyBits w
  let quote ← intervalCost seed.depth seed.start seed.intervals B
  let cost := quote.val
  let L := cost.sideLog.val
  have bound : 16*L + intervalLoss seed.depth B*seed.intervals ≤
      gainCeiling seed.depth seed.start seed.intervals * B := by
    rw [(show L = cost.side.log2 from cost.sideLog.property)]
    exact quote.property.1
  let H := (powerWidth cost.words cost.diagonalPower).val +
    3*(powerWidth 4 cost.catalystPower).val
  have shared : H = bits cost.diagonal + 3*bits cost.catalyst := by
    unfold H
    rw [(powerWidth _ _).property,(powerWidth _ _).property]
    rfl
  let degree := fun i =>
    let m := max (w-1) (i*cost.peak)
    bits ((m*(m+1)/2+2)^2)
  let cap := n*6
  if ok : 0 < p ∧ 0 < cap ∧ 0 < B ∧ 0 < L then
    let f : RoundSearch := {
      p, required, cap, group, mass := B, rowCost := 6*s, diagonal := H,
      height := L, degree, samples := cost.samples, sampleWidth := cost.sampleWidth
      floorBits := (cost.sampleWidth 1).val
      lower := by
        intro i hi
        rw [(cost.sampleWidth 1).property]
        have h := cost.lower i hi
        unfold bits
        apply Nat.succ_le_succ
        by_cases zero : cost.samples 1 = 0
        · rw [zero]; exact Nat.zero_le _
        exact (Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.pos_of_ne_zero zero) h))).2
          (Nat.le_trans (Nat.log2_self_le zero) h)
      first := Nat.le_of_eq (cost.sampleWidth 1).property.symm
      grow := by rw [(cost.sampleWidth 1).property]; exact cost.grow
      precision := ok.1, capacity := ok.2.1, width := Nat.succ_pos _, positive := ok.2.2.1
      shared := by rw [shared]; exact Nat.lt_of_lt_of_le (Nat.succ_pos _) (Nat.le_add_right _ _)
      gain := ok.2.2.2 }
    have first : ∀ u v, f.feasible u v → seed.minimumMass p ≤ B :=
      fun _ _ h => seed.mass_needed p B L bound (f.net_pos h)
    have keeps : 0 < seed.depth → 0 < seed.intervals → ∀ u v r, f.feasible u v →
        (f.bill u).price v ≤ r → (seed.rangeAt p r).contains B ∧
      ∀ a b, a ≤ B → B ≤ b → seed.possible p r true a b = true := by
      intro deep hk u v r h le
      have charges := quote.property.2.1 deep
      have lift : ∀ {a b}, a ≤ bits (cost.samples 1) ∧ b ≤ bits cost.diagonal + 3*bits cost.catalyst →
          a ≤ f.floorBits ∧ b ≤ f.diagonal := fun h =>
        ⟨Nat.le_trans h.1 f.first,Nat.le_trans h.2 (Nat.le_of_eq shared.symm)⟩
      obtain ⟨hd, budget⟩ := f.cubic h le hk (lift charges).1 (lift charges).2
      have room : ∀ a, a ≤ B → seed.fees p a + f.net ≤ B*seed.room p := by
        apply seed.allowance bound
        have pos := f.net_pos h
        change f.base*(4*f.p) + f.net ≤ f.height*(9*f.p+1)*16*f.cap
        unfold RoundSearch.net at *
        omega
      have slope : f.net ≤ B*seed.room p :=
        Nat.le_trans (Nat.le_add_left _ _) (room B (Nat.le_refl _))
      have safe : ∀ paired a b, a ≤ B → B ≤ b → seed.possible p r paired a b = true := by
        intro paired a b lo hi
        have charge := lift (quote.property.2.2 a lo)
        cases paired with
        | true => exact decide_eq_true (f.joint_bound h le charge.1 charge.2 hi (room a lo))
        | false =>
          let modes := (intervalModes seed.depth seed.start seed.intervals).val
          have cheap : (intervalCharges seed.depth seed.intervals (modes.count false) 0 a).1 ≤
              f.floorBits := by
            refine Nat.le_trans ?_ charge.1
            unfold intervalCharges
            dsimp only
            rw [Nat.mul_zero, Nat.add_zero]
            exact Nat.le_add_right _ _
          exact decide_eq_true (f.class_bound h le cheap charge.2 hi (room a lo))
      have base : (seed.rangeAt p r).probes.contains B := by
        apply trim_keeps (safe false)
        apply trim_keeps (safe false)
        exact narrow_keeps hd (by omega : 0 < (3+r)*16) ok.2.2.1 budget room _ _
          ⟨first _ _ h,affordable_mass hd ok.2.2.1 budget slope⟩
      refine ⟨⟨base,?_⟩,safe true⟩
      apply trim_keeps (safe true)
      apply trim_keeps (safe true)
      exact base
    return ⟨f,cost,first,keeps⟩
  none

-- A candidate carries its own successful measurement and feasible
-- repetition pair. This connects the plan used for realization to
-- the very same integer bill used for comparisons.
private structure MassChoice (seed : MidpointSeed) (p required : Nat) where
  B : Nat
  large : 64 ≤ B
  m : MeasuredMass seed p B
  measured : measureMass p required seed B = some m
  pick : m.search.Pair

namespace MassChoice
variable {seed : MidpointSeed} {p required : Nat}

private def price (q : MassChoice seed p required) := q.pick.r

private def plan (q : MassChoice seed p required) : MidpointPlan :=
  let pick := q.pick
  let cost := q.m.cost
  let f := q.m.search
  let b := f.bill pick.u
  let credited := BlockBill.returnedBits f.diagonal * pick.u
  let blocks := b.shorten f.p f.required credited pick.v f.capacity
    (Nat.mul_pos f.gain pick.ok.1) pick.ok.2.1 pick.ok.2.2
  ⟨seed.depth,seed.start,seed.intervals,q.B,pick.u,blocks.val,b.price blocks.val,pick.u*cost.peak,
    fun _ => ⟨cost.diagonal,cost.catalyst,cost.side,cost.samples pick.u⟩⟩

private def guess (seed : MidpointSeed) (f : RoundSearch) (_ : Unit) :=
  (blockShape f.p (seed.width.log2) f.mass seed.rows (f.sampleWidth f.mass).val
    f.diagonal f.height f.group (f.degree f.mass) f.required).1

private def tryMass (B : Nat) (h : 64 ≤ B) (m : MeasuredMass seed p B)
    (hm : measureMass p required seed B = some m)
    (best : Option (MassChoice seed p required)) : Option (MassChoice seed p required) := do
  let f := m.search
  let pick ← match best with
    | none => (f.choose (guess seed f ())).val
    | some plan => (f.improveMass (guess seed f) plan.price).val
  return ⟨B,h,m,hm,pick⟩

private def compareAt (q : MassChoice seed p required) (B : Nat) (h : 64 ≤ B) :
    {z : MassChoice seed p required // z.price ≤ q.price ∧
      ∀ a : MassChoice seed p required, a.B = B → z.price ≤ a.price} := by
  cases hm : measureMass p required seed B with
  | none =>
    refine ⟨q,Nat.le_refl _,?_⟩
    rintro ⟨b,_,m,eq,pick⟩ rfl
    rw [eq] at hm
    contradiction
  | some m =>
    let f := m.search
    let x := f.improveMass (guess seed f) q.price
    have best : ∀ a : MassChoice seed p required, a.B = B → a.price < q.price →
        match x.val with
        | none => False
        | some t => t.r ≤ a.price := by
      rintro ⟨b,hb,s,eq,pick⟩ rfl cheaper
      rw [hm] at eq
      cases Option.some.inj eq
      change pick.r < q.price at cheaper
      rw [pick.exactPrice] at cheaper
      have win := x.property pick.u pick.v pick.ok cheaper
      cases e : x.val with
      | none => rw [e] at win; exact win
      | some t =>
        rw [e] at win
        change t.r ≤ pick.r
        rw [pick.exactPrice]
        exact win
    cases e : x.val with
    | none =>
      refine ⟨q,Nat.le_refl _,fun a ha => Nat.le_of_not_lt fun lt => ?_⟩
      have win := best a ha lt
      rw [e] at win
      exact win
    | some t =>
      by_cases less : t.r < q.price
      · refine ⟨⟨B,h,m,hm,t⟩,Nat.le_of_lt less,fun a ha => ?_⟩
        by_cases lt : a.price < q.price
        · have win := best a ha lt
          rw [e] at win
          exact win
        exact Nat.le_trans (Nat.le_of_lt less) (Nat.le_of_not_lt lt)
      · refine ⟨q,Nat.le_refl _,fun a ha => Nat.le_of_not_lt fun lt => ?_⟩
        have win := best a ha lt
        rw [e] at win
        exact less (Nat.lt_of_le_of_lt win lt)

private theorem competitive (a q : MassChoice seed p required) (hd : 0 < seed.depth)
    (hk : 0 < seed.intervals) (lt : a.price < q.price) :
    (seed.rangeAt p (q.price-1)).contains a.B ∧
      ∀ l r, l ≤ a.B → a.B ≤ r → seed.possible p (q.price-1) true l r = true := by
  apply a.m.within hd hk _ _ _ a.pick.ok
  rw [← a.pick.exactPrice]
  change a.price ≤ q.price-1
  omega

-- Split only intervals whose common price test still permits a
-- strict improvement. The right child inherits any better incumbent
-- obtained in the left child. The depth is logarithmic in the span.
private def search (hd : 0 < seed.depth) (hk : 0 < seed.intervals) :
    (fuel l r : Nat) → 64 ≤ l → r-l < 2^fuel → (q : MassChoice seed p required) →
    {z : MassChoice seed p required // z.price ≤ q.price ∧
      ∀ a : MassChoice seed p required, l ≤ a.B → a.B ≤ r → z.price ≤ a.price}
  | 0,l,r,low,span,q => by
    rw [Nat.pow_zero] at span
    let z := q.compareAt l low
    exact ⟨z.val,z.property.1,fun a lo hi => z.property.2 a (by omega)⟩
  | n+1,l,r,low,span,q => by
    by_cases empty : r < l
    · exact ⟨q,Nat.le_refl _,fun a lo hi => by omega⟩
    by_cases one : r = l
    · let z := q.compareAt l low
      exact ⟨z.val,z.property.1,fun a lo hi => z.property.2 a (by omega)⟩
    by_cases keep : seed.possible p (q.price-1) true l r = true
    · rw [Nat.pow_succ] at span
      let mid := (l+r)/2
      have halves : mid-l < 2^n ∧ r-(mid+1) < 2^n ∧ 64 ≤ mid+1 := by
        unfold mid
        exact ⟨by omega,by omega,by omega⟩
      let x := search hd hk n l mid low halves.1 q
      let y := search hd hk n (mid+1) r halves.2.2 halves.2.1 x.val
      refine ⟨y.val,Nat.le_trans y.property.1 x.property.1,?_⟩
      intro a lo hi
      by_cases left : a.B ≤ mid
      · exact Nat.le_trans y.property.1 (x.property.2 a lo left)
      exact y.property.2 a (by omega) hi
    · exact ⟨q,Nat.le_refl _,fun a lo hi => Nat.le_of_not_lt fun lt =>
        keep ((a.competitive q hd hk lt).2 l r lo hi)⟩

-- Once any feasible quote is known, the interval proof excludes
-- every mass outside this window, even if the predictor skipped it.
private def minimum (q : MassChoice seed p required) (hd : 0 < seed.depth)
    (hk : 0 < seed.intervals) :
    {z : MassChoice seed p required // ∀ a : MassChoice seed p required, z.price ≤ a.price} := by
  let i := (seed.rangeAt p (q.price-1)).candidates
  let l := max 64 i.lo
  let z := search hd hk (bits (i.hi-l)) l i.hi (Nat.le_max_left _ _) Nat.lt_log2_self q
  refine ⟨z.val,fun a => ?_⟩
  by_cases better : a.price < q.price
  · have loc : i.contains a.B := (a.competitive q hd hk better).1.2
    exact z.property.2 a (Nat.max_le.mpr ⟨a.large,loc.1⟩) loc.2
  exact Nat.le_trans z.property.1 (Nat.le_of_not_lt better)
end MassChoice

-- Use two measured rate surpluses to predict the next mass. If the
-- surplus were a*B-b and both charges proportional to B, the price
-- floor would scale as B^3/(a*B-b)^2 with minimum at 3*b/a.
-- This locates candidates only. Never extrapolate an exclusion.
private def projectMass (x y : Nat × Nat) : Nat :=
  let (lo,hi) := if x.1 < y.1 then (x,y) else (y,x)
  let delta := hi.2-lo.2
  max 64 (ceilRatio (3*(lo.1*delta-lo.2*(hi.1-lo.1))) delta)

-- Outside the competitive range only the side is needed for the
-- next prediction. Skip factorisation, sampling and repetition search.
private def probeSurplus (p : Nat) (seed : MidpointSeed) (B : Nat) :=
  let t := intervalCounts seed.depth B
  let L := (intervalLog t seed.intervals (seed.start^(2*B))).val
  let cap := seed.width.log2*6
  L*(9*p+1)*16*cap - (B*cap+6*seed.rows)*copyBits seed.width*(4*p)

private def predictMass (p required : Nat) (seed : MidpointSeed) :
    Option (MassChoice seed p required) := Id.run do
  let mut best : Option (MassChoice seed p required) := none
  let mut prev : Option (Nat × Nat) := none
  let first := max 64 (seed.minimumMass p)
  let mut B := max first seed.mass
  let mut range : Option MassWindow := none
  let mut seen := #[]
  for _ in [:bits seed.mass] do
    if seen.contains B then break
    seen := seen.push B
    let mut net := 0
    if range.all (fun w => decide (w.candidates.lo ≤ B ∧ B ≤ w.candidates.hi)) then
      let some ⟨measured,hm⟩ := (measureMass p required seed B).attach | break
      let f := measured.search
      if h : 64 ≤ B then
        if let some plan := MassChoice.tryMass B h measured hm best then
          if best.all (fun old => plan.price < old.price) then
            best := some plan
            if range.isNone ∧ 0 < seed.depth ∧ 0 < seed.intervals then
              range := some (seed.rangeAt p (plan.price-1))
      net := f.net
    else
      net := probeSurplus p seed B
    let current := (B,net)
    let next := match prev with
      | none => if net = 0 then 2*B else max 64 (B/2)
      | some last => projectMass last current
    prev := some current
    B := max first next
    if let some window := range then
      let band := window.probes
      if band.hi < max first band.lo then break
      B := max band.lo (min B band.hi)
  return best

private def refineMidpoint (p required : Nat) (seed : MidpointSeed) :
    Option MidpointPlan := do
  let q ← predictMass p required seed
  if hd : 0 < seed.depth then
    if hk : 0 < seed.intervals then
      return (q.minimum hd hk).val.plan
  none

-- A logarithmic seed chooses the path and the initial mass. It never
-- supplies the repetition counts or the rank ceiling of an offer.
private def midpointPrice (p required depth x k s w : Nat) : Option MidpointSeed := do
  let t := 2^depth
  let n := w.log2
  let group := copyBits w
  -- The row rate is x*((t+2)/t)^k. Measure the squared gain and
  -- the rank in sixteenths of a bit, rounding in opposite directions.
  let gain := ((x*(t+2)^k)^32).log2 - 32*depth*k
  let margin := gain*(9*p+1) - 4*p*group
  guard (0 < margin)
  -- Allow one logarithmic loss per active split in the initial guess.
  -- With two independent repetition counts the continuous price is
  -- proportional to B/(1-loss/B)^2, minimised at three times the loss.
  let charge := ceilRatio (4*p*group*(6*s)) (6*n)
  let slope := 16*(9*p+1)*k*(depth+1)
  let mut B := 64
  for _ in [:bits (slope+charge)] do
    let next := 3*ceilRatio (slope*bits (B+1)+charge) margin
    if next ≤ B then break
    B := next
  let L := gain*B/16 - k*(depth+1)*bits (B+1)
  guard (0 < L)
  -- A copy stage costs at most 6B. Binary labels have at most
  -- 2^B words and separation is quadratic in that count. Allow
  -- one pair for each bisection and one for its initial tripling.
  let q := bits B + 5 + 2*B
  let A := 1 + k*(depth+1)*(bits (1+6*B*B)+q)
  let H := 16*s*B+4
  let degree := 4*(max (bits w) q + 1)
  let (u,v) := blockShape p n B s A H L group degree required
  let reserve := ceilRatio ((A+6*s*u)*v + H*u) (6*n)
  let r := rankBits group degree (B*(u*v)+reserve)
  guard (1 ≤ u ∧ u ≤ B ∧ required ≤ L*(u*v) ∧ (3+r)*(4*p) ≤ L*(u*v)*(9*p+1))
  return ⟨depth,x,k,B,s,w,r⟩

-- Track the two axes and the number of rows without constructing
-- the interpolation tables. Quote geometrically spaced prefixes.
private def midpointPath (p limit required : Nat) : Option MidpointPlan := Id.run do
  let mut best := none
  let mut price := 0
  for depth in [1:(bits p + 2)/2 + 1] do
    let t := 2^depth
    let x := max 3 (t-1)
    let mut a := x
    let mut b := 1
    let mut s := 1
    let mut next := 1
    for k in [1:limit*t+1] do
      let z := ShortRecipe.alignedAxis a b t
      let y := b+(2*b+z-1)/t
      s := s + (if a = z then 0 else 1) + depth + 1
      let w := z+y-1
      if limit < bits w then break
      if k = next then
        next := next*2
        if let some plan := midpointPrice p required depth x k s w then
          if price = 0 ∨ plan.price < price then
            best := some plan
            price := plan.price
      a := y
      b := z
      s := s+1
  return best.bind (refineMidpoint p required)

-- Price the exact diagonal separately from the six convolution axes.
-- One rounding per 128 copies suffices for the latter. In particular
-- the last partially occupied copy of the reserve is never charged as
-- a whole convolution. The degree still pays for both basis indices.
private def rowBits (w copies reserve degree : Nat) :=
  ceilRatio (bits (w^(6*128))*copies) 128 + bits reserve + bits (degree*degree)

private theorem rowBits_bound (w copies reserve degree : Nat) :
    reserve*w^(6*copies)*(degree*degree) ≤ 2^rowBits w copies reserve degree := by
  unfold rowBits
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_comm reserve]
  refine Nat.mul_le_mul (Nat.mul_le_mul ?_ (fitsBits _)) (fitsBits _)
  apply (Nat.pow_le_pow_iff_left (by decide : 128 ≠ 0)).mp
  rw [← Nat.pow_mul, ← Nat.pow_mul,
    show 6*copies*128 = 6*128*copies by omega,Nat.pow_mul w]
  have h := Nat.pow_le_pow_left (fitsBits (w^(6*128))) copies
  rw [← Nat.pow_mul 2] at h
  exact Nat.le_trans h (Nat.pow_le_pow_right (by decide) (ceil_spec (by decide : 0 < 128)).1)

-- Bracket the powers using their leading limbs. Use lower endpoints
-- for side gains and upper endpoints for sample costs. Only the actual
-- short-convolution schedule can certify a proposed grid.
private def sampleCeiling (x k : Nat) :=
  let shift := x.log2 - 24
  let leading := (x >>> shift) + (if shift = 0 then 0 else 1)
  shift*k + bits (leading^k)

private def returnedGrid (p w x k seed required stop step : Nat) : Nat × GridPlan × Nat := Id.run do
  let width := bits (w^(6*128))
  let s := 2*k+1
  let unit := 4*p*128
  let mut groups := 1
  let mut best : Nat × GridPlan := (seed,⟨0,0,0⟩)
  let mut price := stop
  let primes := trialDivisors (seed*4/3+1)
  for B in [1:seed*4/3+2] do
    let middle := B/3
    let outer := B-middle
    groups := groups*B / (if B%3 = 0 then middle else outer)
    if B < max 64 (seed/2) then continue
    if price ≠ 0 ∧ price ≤ ceilRatio (width*B) 128 then break
    if B % step ≠ 0 then continue
    let gain := groups * 2^outer
    let L := powerBits x (2*B) + powerBits gain (2*k) - 2
    let net := L*(9*p+1)*128 - (B*width+6*s*128)*(4*p)
    if net = 0 then continue
    let H := bits (groups^6) + 3
    let credit := BlockBill.returnedBits H
    -- Each paid interpolation level includes at least this many
    -- sample bits even before balancing the two label coordinates.
    let low := ((6*B+1).log2 + groups.log2)*k
    if price ≠ 0 ∧ price ≤ ceilRatio (width*B*ceilRatio (unit*low) net) 128 then continue
    let split := wordCoordinates primes groups
    let D := min (separationDegree (groups-1))
      (separationDegree split.1 + separationDegree split.2)
    let high := max (6*B) D
    let first := max 1 (ceilRatio (unit*((6*B+1).log2 + (D+1).log2)*k) net)
    let last := min B (4*first+4)
    for u in [first:last+1] do
      -- Even one block has to pay for its B*u copies.
      if price ≠ 0 ∧ price ≤ ceilRatio (width*B*u) 128 then break
      let minSamples := ((1+6*B*u).log2+(1+D*u).log2)*k
      let margin := net*u - unit*minSamples
      if margin = 0 then continue
      let residue := ((H-3)*unit-credit*(9*p+1)*128)*u
      let vFloor := max 1 (ceilRatio residue margin)
      if price ≠ 0 ∧ price ≤ ceilRatio (width*B*u*vFloor) 128 then continue
      let A := sampleCeiling ((1+6*B*u)*(1+D*u)) k
      if net*u ≤ unit*A then continue
      let m := max (w-1) (u*high)
      let degree := bits ((m*(m+1)/2+2)^2)
      -- At capacity one and group width sixteen the bill is in
      -- bits. Here c = 1, so the three bits for c can be omitted.
      let b : BlockBill := ⟨1,16,degree,ceilRatio (width*B*u) 128,
        A+6*s*u,(H-3)*u,L*u⟩
      if h : 0 < b.capacity ∧ 0 < b.height ∧ 0 < b.margin p then
        let lower := max 1 (ceilRatio (b.intercept p-credit*u*(9*p+1)*16) (b.margin p))
        if price ≠ 0 ∧ price ≤ b.price lower then continue
        let v := (b.leastCovered p required (credit*u) h.1 h.2.1 h.2.2).val
        let cost := b.price v
        if price = 0 ∨ cost < price then
          best := (B,⟨u*high,u,v⟩)
          price := cost
  return (best.1,best.2,if price = stop then 0 else price)

-- Track the two live widths. For a fixed starting width successive
-- long sides satisfy L' = L + 3*S - 1, with S' = L. The order
-- certifies the path but no longer prices the tensor.
private def triplePath (p limit required : Nat) : Option (Nat × Nat × Nat × Nat × GridPlan × Nat) := Id.run do
  -- Tripling.priceRejected rules out the initial quotes used here.
  if 8 ≤ p then return none
  let mut paths := #[]
  let mut price := 0
  -- Increasing x improves the baseline but also makes both axes
  -- wider. Try small baselines independently of the order boundary.
  for x in [1:Tripling.lastStart+1] do
    let mut state := Tripling.initial x
    let mut n := 16
    for k in [1:2*limit+1] do
      state := Tripling.next state
      -- A step grows the long side by at most four.
      for _ in [:2] do
        if limit < n ∨ Tripling.fits state n then break
        n := n+1
      if limit < n then break
      if ¬Tripling.fastEnough state n then continue
      let w := Tripling.width state
      let quote := Tripling.quote state p k required
      let upper := max (16*w.log2) (40*(2*k))
      let mut seed := 0
      let mut estimate := 0
      let mut B := upper
      for _ in [:upper] do
        if B < max 64 n then break
        if let some cost := quote B then
          if seed = 0 ∨ cost < estimate then
            seed := B
            estimate := cost
        B := B*3/4
      if seed ≠ 0 then
        paths := paths.push (n,x,k,w,seed,estimate)
        if price = 0 ∨ estimate < price then price := estimate
  -- Integer repetition counts can reverse the ordering of close paths.
  -- Refine contenders within ten percent of the leading estimate.
  let mut best := none
  let mut rank := 0
  for (n,x,k,w,seed,estimate) in paths do
    if 10*estimate > 11*price then continue
    let (B,grid,cost) := refineBlock p w x k seed required
    if cost ≠ 0 ∧ (rank = 0 ∨ cost < rank) then
      best := some (n,x,k,B,grid,cost)
      rank := cost
  -- A recovered side can make a shorter path competitive even
  -- when it missed the original ten-percent shortlist.
  for (n,x,k,w,seed,estimate) in paths do
    if estimate > 2*price then continue
    let stride := max 1 (seed/192)
    let (B,grid,cost) := returnedGrid p w x k seed required rank stride
    if cost ≠ 0 then
      best := some (n,x,k,B,grid,cost)
      rank := cost
  -- For large search windows first sample masses on a coarse grid,
  -- then revisit the winning path at unit spacing.
  if let some (n,x,k,winner,_,_) := best then
    if 384 ≤ winner then
      let w := Tripling.width (Tripling.run (Tripling.initial x) k)
      let (B,grid,cost) := returnedGrid p w x k winner required rank 1
      if cost ≠ 0 then best := some (n,x,k,B,grid,cost)
  return best

namespace Rectangle
open SquarePowerRates.UpperConstruction ScheduleData CatalyticInduction StageExactification
open TensorData TensorCalculus ScalarAlgebra PackedRestrictions PolynomialGrowth.FiniteConvolutionRank
open FiniteData (finValue finValue_injective)
local notation "Ix" => FiniteData.Fin
local notation "fpow" => FiniteData.pow
local notation "fmul" => FiniteData.mul
local notation "fadd" => FiniteData.add
variable {K : Type} (R : CommRing K)

private abbrev Rows (T : TensorRep K) (r : Nat) :=
  RankDecomposition K (Ix (xDim K T)) (Ix (yDim K T)) (Ix (zDim K T)) R (repTensor K T) r

private def reserveRows (r : Nat) : Rows R (packedDiagonal K R r) r := by
  apply rankRowsForTheActualPackedCoordinateTensor
  let d := delta K R r
  refine ⟨d, d, d, ?_⟩
  intro x y z
  unfold sumRankOne rankOne
  rw [sum_single K R r x _ (by
    intro j hj
    dsimp only [d]
    rw [(delta_spec K R r j x).2 hj, zero_mul, zero_mul])]
  dsimp only [d]
  rw [(delta_spec K R r x x).1 rfl, one_mul]
  unfold diagonal delta
  cases finEqual r x y
  · exact (zero_mul K R _).symm
  · exact (one_mul K R _).symm

private abbrev Separation (n : Nat) (nodes : Ix n → K) :=
  (i j : Ix n) → (i = j → False) → UnitWitness K R (add K R (nodes j) (neg K R (nodes i)))

-- Here a and b are the largest input degrees. The product has degree
-- at most a+b, so one grid of a+b+1 nodes recovers every coefficient.
private def convolutionRows (a b : Nat) (nodes : Ix (fadd a b).succ → K)
    (sep : Separation R _ nodes) : Rows R (packedBalancedFirstCycle K R a b) (fadd a b).succ := by
  let w := (fadd a b).succ
  let inv := lagrangeInverseFactorsFromUnits K R w nodes sep
  let weights := lagrangeRows K R w nodes inv
  refine ⟨fun i x => pow K R (nodes i) (finValue _ x),
    fun i y => pow K R (nodes i) (finValue _ y), fun i z => weights z i, ?_⟩
  intro x y z
  let degree := fadd (finValue _ x) (finValue _ y)
  have bound : FiniteData.NatLT degree w := .succLE _ _ (FiniteData.natAddMono _ _ _ _
    (FiniteData.natLE_succ_inv _ _ (FiniteData.finValue_lt _ x))
    (FiniteData.natLE_succ_inv _ _ (FiniteData.finValue_lt _ y)))
  let values := fun i => pow K R (nodes i) degree
  let coeff := fun j => sum K R w fun i => mul K R (weights j i) (values i)
  let unit := fun i j h => unitWitness_isUnit K R _ (sep i j h)
  have recovery := bounded_interpolation_unique K R w nodes unit coeff
    (fun j => convolutionDegreeCoefficient K R degree (finValue w j))
    (fun i => (lagrange_synthesis_evaluation K R w nodes weights
      (lagrangeRowsCardinal K R w nodes inv (lagrangeInverseFactorsUnitLaw K R w nodes sep))
      values i).trans (bounded_monomial_evaluation K R w degree bound (nodes i)).symm) z
  refine recovery.symm.trans (sum_congr K R w _ _ ?_)
  intro i
  dsimp only [values, degree, rankOne]
  rw [pow_add, mul_comm]

private def rotate {X Y Z : Type} {T : Tensor K X Y Z} {r : Nat}
    (rows : RankDecomposition K X Y Z R T r) :
    RankDecomposition K Y Z X R (fun y z x => T x y z) r := by
  obtain ⟨u,v,w,h⟩ := rows
  refine ⟨v,w,u,fun y z x => (h x y z).trans (sum_congr K R r _ _ ?_)⟩
  intro i
  unfold rankOne
  rw [mul_assoc, mul_comm]

-- Evaluate the two linear polynomials at zero, infinity and one.
-- Subtract the two endpoint products to recover the middle coefficient.
-- All three maps work over the ground ring, including characteristic two.
private def linearRows : Rows R (packedBalancedFirstCycle K R 1 1) 3 := by
  let input := fun t : Ix 3 => fun i : Ix 2 =>
    if finValue 3 t = 2 ∨ finValue 3 t = finValue 2 i then one K R else zero K R
  let output := fun t : Ix 3 => fun i : Ix 3 =>
    if finValue 3 i = 1 then
      if finValue 3 t = 2 then one K R else neg K R (one K R)
    else if 2 * finValue 3 t = finValue 3 i then one K R else zero K R
  refine ⟨input,input,output,?_⟩
  intro x y z
  let term := fun i => mul K R (mul K R (input i x) (input i y)) (output i z)
  change convolutionDegreeCoefficient K R (fadd (finValue 2 x) (finValue 2 y)) (finValue 3 z) =
    add K R (term (.fzero 2)) (add K R (term (.fsucc 2 (.fzero 1)))
      (add K R (term (.fsucc 2 (.fsucc 1 (.fzero 0)))) (zero K R)))
  have two (i : Ix 2) : i = .fzero 1 ∨ i = .fsucc 1 (.fzero 0) := by
    cases i with
    | fzero => exact .inl rfl
    | fsucc _ i =>
      cases i with
      | fzero => exact .inr rfl
      | fsucc _ i => exact nomatch i
  have three (i : Ix 3) : i = .fzero 2 ∨ i = .fsucc 2 (.fzero 1) ∨
      i = .fsucc 2 (.fsucc 1 (.fzero 0)) := by
    cases i with
    | fzero => exact .inl rfl
    | fsucc _ i => rcases two i with rfl | rfl <;> simp
  have val (n : Nat) (i : Ix n) : finValue _ (.fsucc n i) = (finValue n i).succ := rfl
  have zval (n : Nat) : finValue _ (.fzero n) = 0 := rfl
  dsimp only [term]
  rcases two x with rfl | rfl <;> rcases two y with rfl | rfl <;>
    rcases three z with rfl | rfl | rfl <;>
    simp [input,output,val,zval,bookAdd_eq,zero_mul,one_mul,add_zero,zero_add,neg_add] <;> rfl

-- The restriction selects one coordinate of each cyclic factor.
-- Apply these three index maps to the rows directly, avoiding a dense
-- sum against a delta function for every coefficient lookup.
private def middleRows (a : Nat)
    (row : Rows R (packedBalancedFirstCycle K R a a) (fadd a a).succ) :
    ProgramConstruction.MatrixRankDecomposition K R a.succ a.succ a.succ
      (fmul (fmul (fadd a a).succ (fadd a a).succ) (fadd a a).succ) := by
  let twice := productDecomposition K _ _ _ _ _ _ R _ _ _ _ row (rotate R row)
  let rows := productDecomposition K _ _ _ _ _ _ R _ _ _ _ twice (rotate R (rotate R row))
  let rev := fun i => (finiteComplementBelowNaturalCut a i).1
  let mid := (middleIndexOfBalancedConvolution a).1
  refine ⟨fun t x => rows.1 t ⟨⟨x.2,rev x.1⟩,mid⟩,
    fun t y => rows.2.1 t ⟨⟨rev y.1,mid⟩,y.2⟩,
    fun t z => rows.2.2.1 t ⟨⟨mid,z.1⟩,rev z.2⟩,?_⟩
  intro x y z
  refine Eq.trans ?_ (rows.2.2.2 ⟨⟨x.2,rev x.1⟩,mid⟩ ⟨⟨rev y.1,mid⟩,y.2⟩ ⟨⟨mid,z.1⟩,rev z.2⟩)
  let test := fun i j => convolutionDegreeCoefficient K R
    (fadd (finValue a.succ i) (finValue a.succ (rev j))) (finValue _ mid)
  change _ = mul K R (mul K R (test x.2 y.1) (test z.1 x.1)) (test y.2 z.2)
  rw [mul_assoc, mul_comm K R (test z.1 x.1), ← mul_assoc]
  unfold test rev mid
  rw [balancedConvolutionAtItsMiddleIsTheEqualityTest, balancedConvolutionAtItsMiddleIsTheEqualityTest,
    balancedConvolutionAtItsMiddleIsTheEqualityTest, multiplyTheThreeMatrixEntryTests]
  rfl

-- Two of the three cyclic factors have already been restricted
-- to equality tests. Expand each such test with one row per index
-- before tensoring to avoid interpolating unused degrees.
private def rowSelector (n : Nat) :
    RankDecomposition K (Ix n) Unit (Ix n) R (fun x _ z => delta K R n z x) n := by
  let d := delta K R n
  refine ⟨d,fun _ _ => one K R,d,?_⟩
  intro x _ z
  unfold sumRankOne rankOne
  rw [sum_single K R n z _ (by
    intro j hj
    dsimp only [d]
    rw [(delta_spec K R n j z).2 hj,mul_zero])]
  dsimp only [d]
  rw [(delta_spec K R n z z).1 rfl,mul_one,mul_one]

private def columnSelector (n : Nat) :
    RankDecomposition K Unit (Ix n) (Ix n) R (fun _ y z => delta K R n y z) n := by
  let d := delta K R n
  refine ⟨fun _ _ => one K R,d,d,?_⟩
  intro _ y z
  unfold sumRankOne rankOne
  rw [sum_single K R n y _ (by
    intro j hj
    dsimp only [d]
    rw [(delta_spec K R n j y).2 hj,one_mul,zero_mul])]
  dsimp only [d]
  rw [(delta_spec K R n y y).1 rfl,one_mul,one_mul]

private def contractedRows (a : Nat)
    (row : Rows R (packedBalancedFirstCycle K R a a) (fadd a a).succ) :
    ProgramConstruction.MatrixRankDecomposition K R a.succ a.succ a.succ
      (fmul (fmul (fadd a a).succ a.succ) a.succ) := by
  let twice := productDecomposition K _ _ _ _ _ _ R _ _ _ _ row (rowSelector R a.succ)
  let rows := productDecomposition K _ _ _ _ _ _ R _ _ _ _ twice (columnSelector R a.succ)
  let rev := fun i => (finiteComplementBelowNaturalCut a i).1
  let mid := (middleIndexOfBalancedConvolution a).1
  refine ⟨fun t x => rows.1 t ⟨⟨x.2,x.1⟩,()⟩,
    fun t y => rows.2.1 t ⟨⟨rev y.1,()⟩,y.2⟩,
    fun t z => rows.2.2.1 t ⟨⟨mid,z.1⟩,z.2⟩,?_⟩
  intro x y z
  refine Eq.trans ?_ (rows.2.2.2 ⟨⟨x.2,x.1⟩,()⟩ ⟨⟨rev y.1,()⟩,y.2⟩ ⟨⟨mid,z.1⟩,z.2⟩)
  change _ = mul K R (mul K R (convolutionDegreeCoefficient K R
    (fadd (finValue a.succ x.2) (finValue a.succ (rev y.1))) (finValue _ mid))
    (delta K R a.succ z.1 x.1)) (delta K R a.succ y.2 z.2)
  unfold rev mid delta
  rw [balancedConvolutionAtItsMiddleIsTheEqualityTest,mul_assoc, mul_comm K R (XMLPrimitives.ifThenElse (finEqual a.succ z.1 x.1) _ _),
    ← mul_assoc,multiplyTheThreeMatrixEntryTests]
  rfl

private def threeRows (a b : Nat) (nodes : Ix (fadd a b).succ → K)
    (sep : Separation R _ nodes) :=
  let u := convolutionRows R a b nodes sep
  let v := rotate R u
  let w := rotate R v
  composeRankRowsForTheActualPackedProduct K R _ (packedBalancedThirdCycle K R a b) _ _
    (composeRankRowsForTheActualPackedProduct K R (packedBalancedFirstCycle K R a b)
      (packedBalancedSecondCycle K R a b) _ _ u v) w

-- Both orders of the two inputs use the same grid. Each cyclic
-- permutation reuses its three coefficient maps in the new order.
private def sixRows (a b : Nat) (nodes : Ix (fadd a b).succ → K)
    (sep : Separation R _ nodes) : Rows R (packedBalancedRow K R a b) (fpow (fadd a b).succ 6) := by
  have reverse := threeRows R b a
  rw [FiniteData.add_comm b a] at reverse
  have rows := composeRankRowsForTheActualPackedProduct K R _ _ _ _
    (threeRows R a b nodes sep) (reverse nodes sep)
  have price (w : Nat) : fmul (fmul (fmul w w) w) (fmul (fmul w w) w) = fpow w 6 := by
    simp only [bookMul_eq,bookPow_eq]
    rw [show (6 : Nat) = 3+3 by rfl, Nat.pow_add, Nat.pow_succ, Nat.pow_two]
  rw [price] at rows
  exact rows

private def restrictRows (T : TensorRep K) (r side : Nat)
    (rows : Rows R T r) (res : PackedRestriction K R T (packedSquare K R side)) :
    ProgramConstruction.MatrixRankDecomposition K R side side side r := by
  let e := FiniteData.enumProduct _ _ (FiniteData.enumFin side) (FiniteData.enumFin side)
  exact rankRowsOfAPackedCoordinateTensorGiveRankRowsInTheOriginalFiniteSideTypes K _ _ _ R e e e
    (ProgramConstruction.matrixCoefficientTensor K R side side side) r
    (restrictionDecomposition K _ _ _ _ _ _ R (FiniteData.enumFin (xDim K T))
      (FiniteData.enumFin (yDim K T)) (FiniteData.enumFin (zDim K T)) (repTensor K T)
      (repTensor K (packedSquare K R side)) r res rows)

-- Supply the sampling and catalyst budget as a diagonal alongside
-- the actual convolution copies. We charge one rank row per
-- diagonal entry, using reserveRows.
private def withReserve (T : TensorRep K) (B total capacity : Nat) :=
  packedProduct K R (packedDiagonal K R capacity) (packedCopies K R (packedCopies K R T B) total)

private def blockRows (a b B total capacity : Nat) (nodes : Ix (fadd a b).succ → K)
    (sep : Separation R _ nodes) :
    Rows R (withReserve R (packedBalancedRow K R a b) B total capacity)
      (capacity * (fadd a b).succ^(6*(B*total))) := by
  let w := (fadd a b).succ
  let T := packedBalancedRow K R a b
  let u := rankRowsForAllActualPackedPowers K R T _ B (sixRows R a b nodes sep)
  let v := rankRowsForAllActualPackedPowers K R (packedCopies K R T B) _ total u
  have rows := composeRankRowsForTheActualPackedProduct K R _ _ _ _
    (reserveRows R capacity) v
  have price : fmul capacity (fpow (fpow (fpow w 6) B) total) =
      capacity * w^(6*(B*total)) := by
    simp only [bookMul_eq, bookPow_eq, ← Nat.pow_mul, Nat.mul_assoc]
  rw [price] at rows
  exact rows

private def copiesAt {n : Nat} (j : Ix n) (B : Nat) (i : Ix n) :=
  if finValue n i = finValue n j then B else 0

private theorem countCopies {n : Nat} (j : Ix n) (B : Nat) :
    FiniteData.sumNat n (copiesAt j B) = B := by
  have empty {m : Nat} (f : Ix m → Nat) (h : ∀ i, f i = 0) :
      FiniteData.sumNat m f = 0 := by
    induction m with
    | zero => exact FiniteData.sumNat_zero _
    | succ m ih =>
      rw [FiniteData.sumNat_succ, h, FiniteData.zero_add]
      exact ih _ (fun i => h (.fsucc m i))
  suffices ∀ f : Ix n → Nat, f j = B → (∀ i, (i = j → False) → f i = 0) →
      FiniteData.sumNat n f = B from this _ (ite_eq_left rfl)
        (fun i h => ite_eq_right fun e => h (finValue_injective n i j e))
  induction j with
  | fzero m =>
    intro f hit miss
    rw [FiniteData.sumNat_succ, hit, empty _ (fun i => miss (.fsucc m i) (by intro e; cases e)),
      FiniteData.add_zero]
  | fsucc m j ih =>
    intro f hit miss
    rw [FiniteData.sumNat_succ, miss (.fzero m) (by intro e; cases e), FiniteData.zero_add]
    exact ih (fun i => f (.fsucc m i)) hit
      (fun i h => miss (.fsucc m i) (fun e => h (by cases e; rfl)))

private def toMixed {n : Nat} (rs : Ix n → RecipeRow) (j : Ix n) (B : Nat) :
    PackedRestriction K R
      (packedCopies K R (packedBalancedRow K R (FiniteData.pred (rs j).1)
        (FiniteData.pred (rs j).2.1)) B)
      (mixedPackedConvolutions K R n rs (copiesAt j B)) := by
  let seed := packedBalancedRow K R (FiniteData.pred (rs j).1) (FiniteData.pred (rs j).2.1)
  let attach := attachTheUnitAfterATerminalCopyFamily K R seed B
  let start := packedProductRestriction K R _ _ _ _
    (packedRestrictionIdentity K R (packedCopies K R seed B))
    (insertTheFullMixedTensorWithNoCopies K R n rs)
  refine packedRestrictionCompose K R _ _ _ (packedRestrictionCompose K R _ _ _ attach start)
    (insertCopiesIntoTheReceivingMixedTensorRow K R n rs (fun _ => 0) (copiesAt j B) j B ?_ ?_)
  · simp only [copiesAt, ite_true, FiniteData.zero_add]
  · exact fun i h => ite_eq_right fun e => h (finValue_injective n i j e)

private def samples {B n steps s d c t : Nat} {T : TensorRep K}
    (g : MeasuredGeometry B K R n steps s d c t T) (u : Nat) :=
  scheduleProduct g.1 fun i => (fmul u (g.2.2.2.2.1 i).1).succ

private def sampleStages {B n steps s d c t : Nat} {T : TensorRep K}
    (g : MeasuredGeometry B K R n steps s d c t T) (u : Nat)
    {limit : Nat}
    (fits : ∀ i, FiniteData.NatLE (fmul u (g.2.2.2.2.1 i).1) limit)
    (nodes : Ix limit.succ → K)
    (units : ∀ i, UnitWitness K R (nodes i)) (sep : Separation R _ nodes) :=
  let stages := g.2.1
  let polynomials := g.2.2.2.2.1
  foldStageReserves K R g.1 (fun i => packedCopies K R (stages i) u)
    (fun i => (fmul u (polynomials i).1).succ) fun i => by
      let stage := polynomials i
      let length := limit.succ
      let count := (fmul u stage.1).succ
      have le : FiniteData.NatLE count length :=
        .succLE _ _ (fits i)
      let idx := fun j : Ix count => FiniteData.finiteIndexFromStrictBound length
        (finValue count j) (FiniteData.natLE_trans _ _ _ (FiniteData.finValue_lt _ j) le)
      let grid := fun j => nodes (idx j)
      let data := constantSquareSampleData K R (fmul u stage.1) grid
        (fun j k h => sep (idx k) (idx j) fun e => h (interpolationPrefixInjective
          count length le j k e.symm))
      exact exactifyPolynomialStageData K R _ _ u stage.1 (stage.2.1 ()) grid
        (fun j => units (idx j)) data.1 data.2

private abbrev follow {A B C : TensorRep K} (f : PackedRestriction K R A B)
    (g : PackedRestriction K R B C) := packedRestrictionCompose K R A B C f g

private abbrev beside {A B C D : TensorRep K} (f : PackedRestriction K R A B)
    (g : PackedRestriction K R C D) := packedProductRestriction K R A B C D f g

-- Allocate once for all v blocks. In each block, enter the first
-- stage with u copies, interpolate the stages at their measured
-- degrees and return the catalyst for the next block.
private def runBlocks {B n steps s d c t : Nat} {T : TensorRep K}
    (g : MeasuredGeometry B K R n steps s d c t T) (seed : TensorRep K)
    (start : PackedRestriction K R (packedCopies K R seed B) T)
    (u v capacity : Nat) {limit : Nat}
    (fits : ∀ i, FiniteData.NatLE (fmul u (g.2.2.2.2.1 i).1) limit)
    (nodes : Ix limit.succ → K)
    (units : ∀ i, UnitWitness K R (nodes i)) (sep : Separation R _ nodes)
    (room : FiniteData.NatLE
      (fmul (fpow (fmul (samples R g u) (fpow (fpow 64 s) u)) v)
        (fpow (fmul d (fpow c 3)) u)) capacity) :
    PackedRestriction K R (withReserve R seed B (fmul u v) capacity)
      (packedProduct K R (packedCopies K R (packedCopies K R (packedSquare K R t) u) v)
        (packedCopies K R (packedProduct K R (packedDiagonal K R d) (packedSquare K R c)) u)) := by
  let cat := packedProduct K R (packedDiagonal K R d) (packedSquare K R c)
  let normal := packedDiagonal K R (fpow 64 s)
  let block := packedCopies K R seed B
  let batch := packedCopies K R (packedProduct K R normal block) u
  let grid := packedDiagonal K R (samples R g u)
  let output := packedSquare K R t
  let allocate := (allocateBlockCatalystData K R block (samples R g u) (fpow 64 s)
    d c u v (fmul u v) rfl capacity room).1
  let first := follow R (packedProductAssociate K R normal block cat)
    (follow R (beside R (packedRestrictionIdentity K R normal)
      (beside R start (packedRestrictionIdentity K R cat))) g.2.2.1)
  let enter := follow R (packedProductAssociate K R grid batch (packedCopies K R cat u))
    (beside R (packedRestrictionIdentity K R grid)
      (PowerAlignment.packedCopiesProductRestriction K R _ _ _ u first))
  let run := (sampleStages R g u fits nodes units sep).1
  let exit := PowerAlignment.packedCopiesRestrictionToProduct K R _ output cat u g.2.2.2.1
  let reuse := (reuseCatalystAcrossBlocksData K R (packedProduct K R grid batch)
    (packedCopies K R output u) (packedCopies K R cat u) v
    (follow R enter (follow R run exit))).1
  exact follow R allocate reuse

private def exactBlocks {B n steps s d c t : Nat} {T : TensorRep K}
    (g : MeasuredGeometry B K R n steps s d c t T) (seed : TensorRep K)
    (start : PackedRestriction K R (packedCopies K R seed B) T)
    (u v capacity : Nat) {limit : Nat}
    (fits : ∀ i, FiniteData.NatLE (fmul u (g.2.2.2.2.1 i).1) limit)
    (nodes : Ix limit.succ → K)
    (units : ∀ i, UnitWitness K R (nodes i)) (sep : Separation R _ nodes)
    (room : FiniteData.NatLE
      (fmul (fpow (fmul (samples R g u) (fpow (fpow 64 s) u)) v)
        (fpow (fmul d (fpow c 3)) u)) capacity) :
    PackedRestriction K R (withReserve R seed B (fmul u v) capacity)
      (packedSquare K R (fpow t (fmul u v))) := by
  let cat := packedProduct K R (packedDiagonal K R d) (packedSquare K R c)
  let output := packedSquare K R t
  have positive := g.2.2.2.2.2
  let unit := PackedUnits.packedProduct_unit_entry K R _ _
    (PackedUnits.packedDiagonal_unit_entry K R d positive.1)
    (PackedUnits.packedSquare_unit_entry K R c positive.2.1)
  let discard := PackedDiscard.discard_right_unit_factor K R
    (packedCopies K R (packedCopies K R output u) v) (packedCopies K R cat u)
    (PackedUnits.packedCopies_unit_entry K R cat unit u)
  exact follow R (runBlocks R g seed start u v capacity fits nodes units sep room) (follow R discard
    (nestedBlockCopiesReindexData K R t u v (fmul u v) rfl).1)

-- After the last block the catalyst is free. A diagonal of size d
-- supplies an additional square of side z whenever z³ ≤ d. Combine
-- that square with the returned square of side c in each inner copy.
-- This uses no additional input rows, grid points or basis vectors.
private def returnedSquare {d c : Nat} (z : Nat) (fits : z^3 ≤ d) :
    PackedRestriction K R (packedProduct K R (packedDiagonal K R d) (packedSquare K R c))
      (packedSquare K R (fmul z c)) := by
  let shrink := PrefixMonotonicity.packedDiagonalMonotone K R d (fpow z 3)
    (NaturalOrder.toBookLE _ _ (by rw [bookPow_eq]; exact fits))
  let square := follow R shrink (DiagonalAllocation.packedCubicSeed K R z)
  exact follow R (beside R square (packedRestrictionIdentity K R (packedSquare K R c)))
    (SquareProducts.squareProductRestriction K R z c)

private def finishBlocks (t d c u v z : Nat) (fits : z^3 ≤ d) :
    PackedRestriction K R
      (packedProduct K R (packedCopies K R (packedCopies K R (packedSquare K R t) u) v)
        (packedCopies K R (packedProduct K R (packedDiagonal K R d) (packedSquare K R c)) u))
      (packedSquare K R ((t^v*(z*c))^u)) := by
  let body := (nestedBlockCopiesReindexData K R t u v (fmul u v) rfl).1
  let extra := follow R (PowerRestriction.packedCopiesRestriction K R _ _ u
      (returnedSquare R (c := c) z fits))
    (PackedEndpoints.SquarePowers.squareCopiesRestriction K R (fmul z c) u)
  let result := follow R (beside R body extra) (SquareProducts.squareProductRestriction K R _ _)
  have size : fmul (fpow t (fmul u v)) (fpow (fmul z c) u) = (t^v*(z*c))^u := by
    simp only [bookMul_eq,bookPow_eq]
    rw [Nat.mul_comm u v, Nat.pow_mul, Nat.mul_pow (t^v)]
  exact size ▸ result

-- Use z = 0 for the original fixed-width endpoint. A positive z
-- redeems the returned factors, bundling all v blocks before taking
-- the u-th power. The input is identical in both cases.
private def redeemedBlocks {B n steps s d c t : Nat} {T : TensorRep K}
    (g : MeasuredGeometry B K R n steps s d c t T) (seed : TensorRep K)
    (start : PackedRestriction K R (packedCopies K R seed B) T)
    (u v capacity z : Nat) (paid : z^3 ≤ d) {limit : Nat}
    (fits : ∀ i, FiniteData.NatLE (fmul u (g.2.2.2.2.1 i).1) limit)
    (nodes : Ix limit.succ → K)
    (units : ∀ i, UnitWitness K R (nodes i)) (sep : Separation R _ nodes)
    (room : FiniteData.NatLE
      (fmul (fpow (fmul (samples R g u) (fpow (fpow 64 s) u)) v)
        (fpow (fmul d (fpow c 3)) u)) capacity) :
    PackedRestriction K R (withReserve R seed B (fmul u v) capacity)
      (packedSquare K R ((if z = 0 then t else t^v*(z*c))^(if z = 0 then u*v else u))) := by
  by_cases hz : z = 0
  · simp only [ite_eq_left hz]
    have h := exactBlocks R g seed start u v capacity fits nodes units sep room
    simp only [bookPow_eq, bookMul_eq] at h ⊢
    exact h
  · simp only [ite_eq_right hz]
    exact follow R (runBlocks R g seed start u v capacity fits nodes units sep room)
      (finishBlocks R t d c u v z paid)

-- Measure the grouped path before materialising any linear maps.
-- Keep the specialisations local to this fold. Each compiler equality
-- preserves the original data, including its formal coefficient laws.
namespace Measured
open TensorData ScalarAlgebra
private def later {K : Type} {R : CommRing K} {a b : TensorRep K}
    (plan : Unit → PackedRestriction K R a b) : PackedRestriction K R a b :=
  let q := Thunk.mk plan
  ⟨fun x => q.get.1 x, fun y => q.get.2.1 y, fun z => q.get.2.2.1 z, q.get.2.2.2⟩

-- Moving the source without inserting a stage preserves the entire
-- list of degrees. Store only the new input restriction lazily.
private def pull : type_of% (@consumeRemainingReserve) := by
  intro b K R o n p r m d
  let q := Thunk.mk fun _ => consumeRemainingReserve b K R o n p r m d
  let g := d.2.2.2.2.2.1
  exact ⟨d.2.2.1,d.2.2.2.1,d.2.2.2.2.1,⟨g.1,g.2.1,
    later (fun _ => q.get.2.2.2.1.2.2.1),g.2.2.2.1,g.2.2.2.2.1,q.get.2.2.2.1.2.2.2.2.2⟩,
    q.get.2.2.2.2⟩

@[local csimp] private theorem compilePull : @consumeRemainingReserve = @pull := rfl

private def preserve : type_of% (@preserveRowReserve) := by
  intro b K R o n r i m a j hj restriction ht l hl prev
  let q := Thunk.mk fun _ => preserveRowReserve b K R o n r i m a j hj restriction ht l hl prev
  let g := prev.2.2.2.1
  exact ⟨FiniteData.finValue _ l,q.get.2.1,prev.1,prev.2.1,prev.2.2.1,⟨g.1,g.2.1,
    later (fun _ => q.get.2.2.2.2.2.1.2.2.1),g.2.2.2.1,g.2.2.2.2.1,q.get.2.2.2.2.2.1.2.2.2.2.2⟩,
    q.get.2.2.2.2.2.2⟩

@[local csimp] private theorem compilePreserve : @preserveRowReserve = @preserve := rfl

private def swap := fun K R a b =>
  later (fun _ => packedBalancedRowSymmetry K R a b)

@[local csimp] private theorem compileSwap : @packedBalancedRowSymmetry = @swap := rfl

private def deferEntry := fun K R prior d c labels source =>
  later (fun _ => preparePairedInput K R prior d c labels source)

@[local csimp] private theorem compileEntry :
    @preparePairedInput = deferEntry := rfl

private def deferRoute := fun K R start moved cat gain old charge retained carried route =>
  later (fun _ => routeTriplingDiagonals K R start moved cat gain old charge retained carried route)

@[local csimp] private theorem compileRoute :
    @routeTriplingDiagonals = deferRoute := rfl
-- Repeated tensor products have simple dimensions. Computing each
-- intermediate product would retain all the partial powers, including
-- the coordinate enumerations for every copy.
private def delayTensor {K : Type} (x y z : Nat) (q : Unit → TensorRep K)
    (hx : x = (q ()).1) (hy : y = (q ()).2.1) (hz : z = (q ()).2.2.1) :
    {t : TensorRep K // t = q ()} := by
  let t := Thunk.mk q
  refine ⟨⟨x,y,z,fun i j k => t.get.2.2.2 (hx ▸ i) (hy ▸ j) (hz ▸ k)⟩,?_⟩
  subst x y z
  rfl

private def copies (K : Type) (R : CommRing K) (t : TensorRep K) (n : Nat) :
    {s : TensorRep K // s = packedCopies K R t n} := by
  refine delayTensor (FiniteData.pow t.1 n) (FiniteData.pow t.2.1 n) (FiniteData.pow t.2.2.1 n)
    (fun _ => packedCopies K R t n) ?_ ?_ ?_
  all_goals
    induction n with
    | zero => rfl
    | succ i ih =>
      rw [FiniteData.pow_succ, ih]
      rfl

private def powerTensor (K : Type) (R : CommRing K) (t : TensorRep K) (n : Nat) :=
  (copies K R t n).val

@[local csimp] private theorem powerTensor_eq : @packedCopies = @powerTensor := by
  funext K R t n
  exact (copies K R t n).property.symm

-- Keep the product cardinality available without enumerating the
-- bijection between product coordinates and their linear indices.
private def indexPair : type_of% (@FiniteData.enumProduct) := by
  intro A B a b
  let e := Thunk.mk fun _ => FiniteData.enumProduct A B a b
  exact ⟨FiniteData.mul a.1 b.1, fun i => e.get.2.1 i, fun j => e.get.2.2.1 j, e.get.2.2.2⟩

@[local csimp] private theorem indexPair_eq : @FiniteData.enumProduct = @indexPair := rfl


-- The original producers precede the native arithmetic and word
-- counting proofs in the book. Unfold each body once here so the
-- calls inside it use those equalities, in dependency order.
private def moved : type_of% (@moveRowCopies) := (show {f // f = @moveRowCopies} from by
  unfold moveRowCopies
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem moved_eq : @moveRowCopies = @moved := rfl

private def cropMoved : type_of% (@CropAllocation.moveRowCopies) := (show {f // f = @CropAllocation.moveRowCopies} from by
  unfold CropAllocation.moveRowCopies
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem cropMoved_eq : @CropAllocation.moveRowCopies = @cropMoved := rfl

private def measuredPeak : type_of% (@TriplingWordCounts.ternaryWordPeakData) := (show {f // f = @TriplingWordCounts.ternaryWordPeakData} from by
  unfold TriplingWordCounts.ternaryWordPeakData
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem measuredPeak_eq : @TriplingWordCounts.ternaryWordPeakData = @measuredPeak := rfl

private def countedTriple : type_of% (@countTriplingAllocationDataAtBlockAtOrder) := (show {f // f = @countTriplingAllocationDataAtBlockAtOrder} from by
  unfold countTriplingAllocationDataAtBlockAtOrder
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem countedTriple_eq : @countTriplingAllocationDataAtBlockAtOrder = @countedTriple := rfl

private def countedGroups : type_of% (@OuterCopies.grouping) := (show {f // f = @OuterCopies.grouping} from by
  unfold OuterCopies.grouping
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem countedGroups_eq : @OuterCopies.grouping = @countedGroups := rfl

private def hold : type_of% (@swapWithReserve) := (show {f // f = @swapWithReserve} from by
  unfold swapWithReserve
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem hold_eq : @swapWithReserve = @hold := rfl

private def prod : type_of% (@packedProduct) := (show {f // f = @packedProduct} from by
  unfold packedProduct
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem prod_eq : @packedProduct = @prod := rfl

private def square : type_of% (@packedSquare) := (show {f // f = @packedSquare} from by
  unfold packedSquare
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem square_eq : @packedSquare = @square := rfl

private def firstCycle : type_of% (@packedBalancedFirstCycle) := (show {f // f = @packedBalancedFirstCycle} from by
  unfold packedBalancedFirstCycle
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem firstCycle_eq : @packedBalancedFirstCycle = @firstCycle := rfl

private def secondCycle : type_of% (@packedBalancedSecondCycle) := (show {f // f = @packedBalancedSecondCycle} from by
  unfold packedBalancedSecondCycle
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem secondCycle_eq : @packedBalancedSecondCycle = @secondCycle := rfl

private def thirdCycle : type_of% (@packedBalancedThirdCycle) := (show {f // f = @packedBalancedThirdCycle} from by
  unfold packedBalancedThirdCycle
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem thirdCycle_eq : @packedBalancedThirdCycle = @thirdCycle := rfl

private def row : type_of% (@packedBalancedRow) := (show {f // f = @packedBalancedRow} from by
  unfold packedBalancedRow
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem row_eq : @packedBalancedRow = @row := rfl
-- Do not retain a tensor at every partial product of the row list.
-- A row with no copies has three unit dimensions regardless of width.
private def sizes (K : Type) (R : CommRing K) (n : Nat)
    (rs : FiniteData.Array RecipeRow n) (m : FiniteData.Array Nat n) :
    let t := mixedPackedConvolutions K R n rs m
    {w : Nat × Nat × Nat // w.1 = t.1 ∧ w.2.1 = t.2.1 ∧ w.2.2 = t.2.2.1} := by
  induction n with
  | zero => exact ⟨(1,1,1),rfl,rfl,rfl⟩
  | succ n ih =>
    let j := FiniteData.Fin.fzero n
    let tailRows := fun i => rs (FiniteData.Fin.fsucc n i)
    let rest := fun i => m (FiniteData.Fin.fsucc n i)
    let tail := ih tailRows rest
    let head := fun _ : Unit => packedBalancedRow K R (FiniteData.pred (rs j).1)
      (FiniteData.pred (rs j).2.1)
    let combine := fun d e => FiniteData.mul (FiniteData.pow d (m j)) e
    let w := if m j = 0 then tail.val else
      (combine (head ()).1 tail.val.1, combine (head ()).2.1 tail.val.2.1,
        combine (head ()).2.2.1 tail.val.2.2)
    let t := mixedPackedConvolutions K R n tailRows rest
    let h := packedCopies K R (head ()) (m j)
    have eq : mixedPackedConvolutions K R (n+1) rs m = packedProduct K R h t := rfl
    have same := (copies K R (head ()) (m j)).property
    have sizes : w = (FiniteData.mul h.1 t.1,FiniteData.mul h.2.1 t.2.1,
        FiniteData.mul h.2.2.1 t.2.2.1) := by
      unfold w h
      rw [← same]
      change _ = (combine (head ()).1 t.1,combine (head ()).2.1 t.2.1,
        combine (head ()).2.2.1 t.2.2.1)
      obtain ⟨a,b,c⟩ := tail.property
      change tail.val.1 = t.1 at a
      change tail.val.2.1 = t.2.1 at b
      change tail.val.2.2 = t.2.2.1 at c
      split
      · rename_i zero
        simp only [combine,zero,FiniteData.pow_zero,FiniteData.one_mul]
        exact Prod.ext a (Prod.ext b c)
      · rw [a,b,c]
    refine ⟨w,?_⟩
    rw [sizes,eq]
    exact ⟨rfl,rfl,rfl⟩

private def delayedMix (K : Type) (R : CommRing K) (n : Nat)
    (rs : FiniteData.Array RecipeRow n) (m : FiniteData.Array Nat n) :=
  let s := sizes K R n rs m
  delayTensor s.val.1 s.val.2.1 s.val.2.2 (fun _ => mixedPackedConvolutions K R n rs m)
    s.property.1 s.property.2.1 s.property.2.2

private def mixed (K : Type) (R : CommRing K) (n : Nat)
    (rs : FiniteData.Array RecipeRow n) (m : FiniteData.Array Nat n) :=
  (delayedMix K R n rs m).val

@[local csimp] private theorem mixed_eq : @mixedPackedConvolutions = @mixed := by
  funext K R n rs m
  exact (delayedMix K R n rs m).property.symm

private def splitLabels : type_of% (@triplingDiagonalSplit) := (show {f // f = @triplingDiagonalSplit} from by
  unfold triplingDiagonalSplit
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem splitLabels_eq : @triplingDiagonalSplit = @splitLabels := rfl

private def sectors : type_of% (@theSixActualZeroWeightSectorTensors) := (show {f // f = @theSixActualZeroWeightSectorTensors} from by
  unfold theSixActualZeroWeightSectorTensors
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem sectors_eq : @theSixActualZeroWeightSectorTensors = @sectors := rfl

private def shortConv : type_of% (@theActualGroupedShortConvolutionTensor) := (show {f // f = @theActualGroupedShortConvolutionTensor} from by
  unfold theActualGroupedShortConvolutionTensor
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem shortConv_eq : @theActualGroupedShortConvolutionTensor = @shortConv := rfl

private def carry : type_of% (@recoveredTriplingFactors) := (show {f // f = @recoveredTriplingFactors} from by
  unfold recoveredTriplingFactors
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem carry_eq : @recoveredTriplingFactors = @carry := rfl
-- The two new degrees precede exactly the old ones. The node tensor
-- at a stage is needed for coefficients, never for reading its degree.
private def stageWithDegree {B : Nat} {K : Type} {R : CommRing K}
    {n k s d c t : Nat} {T : TensorRep K}
    (q : Thunk (MeasuredGeometry B K R n k s d c t T))
    (i : FiniteData.Fin q.get.1) (degree : Nat)
    (h : degree = (q.get.2.2.2.2.1 i).1) :
    {a // a = q.get.2.2.2.2.1 i} := by
  refine ⟨⟨degree,fun _ => h.symm ▸ (q.get.2.2.2.2.1 i).2.1 (),
    h.symm ▸ (q.get.2.2.2.2.1 i).2.2⟩,?_⟩
  subst degree
  rfl

private def prepend : type_of% (@prependPairedStages) := by
  intro b K R n steps idx d c t a r old new g input mid out enter first second pass pos pay large
  let q := Thunk.mk fun _ => prependPairedStages b K R n steps idx d c t a r old new
    g input mid out enter first second pass pos pay large
  let cons := fun {n} (x : Nat) (f : FiniteData.Fin n → Nat) (i : FiniteData.Fin n.succ) =>
    PSum.casesOn (motive := fun _ => Nat) (FiniteData.finSuccessorView _ i)
      (fun _ => x) (fun j => f j.1)
  let degree := cons first.1 (cons second.1 (fun i => (g.2.2.2.2.1 i).1))
  have same (i : FiniteData.Fin g.1.succ.succ) :
      degree i = (q.get.2.2.2.2.1 i).1 := by
    cases i with
    | fzero => rfl
    | fsucc _ j =>
      cases j with
      | fzero => rfl
      | fsucc _ k =>
        rcases g with ⟨len,nodes,rest⟩
        cases len with
        | zero => exact FiniteData.finZeroElim _ k
        | succ n => cases k <;> rfl
  let read := fun i => stageWithDegree q i (degree i) (same i)
  refine ⟨g.1.succ.succ,fun i => q.get.2.1 i, enter, later (fun _ => q.get.2.2.2.1),
    fun i => (read i).val, q.get.2.2.2.2.2⟩

@[local csimp] private theorem prepend_eq : @prependPairedStages = @prepend := by
  funext b K R n steps idx d c t a r old new g input mid out enter first second pass pos pay large
  unfold prepend
  dsimp only
  iterate 4
    refine PSigma.ext ?_ ?_
    · rfl
    apply heq_of_eq
  refine PSigma.ext ?_ ?_
  · funext i
    dsimp only
    erw [(stageWithDegree _ _ _ _).property]
    rfl
  · exact proof_irrel_heq _ _

private def reuse : type_of% (@reusePairedGroupDiagonal) := (show {f // f = @reusePairedGroupDiagonal} from by
  unfold reusePairedGroupDiagonal
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem reuse_eq : @reusePairedGroupDiagonal = @reuse := rfl

private def groupAdvance : type_of% (@advanceGroupedTriple) := (show {f // f = @advanceGroupedTriple} from by
  unfold advanceGroupedTriple
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem groupAdvance_eq : @advanceGroupedTriple = @groupAdvance := rfl

private def pairedAdvance : type_of% (@advancePairedGroupedTriple) := (show {f // f = @advancePairedGroupedTriple} from by
  unfold advancePairedGroupedTriple
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem pairedAdvance_eq : @advancePairedGroupedTriple = @pairedAdvance := rfl

private def separate : type_of% (@chooseGroupedSeparation) := (show {f // f = @chooseGroupedSeparation} from by
  unfold chooseGroupedSeparation
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem separate_eq : @chooseGroupedSeparation = @separate := rfl

private def passTriple : type_of% (@tripleByGroups) := (show {f // f = @tripleByGroups} from by
  unfold tripleByGroups
  exact ⟨_, rfl⟩).val
@[local csimp] private theorem passTriple_eq : @tripleByGroups = @passTriple := rfl

-- On the second axis take the square given by its width directly.
-- Keep the scalar payoff check on the actual multiplicities. All
-- unused rows have a unit entry, so this prefix requires no stages.
open StageExactification PackedRestrictions in
private def axisPrefix {K : Type} (R : CommRing K) {o : PolynomialGrowth.DoublingOrder}
    {n B : Nat} (recipe : DoublingRecipeAtOrder o n) (i : FiniteData.Fin n.succ)
    (m : FiniteData.Fin n.succ → Nat)
    (fallback : Unit → ReservedPrefix B K R o n (FiniteData.finValue _ i) recipe m) :
    ReservedPrefix B K R o n (FiniteData.finValue _ i) recipe m := by
  let w := (FiniteData.pred (recipe.1 i).2.1).succ
  let t := FiniteData.pow (FiniteData.mul w w) (m i)
  let idx := FiniteData.finValue _ i
  let num := scheduleProduct n.succ fun j => FiniteData.pow (recipe.1 j).2.2.1 (FiniteData.mul 2 (m j))
  let den := scheduleProduct n.succ fun j => FiniteData.pow (recipe.1 j).2.2.2 (FiniteData.mul 2 (m j))
  let target := FiniteData.mul (FiniteData.mul t (FiniteData.pow B.succ (FiniteData.mul 4 idx))) den
  by_cases ok : 0 < t ∧ num ≤ target
  case neg => exact fallback ()
  let cat := fun _ : Unit => packedProduct K R (packedDiagonal K R 1) (packedSquare K R 1)
  let sq := fun _ : Unit => packedSquare K R t
  let T := fun _ : Unit => mixedPackedConvolutions K R n.succ recipe.1 m
  let start := Thunk.mk fun _ => (show PackedRestriction K R
    (packedProduct K R (packedDiagonal K R (FiniteData.pow 64 idx)) (packedProduct K R (T ()) (cat ())))
    (packedProduct K R (sq ()) (cat ())) from by
    let D := FiniteData.pow 64 idx
    let row := packedDiagonal K R D
    let prod := packedProduct K R (T ()) (cat ())
    let drop := packedRestrictionCompose K R _ _ _ (packedProductSwap K R row prod)
      (PackedDiscard.discard_right_unit_factor K R prod row
        (PackedUnits.packedDiagonal_unit_entry K R D ?_))
    let rem := CopyAllocationArithmetic.eraseMass n.succ i m
    let others := mixedPackedConvolutions K R n.succ recipe.1 rem
    let output := packedRestrictionCompose K R _ _ _
      (baselineTheSelectedSecondWidthReturnsItsOwnSquare K R n.succ recipe.1 m i)
      (packedRestrictionCompose K R _ _ _ (packedProductSwap K R others (sq ()))
        (PackedDiscard.discard_right_unit_factor K R (sq ()) others
          (midpointAnyExactMixHasAUnitCoefficient K R n.succ recipe.1 rem)))
    exact packedRestrictionCompose K R _ _ _ drop (packedProductRestriction K R _ _ _ _ output
      (packedRestrictionIdentity K R (cat ())))
    apply (FiniteData.nativeOrder _ _).mpr
    rw [show D = 64^idx from bookPow_eq _ _]
    exact Nat.pow_pos (by decide)
  )
  let stop := Thunk.mk fun _ => packedRestrictionIdentity K R (packedProduct K R (sq ()) (cat ()))
  refine ⟨idx,FiniteData.natLE_refl _,1,1,t,⟨0,fun _ => packedProduct K R (sq ()) (cat ()),
    ⟨fun i => start.get.1 i, fun i => start.get.2.1 i, fun i => start.get.2.2.1 i, start.get.2.2.2⟩,
    ⟨fun i => stop.get.1 i, fun i => stop.get.2.1 i, fun i => stop.get.2.2.1 i, stop.get.2.2.2⟩,
    fun i => FiniteData.finZeroElim _ i,
    FiniteData.natLE_refl _,FiniteData.natLE_refl _,(FiniteData.nativeOrder _ _).mpr ok.1,
    (FiniteData.nativeOrder _ _).mpr (Nat.zero_le _),?_⟩,(FiniteData.nativeOrder _ _).mpr ok.2⟩
  · apply (FiniteData.nativeOrder _ _).mpr
    rw [bookPow_eq 2]
    exact Nat.pow_pos (by decide)

-- The same multiplicities are read at every node of the folded path.
-- Cache each requested value before descending to the preceding row.
private def cacheAt {A : Type} {n : Nat} (m : FiniteData.Array A n) :
    {f : FiniteData.Array A n // f = m} := by
  let fromFin := fun i : Fin n =>
    FiniteData.finiteIndexFromStrictBound n i.val (NaturalOrder.toBookLE _ _ i.isLt)
  let key := fun j => (⟨FiniteData.finValue n j,
    NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ j)⟩ : Fin n)
  let a := Array.ofFn fun i => Thunk.mk fun _ => m (fromFin i)
  have len : a.size = n := Array.size_ofFn
  refine ⟨fun j => (a[(key j).val]'(len.symm ▸ (key j).isLt)).get,?_⟩
  funext j
  have eq : fromFin (key j) = j :=
    FiniteData.finValue_injective _ _ _ (FiniteData.finiteIndexFromStrictBound_value _ _ _)
  dsimp only [a]
  rw [SquarePowerRates.UpperConstruction.CatalyticInduction.readOfFn]
  exact congrArg m eq

-- Follow explicit tripling and swap witnesses. If either check fails
-- use the general row producer on precisely the same allocation.
private def along (route : Nat → RowMove) (B : Nat) (K : Type) (R : CommRing K)
    (o : PolynomialGrowth.DoublingOrder) (steps : Nat)
    (recipe : DoublingRecipeAtOrder o steps) (coordinates : Nat → Σ' _ : Nat, Nat)
    (j : Ix steps.succ) (counts : Ix steps.succ → Nat)
    (allocation : PrefixAllocation steps B (finValue _ j) counts) :=
  let grouped := OuterCopies.grouping R
  let rec visit (fuel : Nat) (i : Ix steps.succ) (le : finValue _ i ≤ fuel)
      (m : Ix steps.succ → Nat) (ok : PrefixAllocation steps B (finValue _ i) m) :
      ReservedPrefix B K R o steps (finValue _ i) recipe m := by
    cases fuel with
    | zero =>
      exact foldByGroups B K R o steps recipe 0 coordinates grouped i
        ((FiniteData.nativeOrder _ _).mpr le) m ok
    | succ fuel =>
      let earlier := fun l (h : FiniteData.NatLT (finValue steps.succ l) (finValue _ i))
          (mass : FiniteData.Array Nat steps.succ)
          (paid : PrefixAllocation steps B (finValue _ l) mass) =>
        let a := cacheAt mass
        let tail := visit fuel l (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le
          ((FiniteData.nativeOrder _ _).mp h) le)) a.val (a.property.symm ▸ paid)
        (show ReservedPrefix B K R o steps (finValue _ l) recipe mass from a.property ▸ tail)
      let ordinary := fun _ : Unit => advanceByGroups B K R o steps recipe i m ok
        earlier coordinates grouped
      let measured := fun l h mass supported =>
        consumeRemainingReserve B K R o steps _ recipe mass (earlier l h mass supported)
      let idx := finValue _ i
      have lt : idx < steps.succ := (FiniteData.nativeOrder _ _).mp (FiniteData.finValue_lt _ i)
      let fromIndex := fun n (h : n < idx) =>
        FiniteData.finiteIndexFromStrictBound steps.succ n
          ((FiniteData.nativeOrder _ _).mpr (Nat.lt_trans h lt))
      have earlierIndex (n) (h : n < idx) : FiniteData.NatLT (finValue _ (fromIndex n h)) idx := by
        unfold fromIndex
        rw [FiniteData.finiteIndexFromStrictBound_value]
        exact (FiniteData.nativeOrder _ _).mpr h
      by_cases positive : idx-1 < idx
      · let prev := fromIndex (idx-1) positive
        have before := earlierIndex (idx-1) positive
        let a := recipe.1 i
        let b := recipe.1 prev
        match route idx with
        | .axis => exact ordinary ()
        | .otherAxis => exact axisPrefix R recipe i m ordinary
        | .swap =>
          by_cases swap : a.1 = b.2.1 ∧ a.2.1 = b.1 ∧
              fmul a.2.2.1 b.2.2.2 ≤ fmul b.2.2.1 a.2.2.2
          · exact swapWithReserve B K R o steps recipe i m ok measured
              ⟨prev,before,swap.1,swap.2.1,(FiniteData.nativeOrder _ _).mpr swap.2.2⟩
          · exact ordinary ()
        | .triple =>
          by_cases triple : a.1 = b.1 ∧ a.2.1.succ = fadd (fmul 3 b.2.1) a.1 ∧
              fmul a.2.2.1 b.2.2.2 ≤ fmul (fmul 3 b.2.2.1) a.2.2.2
          · exact ⟨idx,FiniteData.natLE_refl _,tripleByGroups B K R o steps recipe i m ok earlier
              (countTriplingAllocationDataAtBlockAtOrder B o steps recipe i m ok
                ⟨prev,before,triple.1,triple.2.1,(FiniteData.nativeOrder _ _).mpr triple.2.2⟩)
              coordinates grouped⟩
          · exact ordinary ()
        | .grow | .midpoint _ => exact ordinary ()
      · exact ordinary ()
  consumeRemainingReserve B K R o steps (finValue _ j) recipe counts
    (visit (finValue _ j) j (Nat.le_refl _) counts allocation)

end Measured

-- A recipe certifies every prefix. Start the reverse fold with all
-- copies on the requested row, including when it precedes the final
-- square in the certificate.
private def schedule (o : PolynomialGrowth.DoublingOrder) (steps : Nat)
    (recipe : DoublingRecipeAtOrder o steps) (j : Ix steps.succ) (B : Nat)
    (coordinates : Nat → Σ' _ : Nat, Nat) (rows : Array ShortRecipe.Row) :=
  let fold := if rows.isEmpty then foldWithInitialSwap
    else match (ShortRecipe.read rows 1).move with
      | .otherAxis => Measured.along (fun i => (ShortRecipe.read rows i).move)
      | _ => foldAlong (fun i => (ShortRecipe.read rows i).move)
  fold B K R o steps recipe coordinates j (copiesAt j B) (by
    refine ⟨countCopies j B, ?_⟩
    intro i hi
    exact ite_eq_right fun h => Nat.ne_of_lt
      (show finValue _ j < finValue _ i from (FiniteData.nativeOrder _ _).mp hi) h.symm)

end Rectangle
-- Invert the gain of the same tripling path before forming any rank rows.
-- With B copies, one tripling contributes two powers of
-- choose(B, floor(B/3)) * 2^(B-floor(B/3)). The two coordinates of
-- the initial swap contribute x^(2*B). Round the gain down in bits.
-- Only the realized side and rank decide whether the estimate suffices.
private def restrictedShape (x steps B : Nat) (plan : GridPlan) (side : Nat) :
    Nat × Nat × GridPlan := Id.run do
  let target := bits (side-1)
  -- Balance the path length and the label bits. With c steps and
  -- c copies the outer choices and the starting width alone supply
  -- approximately 2*c*(c+log₂ x) bits. Invert that quadratic before
  -- computing the actual binomial gain.
  let q := x.log2
  let balanced := ((q*q + 2*target - 1).sqrt + 2 - q)/2
  let copies := min B (max 1 (max balanced (ceilRatio target (2*steps))))
  let mid := copies/3
  let outer := copies-mid
  let mut words := 1
  for i in [:mid] do
    words := words*(outer+i+1)/(i+1)
  let gain := words*2^outer
  let initial := (x^(2*copies)).log2
  let increment := (gain^2).log2
  let count := min steps (max 1 (ceilRatio (target-initial) increment))
  let per := initial+count*increment
  let blocks := min plan.blocks (max 1 (ceilRatio target (per*plan.rounds)))
  let rounds := min plan.rounds (max 1 (ceilRatio target (per*blocks)))
  let split := wordCoordinates (trialDivisors copies) words
  let D := min (separationDegree (words-1))
    (separationDegree split.1 + separationDegree split.2)
  return (2*count+1,copies,⟨rounds * max (6*copies) D,rounds,blocks⟩)

-- Newton descent on need-1 gives the least integral width whose
-- power covers the requested face.
private theorem powerGap (a d k : Nat) :
    (a+d)^(k+1) ≤ a^(k+1) + (k+1)*d*(a+d)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := Nat.mul_le_mul_right (a+d) ih
    rw [Nat.add_mul,← Nat.pow_succ, Nat.mul_add (a^(k+1)), ← Nat.pow_succ,
        Nat.mul_assoc,← Nat.pow_succ] at h
    rw [Nat.succ_mul (k+1) d, Nat.add_mul, Nat.add_comm _ (d*_),
      ← Nat.add_assoc, Nat.mul_comm d]
    exact Nat.le_trans h (Nat.add_le_add_right (Nat.add_le_add_left
      (Nat.mul_le_mul_right d (Nat.pow_le_pow_left (Nat.le_add_right a d) _)) _) _)

private def widthStep (k need x : Nat) (pos : 0 < need)
    (above : ∀ y, y^(k+1) < need → y ≤ x) :
    {q : Nat // need ≤ q^(k+1) ∧ ∀ y, y < q → y^(k+1) < need} := by
  by_cases done : x^(k+1) < need
  · refine ⟨x+1,Nat.le_of_not_lt (fun h => Nat.not_succ_le_self _ (above _ h)),?_⟩
    exact fun y hy => Nat.lt_of_le_of_lt (Nat.pow_le_pow_left (Nat.le_of_lt_succ hy) _) done
  have xp : 0 < x := Nat.pos_of_ne_zero fun eq => by
    rw [eq] at done
    exact done pos
  let next := (k*x^(k+1) + (need-1)) / ((k+1)*x^k)
  have dp : 0 < (k+1)*x^k := Nat.mul_pos (Nat.succ_pos k) (Nat.pow_pos xp)
  have drop : next < x := by
    apply (Nat.div_lt_iff_lt_mul dp).2
    rw [Nat.mul_left_comm x, Nat.mul_comm x, ← Nat.pow_succ,show k.succ = k+1 from rfl,Nat.succ_mul k]
    omega
  refine widthStep k need next pos ?_
  intro y hy
  apply (Nat.le_div_iff_mul_le dp).2
  have gap := powerGap y (x-y) k
  rw [Nat.add_sub_of_le (above y hy)] at gap
  have eq : y*((k+1)*x^k) + (k+1)*(x-y)*x^k = (k+1)*x^(k+1) := by
    rw [Nat.mul_left_comm y,← Nat.mul_assoc (k+1) y,← Nat.add_mul,← Nat.mul_add,
      Nat.add_sub_of_le (above y hy),Nat.mul_assoc,Nat.mul_comm x,← Nat.pow_succ]
  rw [Nat.succ_mul k (x^(k+1))] at eq
  omega
termination_by x

private def leastWidth (k need : Nat) :
    {q : Nat // need ≤ q^(k+1) ∧ ∀ y, y < q → y^(k+1) < need} := by
  by_cases pos : 0 < need
  · let e := ceilRatio (bits need) (k+1)
    refine widthStep k need (2^e) pos ?_
    intro y hy
    have h : need ≤ (2^e)^(k+1) := by
      rw [← Nat.pow_mul]
      exact Nat.le_trans (fitsBits need) (Nat.pow_le_pow_right (by decide) (ceil_spec (Nat.succ_pos k)).1)
    exact (Nat.pow_le_pow_iff_left (Nat.succ_ne_zero k)).mp (Nat.le_trans (Nat.le_of_lt hy) h)
  exact ⟨0,by omega,fun i h => False.elim (Nat.not_lt_zero _ h)⟩

-- The uniform rate proof still uses the original copy budget.
-- Compare the actual six-axis rank to that budget before descent.
private theorem reserveFits {w z need : Nat} (paid : need ≤ (w^6)^z) (k : Nat) :
    need * w^(6*k) ≤ w^(6*(k+z)) := by
  rw [Nat.add_comm k z, Nat.mul_add, Nat.pow_add, Nat.pow_mul w 6 z]
  exact Nat.mul_le_mul_right _ paid

-- Find the least whole-copy budget for the rate comparison only.
private def diagonalCopies (w need : Nat) (positive : 1 ≤ w)
    (lo hi : Nat) (start : ∀ i, i < lo → w^i < need) (stop : need ≤ w^hi) :
    {z : Nat // need ≤ w^z ∧ ∀ i, i < z → w^i < need} := by
  by_cases done : hi ≤ lo
  · exact ⟨hi,stop,fun i h => start i (Nat.lt_of_lt_of_le h done)⟩
  let mid := (lo+hi)/2
  by_cases h : need ≤ w^mid
  · exact diagonalCopies w need positive lo mid start h
  · exact diagonalCopies w need positive (mid+1) hi
      (fun i e => Nat.lt_of_le_of_lt (Nat.pow_le_pow_right positive (Nat.le_of_lt_succ e))
        (Nat.lt_of_not_ge h)) stop
termination_by hi-lo
decreasing_by all_goals omega

-- The same row producer supplies the complete recursion and every
-- rectangular restriction. The node grids and stage samples belong to
-- the chosen prefix, not to the unused suffix of the certificate.
private structure Batch (field : _root_.Application.Field F) (B : Nat) extends Frame field where
  side : Nat
  repeats : Nat
  positive : side ≠ 0
  power : b = side^repeats
  radix : Nat
  budget : Nat
  fits : raw () ≤ radix^(6*budget)
  paid : 0 < repeats → B ≤ budget ∧ 2 ≤ radix

-- Measure on the ground ring before choosing the coefficient algebra.
-- recipeBatch checks the selected grid against every actual stage over
-- that algebra, so no change-of-ring assumption is needed.
open SquarePowerRates.UpperConstruction ScheduleData in
private def interpolationGrid (field : _root_.Application.Field F) (p : Nat)
    (order : PolynomialGrowth.DoublingOrder)
    (recipe : Σ' s : Nat, DoublingRecipeAtOrder order s)
    (position B required : Nat) : GridPlan :=
  let ground := ScalarAlgebra.fieldRing F (_root_.Application.toBookField field)
  let j := FiniteData.finiteIndexFromStrictBound recipe.1.succ (min position recipe.1)
    (NaturalOrder.toBookLE _ _ (Nat.succ_le_succ (Nat.min_le_right _ _)))
  let data := Rectangle.schedule ground order recipe.1 recipe.2 j B
    (wordCoordinates (trialDivisors B)) #[]
  let g := data.2.2.2.1
  let high := Fin.foldl g.1 (fun degree i =>
    let index := FiniteData.finiteIndexFromStrictBound g.1 i.val
      (NaturalOrder.toBookLE _ _ i.isLt)
    max degree (g.2.2.2.2.1 index).1) 0
  let row := recipe.2.1 j
  let w := row.1 + row.2.1 - 1
  let overhead := bits data.1 + bits data.2.1 * 3
  let (u,v) := priceBlock p w.log2 B (FiniteData.finValue _ j) overhead data.2.2.1.log2
    (copyBits w) required (fun i =>
      let m := max (w-1) (i*high)
      bits ((m*(m+1)/2+2)^2)) (fun i => bits (Rectangle.samples ground g i))
  ⟨u*high,u,v⟩

-- A grid can have more coordinates than we can enumerate. Price the
-- schedule over suspended columns of the *same* algebra. Evaluation at
-- () preserves every ring operation, the frame and both unit witnesses.
namespace Deferred
open ScalarAlgebra RankComplexity.RingBasisDescent SquarePowerRates.UpperConstruction
variable {K : Type}

private def ring (build : Unit → CommRing K) : CommRing (Unit → K) :=
  ⟨fun _ => zero K (build ()), fun _ => one K (build ()),
   fun a b i => add K (build ()) (a i) (b i), fun a i => neg K (build ()) (a i),
   fun a b i => mul K (build ()) (a i) (b i),
   fun a b c => funext fun i => add_assoc K (build ()) (a i) (b i) (c i),
   fun a b => funext fun i => add_comm K (build ()) (a i) (b i),
   fun a => funext fun i => zero_add K (build ()) (a i),
   fun a => funext fun i => neg_add K (build ()) (a i),
   fun a b c => funext fun i => mul_assoc K (build ()) (a i) (b i) (c i),
   fun a b => funext fun i => mul_comm K (build ()) (a i) (b i),
   fun a => funext fun i => one_mul K (build ()) (a i),
   fun a b c => funext fun i => left_distrib K (build ()) (a i) (b i) (c i)⟩

private theorem readSum (build : Unit → CommRing K) (n : Nat) (values : FiniteData.Fin n → Unit → K) :
    sum _ (ring build) n values () = sum _ (build ()) n (fun i => values i ()) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    exact congrArg (add K (build ()) (values (.fzero n) ()))
      (ih (fun i => values (.fsucc n i)))

private def liftFrame (base : CommRing F) (build : Unit → CommRing K)
    (map : Unit → RingHom F K base (build ())) (d : Nat)
    (f : Unit → CoordinateFrame F K base (build ()) (map ()) d)
    (e : RingHom F (Unit → K) base (ring build))
    (same : ∀ a, e.1 a () = (map ()).1 a) :
    CoordinateFrame F (Unit → K) base (ring build) e d := by
  refine ⟨fun i _ => (f ()).1 i, fun x => (f ()).2.1 (x ()), ?_⟩
  intro x
  funext i
  cases i
  unfold expandCoordinates
  rw [readSum]
  simp only [mul, ring, mapScalar, same]
  exact (f ()).2.2 (x ())

open InterpolationAlgebra in
private def grids (base : CommRing F) (a b : Nat) : TwoNodeGrids F base a b := by
  let n := max a b
  let q := Thunk.mk fun _ => assembleNodeGrids F base a b n
    (NaturalOrder.toBookLE _ _ (Nat.le_max_left _ _))
    (NaturalOrder.toBookLE _ _ (Nat.le_max_right _ _))
  let build := fun _ : Unit => q.get.2.1
  let e : RingHom F (Unit → q.get.1) base (ring build) :=
    ⟨fun a _ => q.get.2.2.1.1 a, funext fun _ => q.get.2.2.1.2.1,
      funext fun _ => q.get.2.2.1.2.2.1, fun x y => funext fun _ => q.get.2.2.1.2.2.2.1 x y,
      fun x y => funext fun _ => q.get.2.2.1.2.2.2.2 x y⟩
  let d := (nodeDegreeMinusTwo n).succ.succ
  refine ⟨Unit → q.get.1,ring build,e,⟨fun x => q.get.2.2.2.1.1 (x ()),?_,?_,?_⟩,d,
    liftFrame base build (fun _ => q.get.2.2.1) d (fun _ => q.get.2.2.2.2.2.1) e (fun _ => rfl),
    fun i _ => q.get.2.2.2.2.2.2.1 i,?_,fun i _ => q.get.2.2.2.2.2.2.2.2.1 i,?_,?_⟩
  · exact fun x y => q.get.2.2.2.1.2.1 (x ()) (y ())
  · exact fun a x => q.get.2.2.2.1.2.2.1 a (x ())
  · exact q.get.2.2.2.1.2.2.2
  · exact fun i j h => ⟨fun _ => (q.get.2.2.2.2.2.2.2.1 i j h).1,
      funext fun _ => (q.get.2.2.2.2.2.2.2.1 i j h).2⟩
  · exact fun i => ⟨fun _ => (q.get.2.2.2.2.2.2.2.2.2.1 i).1,
      funext fun _ => (q.get.2.2.2.2.2.2.2.2.2.1 i).2⟩
  · exact fun i j h => ⟨fun _ => (q.get.2.2.2.2.2.2.2.2.2.2 i j h).1,
      funext fun _ => (q.get.2.2.2.2.2.2.2.2.2.2 i j h).2⟩

end Deferred

attribute [local csimp] Rectangle.Measured.mixed_eq Rectangle.Measured.row_eq

-- The first cube strictly larger than d gives the largest square
-- side that its diagonal can supply. No root is rounded upward.
private def squareFromDiagonal (d : Nat) :
    {z : Nat // z^3 ≤ d ∧ d < (z+1)^3} := by
  let q := leastWidth 2 (d+1)
  have le : d+1 ≤ q.val^3 := q.property.1
  have pos : 0 < q.val := Nat.pos_of_ne_zero fun h => by rw [h] at le; simp at le
  refine ⟨q.val-1, Nat.le_of_lt_succ (q.property.2 _ (by omega)), ?_⟩
  rwa [Nat.sub_add_cancel pos]

-- The exponent credited by the block search is a lower bound on
-- the side obtained by the two actual restrictions. The cube root
-- and the two bit lengths all round in the safe direction.
private theorem outputCredit {d c z : Nat} (hd : 0 < d) (hc : 0 < c)
    (next : d < (z+1)^3) :
    2^BlockBill.returnedBits (bits d + bits c*3) ≤ z*c := by
  have cube : (2^(d.log2/3))^3 ≤ d := by
    rw [← Nat.pow_mul]
    exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.div_mul_le_self _ _))
      (Nat.log2_self_le (Nat.ne_of_gt hd))
  have width : 2^(d.log2/3) ≤ z := by
    apply Nat.le_of_not_gt
    intro h
    exact Nat.not_le_of_lt next (Nat.le_trans (Nat.pow_le_pow_left h _) cube)
  have split : BlockBill.returnedBits (bits d + bits c*3) = d.log2/3 + c.log2 := by
    unfold BlockBill.returnedBits bits
    omega
  rw [split,Nat.pow_add]
  exact Nat.mul_le_mul width (Nat.log2_self_le (Nat.ne_of_gt hc))

-- The catalyst is returned once per inner copy, regardless of the
-- outer count. No credit is taken when the requested width is fixed.
private theorem batchGain {d c t : Nat} (hd : 0 < d) (hc : 0 < c)
    (u v : Nat) (keep : Bool) :
    let z := if keep ∧ 0 < v then (squareFromDiagonal d).val else 0
    let gain := if keep ∧ 0 < v then BlockBill.returnedBits (bits d + bits c*3) else 0
    t^(u*v) * 2^(gain*u) ≤
      (if z = 0 then t else t^v*(z*c))^(if z = 0 then u*v else u) := by
  by_cases use : keep ∧ 0 < v
  · let z := (squareFromDiagonal d).val
    have paid := outputCredit hd hc (squareFromDiagonal d).property.2
    have pos : 0 < z*c := Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) paid
    have nz : (squareFromDiagonal d).val ≠ 0 := Nat.ne_of_gt (Nat.pos_of_mul_pos_right pos)
    simp only [ite_eq_left use,ite_eq_right nz]
    rw [Nat.mul_comm u v,Nat.pow_mul t,Nat.pow_mul 2,← Nat.mul_pow]
    exact Nat.pow_le_pow_left (Nat.mul_le_mul_left _ paid) _
  · simp [use]

open SquarePowerRates.UpperConstruction ScheduleData in
private def compileBatch (keep : Bool) (field : _root_.Application.Field F)
    (order : PolynomialGrowth.DoublingOrder)
    (recipe : Σ' s : Nat, DoublingRecipeAtOrder order s)
    (rows : Array ShortRecipe.Row) (position B : Nat) (plan : GridPlan)
    (quote : Option MidpointCounts) :
    Option (Σ' b : Batch field B, Unit → {r : Nat // b.toFrame.rank ≤ 2^r}) := by
  let j := FiniteData.finiteIndexFromStrictBound recipe.1.succ (min position recipe.1)
    (NaturalOrder.toBookLE _ _ (Nat.succ_le_succ (Nat.min_le_right _ _)))
  let s := FiniteData.finValue _ j
  let row := recipe.2.1 j
  let left := FiniteData.pred row.1
  let right := FiniteData.pred row.2.1
  let w := (FiniteData.add left right).succ
  let n := w.log2
  let ground := ScalarAlgebra.fieldRing F (_root_.Application.toBookField field)
  let limit := plan.limit
  let algebra := Deferred.grids ground (FiniteData.add left right) limit
  let ring := algebra.2.1
  let d := algebra.2.2.2.2.1
  let schedule := Rectangle.schedule ring order recipe.1 recipe.2 j B
    (wordCoordinates (trialDivisors B)) rows
  let a := schedule.1
  let c := schedule.2.1
  let t := schedule.2.2.1
  let g := schedule.2.2.2.1
  let samples := Rectangle.samples ring g
  let u := plan.rounds
  let v := plan.blocks
  -- Compare the integers, including all intermediate quotient losses,
  -- with the certificate over the very algebra used to emit this batch.
  let actual : MidpointCounts := ⟨a,c,t,samples u⟩
  let billed := quote.getD actual
  by_cases agreement : billed = actual
  case neg => exact none
  let H := bits billed.diagonal + bits billed.catalyst*3
  let need := (bits billed.samples + 6*s*u)*v + H*u
  let upper := ceilRatio need (n*6)
  -- The proposed grid is only a search estimate. Every actual
  -- degree, including the repetition power, must fit before use.
  let index := fun i : Fin g.1 => FiniteData.finiteIndexFromStrictBound g.1 i.val
    (NaturalOrder.toBookLE _ _ i.isLt)
  -- Preserve the requested width for a cropped prefix. The full
  -- layer can use the returned factors after its last positive block.
  let z := if keep ∧ 0 < v then (squareFromDiagonal a).val else 0
  have cube : z^3 ≤ a := by
    unfold z
    split
    · exact (squareFromDiagonal a).property.1
    · exact Nat.zero_le _
  let side := if z = 0 then t else t^v*(z*c)
  let copies := if z = 0 then u*v else u
  by_cases use : 1 ≤ u ∧
      (∀ i : Fin g.1, u*(g.2.2.2.2.1 (index i)).1 ≤ limit) ∧ need ≤ n*6*upper
  · obtain ⟨hu,grid,room⟩ := use
    have pos : side ≠ 0 := by
      have positive := g.2.2.2.2.2
      have hd : 0 < a := NaturalOrder.fromBookLE _ _ positive.1
      have hc : 0 < c := NaturalOrder.fromBookLE _ _ positive.2.1
      have ht : 0 < t := NaturalOrder.fromBookLE _ _ positive.2.2.1
      have full : 0 < side^copies := Nat.lt_of_lt_of_le
        (Nat.mul_pos (Nat.pow_pos ht) (Nat.pow_pos (by decide))) (batchGain hd hc u v keep)
      by_cases hz : z = 0
      · simpa only [side,ite_eq_left hz] using Nat.ne_of_gt ht
      intro zero
      unfold copies at full
      rw [zero,ite_eq_right hz] at full
      exact Nat.ne_of_gt full (Nat.zero_pow (by omega))
    -- The reserve is one diagonal, independent of the six convolution
    -- axes. Allocate exactly one row per entry, even between sixth powers.
    let reserve := billed.reserve s u v
    have paid : reserve ≤ (w^6)^upper := by
      have cap := enoughDiagonal (n := n) (s := s) (samples := billed.samples)
        (a := billed.diagonal) (c := billed.catalyst) (u := u) (v := v) (z := upper) room
      rw [Nat.pow_mul 2] at cap
      exact Nat.le_trans cap (Nat.pow_le_pow_left (Nat.pow_le_pow_left
        (Nat.log2_self_le (Nat.succ_ne_zero _)) _) _)
    let least := diagonalCopies (w^6) reserve (Nat.pow_pos (Nat.succ_pos _)) 0 upper
      (fun i h => False.elim (Nat.not_lt_zero i h)) paid
    let dataCopies := B*(u*v)
    refine some ⟨⟨⟨side^copies, fun _ => reserve*w^(6*dataCopies), d, fun _ => .inr ?_⟩,
      side, copies, pos, rfl, w, dataCopies+least.val,
      reserveFits least.property.1 dataCopies, ?_⟩,
      fun _ => ⟨rowBits w dataCopies reserve d,rowBits_bound _ _ _ _⟩⟩
    · let grids := algebra.2.2.2.2.2.2
      let start := Rectangle.toMixed ring recipe.2.1 j B
      let res := Rectangle.redeemedBlocks ring g (CatalyticInduction.packedBalancedRow
        algebra.1 ring left right) start u v reserve z cube
        (by
          intro i
          let pos : Fin g.1 := ⟨FiniteData.finValue _ i,
            NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ i)⟩
          have e : index pos = i := FiniteData.finValue_injective _ _ _
            (FiniteData.finiteIndexFromStrictBound_value _ _ _)
          apply NaturalOrder.toBookLE
          rw [bookMul_eq]
          exact e ▸ grid pos) grids.2.2.1 grids.2.2.2.1
        (fun i j h => grids.2.2.2.2 j i fun e => h e.symm) (by
          apply NaturalOrder.toBookLE
          simp only [bookMul_eq, bookPow_eq]
          unfold reserve
          rw [agreement]
          exact Nat.le_refl _)
      let rows := Rectangle.blockRows ring left right B (FiniteData.mul u v) reserve grids.1 grids.2.1
      have data := Rectangle.restrictRows ring _ _ _ rows res
      refine ⟨algebra.1, ring, algebra.2.2.1, algebra.2.2.2.1, algebra.2.2.2.2.2.1, ?_⟩
      simp only [bookMul_eq] at data
      exact data
    · intro positive
      have repeats : 0 < u*v := by
        by_cases hv : v = 0
        · simp [copies,z,hv] at positive
        exact Nat.mul_pos hu (Nat.pos_of_ne_zero hv)
      refine ⟨Nat.le_trans (Nat.le_mul_of_pos_right _ repeats) (Nat.le_add_right _ _), ?_⟩
      have nonzero : 0 < need := by
        have h : 0 < H*u := Nat.mul_pos (Nat.lt_of_lt_of_le (Nat.succ_pos _) (Nat.le_add_right _ _)) hu
        exact Nat.lt_of_lt_of_le h (Nat.le_add_left _ _)
      have large := Nat.pos_of_mul_pos_right (Nat.pos_of_mul_pos_right
        (Nat.lt_of_lt_of_le nonzero room))
      exact (Nat.le_log2 (n := w) (k := 1) (Nat.succ_ne_zero _)).mp large
  · exact none

open SquarePowerRates.UpperConstruction ScheduleData in
private def recipeBatch (field : _root_.Application.Field F)
    (order : PolynomialGrowth.DoublingOrder)
    (recipe : Σ' s : Nat, DoublingRecipeAtOrder order s)
    (rows : Array ShortRecipe.Row) (position B : Nat) (plan : GridPlan)
    (quote : Option MidpointCounts) : Option (Batch field B) :=
  (compileBatch false field order recipe rows position B plan quote).map (fun b => b.1)

-- A positive batch already contains the swap charges and the six
-- convolution axes, even if every sample and basis factor costs one.
-- Read just the selected row before deciding whether to fold its stages.
private def prefixFloor (s w B u v : Nat) :
    {z : Nat // ∀ (q : MidpointCounts) (d : Nat),
      let r := q.reserve s u v * w^(6*(B*(u*v))) * (d*d)
      0 < r → z ≤ r} := by
  refine ⟨((64^s)^u)^v * w^(6*(B*(u*v))), ?_⟩
  intro q d
  dsimp only [MidpointCounts.reserve]
  rw [Nat.mul_pow]
  intro pos
  have raw := Nat.pos_of_mul_pos_right pos
  have reserve := Nat.pos_of_mul_pos_right raw
  have samples := Nat.pos_of_mul_pos_right reserve
  apply Nat.le_trans _ (Nat.le_mul_of_pos_right _ (Nat.pos_of_mul_pos_left pos))
  apply Nat.mul_le_mul_right
  exact Nat.le_trans (Nat.le_mul_of_pos_left _ (Nat.pos_of_mul_pos_right samples))
    (Nat.le_mul_of_pos_right _ (Nat.pos_of_mul_pos_left reserve))

-- Even a prefix uses the full descent for the chosen grid.
-- Include both basis indices before building its interpolation rows.
private def descendedFloor (s w B u v d : Nat) :
    {z : Nat // ∀ q : MidpointCounts,
      let r := q.reserve s u v * w^(6*(B*(u*v))) * (d*d)
      0 < r → z ≤ r} := by
  let floor := prefixFloor s w B u v
  refine ⟨floor.val * (d*d),?_⟩
  intro q
  dsimp only
  intro h
  have raw := Nat.pos_of_mul_pos_right h
  have le := floor.property q 1
  simp only [Nat.mul_one] at le
  exact Nat.mul_le_mul_right _ (le raw)

-- A full layer and a prefix have different obligations. Only the
-- recursive layer has to pay the rate. A prefix may stop at any row
-- whose side covers the request and whose rank fits the layer.
-- The final path certifies the order independently of the prefix.
-- For longer prefixes restart at the witness baseline after row j.
-- No row beyond j contributes to the measured fold.
open SquarePowerRates.UpperConstruction ScheduleData in
private def triplingFrame (field : _root_.Application.Field F) (side : Nat)
    (incumbent : Option Nat) :
    Option {f : Frame field // side ≤ f.b} := do
  let target := bits (side-1)
  let (j,B,plan) := restrictedShape 2 target target ⟨0,target,1⟩ side
  let n := 16
  let order : PolynomialGrowth.DoublingOrder := ⟨n,NaturalOrder.toBookLE 4 n (show 4 ≤ 16 by decide)⟩
  let witness := ShortRecipe.triples n 2 n
  let path := if j < witness.size then witness else
    ShortRecipe.triples n 2 (j/2) ++ witness.extract 1 witness.size
  let recipe := ShortRecipe.select path order (NaturalOrder.toBookLE _ _ (Nat.le_refl _))
  if let some cap := incumbent then
    let index := FiniteData.finiteIndexFromStrictBound recipe.1.succ (min j recipe.1)
      (NaturalOrder.toBookLE _ _ (Nat.succ_le_succ (Nat.min_le_right _ _)))
    let row := recipe.2.1 index
    let w := (FiniteData.add (FiniteData.pred row.1) (FiniteData.pred row.2.1)).succ
    let d := (InterpolationAlgebra.nodeDegreeMinusTwo (max (w-1) plan.limit)).succ.succ
    let price := descendedFloor (FiniteData.finValue _ index) w B plan.rounds plan.blocks d
    if cap ≤ price.val then none
  -- The path already specifies every move up to j. Use its
  -- certified cached fold for price queries as well as for emission.
  let batch ← recipeBatch field order recipe path j B plan none
  if h : side ≤ batch.b then return ⟨batch.toFrame,h⟩ else none

-- A face can stop at the right endpoint of the first midpoint
-- interval. For B copies its side is x^(2*B) times the squared
-- class gain. Invert that gain before constructing any rank rows.
namespace FirstInterval

private def words (B : Nat) := wordBinomial (B-B/3) (B/3)
private def gain (B : Nat) := (words B * 2^(B-B/3))^2
private def limit (B : Nat) := max (6*B) (separationDegree (words B-1))
private def degree (m : Nat) := m*(m+1)/2+2
private def samples (B : Nat) := (1+6*B)*(1+separationDegree (words B-1))
private def diagonal (B : Nat) := samples B * 64^2 * (words B)^6

private def side (B x : Nat) := x^(2*B)*gain B
private def rank (B x : Nat) :=
  diagonal B * (2*x+1)^(6*B) * (degree (max (2*x) (limit B)))^2

private theorem degree_mono {a b : Nat} (le : a ≤ b) : degree a ≤ degree b :=
  Nat.add_le_add_right (Nat.div_le_div_right
    (Nat.mul_le_mul le (Nat.add_le_add_right le _))) _

-- The least covering starting axis also minimizes the rank for
-- this mass. The polynomial grid is independent of that axis.
private def axis (s k : Nat) :
    {x : Nat // s ≤ side (k+1) x ∧ ∀ y, s ≤ side (k+1) y →
      rank (k+1) x ≤ rank (k+1) y} := by
  let B := k+1
  have pos : 0 < gain B :=
    Nat.pow_pos (Nat.mul_pos (words_pos _ _) (Nat.pow_pos (by decide)))
  let a := leastWidth (2*k+1) (ceilRatio s (gain B))
  have e : 2*k+1+1 = 2*B := by unfold B; omega
  refine ⟨a.val,?_,?_⟩
  · have h := a.property.1
    have h := Nat.le_trans h (Nat.le_of_eq (congrArg (fun i => a.val^i) e))
    exact Nat.le_trans (ceil_spec pos).1 (Nat.mul_le_mul_right _ h)
  intro y h
  have le : a.val ≤ y := by
    apply Nat.le_of_not_lt
    intro small
    have miss := a.property.2 y small
    rw [e] at miss
    exact Nat.not_le_of_gt miss ((ceil_spec pos).2 _ h)
  have w := Nat.mul_le_mul_left 2 le
  exact Nat.mul_le_mul (Nat.mul_le_mul_left _
    (Nat.pow_le_pow_left (Nat.add_le_add_right w _) _))
    (Nat.pow_le_pow_left (degree_mono (Nat.max_le.mpr
      ⟨Nat.le_trans w (Nat.le_max_left _ _),Nat.le_max_right _ _⟩)) _)

-- Cancel word counts against the side gain. The remaining samples,
-- normalisation and grid degree give a lower bound on the entire tail.
private def floor (s B : Nat) :=
  samples B * 64^2 * (s*(2^(B/3))^2)^3 * (degree (limit B))^2

private theorem floor_le {s a B x : Nat} (ab : a ≤ B) (cover : s ≤ side B x) :
    floor s a ≤ rank B x := by
  have labels : words a ≤ words B := word_le (by omega) (by omega)
  have sep : separationDegree (words a-1) ≤ separationDegree (words B-1) := by
    have h := Nat.sub_le_sub_right labels 1
    exact Nat.mul_le_mul_left _ (Nat.add_le_add (Nat.pow_le_pow_left h _)
      (Nat.mul_le_mul (Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _)
        (Nat.add_le_add_right h _)))
  have grids : limit a ≤ limit B := Nat.max_le.mpr
    ⟨Nat.le_trans (Nat.mul_le_mul_left 6 ab) (Nat.le_max_left _ _),
      Nat.le_trans sep (Nat.le_max_right _ _)⟩
  have sampled : samples a ≤ samples B :=
    Nat.mul_le_mul (Nat.add_le_add_left (Nat.mul_le_mul_left 6 ab) 1)
      (Nat.add_le_add_left sep 1)
  have shape : side B x * (2^(B/3))^2 = (words B * (2*x)^B)^2 := by
    unfold side gain
    have two : 2^(B-B/3)*2^(B/3) = 2^B := by
      rw [← Nat.pow_add,Nat.sub_add_cancel (by omega : B/3 ≤ B)]
    rw [Nat.mul_comm 2 B,Nat.pow_mul,← Nat.mul_pow,← Nat.mul_pow,Nat.mul_pow 2 x,
      Nat.mul_assoc _ _ (2^(B/3)),Nat.mul_assoc _ _ (2^(B/3)),two]
    ac_rfl
  have bound := Nat.mul_le_mul cover (Nat.pow_le_pow_left
    (Nat.pow_le_pow_right (by decide : 0 < 2) (show a/3 ≤ B/3 by omega)) 2)
  rw [shape] at bound
  unfold floor rank
  apply Nat.mul_le_mul _ (Nat.pow_le_pow_left (degree_mono
    (Nat.le_trans grids (Nat.le_max_right _ _))) 2)
  unfold diagonal
  rw [Nat.mul_assoc (samples B * 64^2)]
  refine Nat.mul_le_mul (Nat.mul_le_mul_right _ sampled) ?_
  apply Nat.le_trans (Nat.pow_le_pow_left bound 3)
  rw [← Nat.pow_mul, Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm B]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.le_succ _) _)

private structure Choice (s : Nat) where
  B : Nat
  x : Nat
  price : Nat
  positive : 0 < B
  covers : s ≤ side B x
  bill : price = rank B x

private def offer (s k : Nat) : Choice s :=
  let a := axis s k
  ⟨k+1,a.val,rank (k+1) a.val,Nat.succ_pos _,a.property.1,rfl⟩

-- Stop as soon as the class and degree bound pays for the incumbent.
-- The bit length is only a termination bound, never a cutoff on B.
private def improve {s : Nat} (pos : 0 < s) : (fuel k : Nat) → (q : Choice s) →
    q.price < 2^(k+fuel) →
    {z : Choice s // z.price ≤ q.price ∧
      ∀ B x, k+2 ≤ B → s ≤ side B x → z.price ≤ rank B x}
  | 0,k,q,h => by
    have bound : 2^k ≤ floor s (k+2) := by
      have h : 2^k ≤ (s*(2^((k+2)/3))^2)^3 := by
        refine Nat.le_trans ?_ (Nat.pow_le_pow_left (Nat.le_mul_of_pos_left _ pos) 3)
        rw [← Nat.pow_mul,← Nat.pow_mul]
        exact Nat.pow_le_pow_right (by decide) (by omega)
      have d : 0 < (degree (limit (k+2)))^2 := Nat.pow_pos (by unfold degree; omega)
      have m : 0 < samples (k+2) := by unfold samples; exact Nat.mul_pos (by omega) (by omega)
      have p : 0 < samples (k+2) * 64^2 := Nat.mul_pos m (by decide)
      exact Nat.le_trans (Nat.le_trans h (Nat.le_mul_of_pos_left _ p)) (Nat.le_mul_of_pos_right _ d)
    exact ⟨q,Nat.le_refl _,fun B x b ok =>
      Nat.le_trans (Nat.le_of_lt h) (Nat.le_trans bound (floor_le b ok))⟩
  | fuel+1,k,q,h => by
    by_cases stop : q.price ≤ floor s (k+2)
    · exact ⟨q,Nat.le_refl _,fun B x b ok => Nat.le_trans stop (floor_le b ok)⟩
    let c := offer s (k+1)
    let best := if q.price ≤ c.price then q else c
    have le : best.price ≤ q.price ∧ best.price ≤ c.price := by
      unfold best
      split <;> exact ⟨by omega,by omega⟩
    let z := improve pos fuel (k+1) best (Nat.lt_of_le_of_lt le.1 (by
      rw [show k+1+fuel = k+(fuel+1) by omega]; exact h))
    refine ⟨z.val,Nat.le_trans z.property.1 le.1,?_⟩
    intro B x b ok
    by_cases eq : B = k+2
    · subst B
      exact Nat.le_trans z.property.1 (Nat.le_trans le.2 ((axis s (k+1)).property.2 x ok))
    exact z.property.2 B x (by omega) ok

private def minimum (s : Nat) (pos : 0 < s) :
    {q : Choice s // ∀ B x, 0 < B → s ≤ side B x → q.price ≤ rank B x} := by
  suffices ∀ first : Choice s, (∀ x, s ≤ side 1 x → first.price ≤ rank 1 x) →
      {q : Choice s // ∀ B x, 0 < B → s ≤ side B x → q.price ≤ rank B x} from
    this (offer s 0) (axis s 0).property.2
  intro first base
  let best := improve pos (bits first.price) 0 first (by rw [Nat.zero_add]; exact Nat.lt_log2_self)
  refine ⟨best.val,?_⟩
  intro B x b ok
  by_cases one : B = 1
  · subst B
    exact Nat.le_trans best.property.1 (base x ok)
  exact best.property.2 B x (by omega) ok
end FirstInterval

-- The first three cyclic convolutions already restrict to a square.
-- Price their powers before introducing any interpolation stages.
namespace CyclePower

private def raw (x k : Nat) := ((2*x-1)^3)^(k+1)
private def degree (x : Nat) :=
  if x ≤ 2 then 1 else FirstInterval.degree (2*(x-1))

private def rank (x k : Nat) :=
  raw x k * (degree x)^2

private theorem mono {x y i j : Nat} (h : x ≤ y) (le : i ≤ j) (pos : 1 ≤ y) :
    rank x i ≤ rank y j := by
  have w := Nat.sub_le_sub_right (Nat.mul_le_mul_left 2 h) 1
  have d : degree x ≤ degree y := by
    unfold degree
    split
    · split
      · exact Nat.le_refl _
      · unfold FirstInterval.degree; omega
    rw [ite_eq_right (by omega : ¬ y ≤ 2)]
    exact FirstInterval.degree_mono (Nat.mul_le_mul_left 2 (Nat.sub_le_sub_right h 1))
  exact Nat.mul_le_mul (Nat.le_trans (Nat.pow_le_pow_left (Nat.pow_le_pow_left w 3) _)
    (Nat.pow_le_pow_right (Nat.pow_pos (by omega)) (Nat.succ_le_succ le)))
    (Nat.pow_le_pow_left d _)

private structure Choice (s : Nat) where
  x : Nat
  k : Nat
  positive : 2 ≤ x
  cover : s ≤ x^(k+1)
  price : Nat
  bill : price = rank x k

-- Once width two covers the request, all larger powers cost at
-- least as much. The search compares the exact descended ranks.
private def search (s : Nat) (large : 2 ≤ s) (i : Nat) :
    {q : Choice s // ∀ y j, i ≤ j → s ≤ y^(j+1) → q.price ≤ rank y j} := by
  have lower (y j : Nat) (h : s ≤ y^(j+1)) : 2 ≤ y := by
    apply Nat.le_of_not_lt
    intro small
    have u := Nat.pow_le_pow_left (show y ≤ 1 by omega) (j+1)
    rw [Nat.one_pow] at u
    omega
  let x := leastWidth i s
  let q : Choice s := ⟨x.val,i,lower _ _ x.property.1,x.property.1,rank x.val i,rfl⟩
  by_cases hit : s ≤ 2^(i+1)
  · have le : x.val ≤ 2 := Nat.le_of_not_lt fun h => Nat.not_le_of_gt (x.property.2 _ h) hit
    exact ⟨q, fun y j ij ok => mono (Nat.le_trans le (lower y j ok)) ij
      (Nat.le_trans (by decide) (lower y j ok))⟩
  have bound : i+1 < bits s := Nat.lt_of_not_ge fun h =>
    hit (Nat.le_trans (fitsBits s) (Nat.pow_le_pow_right (by decide) h))
  let tail := search s large (i+1)
  let best := if q.price ≤ tail.val.price then q else tail.val
  have both : best.price ≤ q.price ∧ best.price ≤ tail.val.price := by
    unfold best
    split <;> exact ⟨by omega,by omega⟩
  refine ⟨best, ?_⟩
  intro y j ij ok
  by_cases same : i = j
  · subst j
    have le : x.val ≤ y := Nat.le_of_not_lt fun h => Nat.not_le_of_gt (x.property.2 _ h) ok
    exact Nat.le_trans both.1 (mono le (Nat.le_refl _) (Nat.le_trans (by decide) (lower y _ ok)))
  exact Nat.le_trans both.2 (tail.property y j (by omega) ok)
termination_by bits s - i
decreasing_by omega

-- Restrict a single row before taking its powers. A coefficient
-- lookup then uses the product of the small square decompositions.
private def repeatSquare {K : Type} (ring : ScalarAlgebra.CommRing K) (x r : Nat)
    (row : ProgramConstruction.MatrixRankDecomposition K ring x x x r) (k : Nat) :
    ProgramConstruction.MatrixRankDecomposition K ring
      (x^(k+1)) (x^(k+1)) (x^(k+1)) (r^(k+1)) := by
  induction k with
  | zero => simpa only [Nat.zero_add,Nat.pow_one] using row
  | succ k ih =>
    have product := @RankComplexity.MatrixPowers.matrixProductDecomposition K ring
      (x^(k+1)) (x^(k+1)) (x^(k+1)) x x x (r^(k+1)) r ih row
    simp only [bookMul_eq] at product
    rw [Nat.pow_succ x (k+1), Nat.pow_succ r (k+1)]
    exact product

private def binaryFrame (field : _root_.Application.Field F) (k : Nat) :
    {f : Frame field // f.b = 2^(k+1)} := by
  let ring := (_root_.Application.toBookField field).1
  refine ⟨⟨2^(k+1),fun _ => raw 2 k,1,fun _ => .inl ?_⟩,rfl⟩
  let small := Rectangle.middleRows ring 1 (Rectangle.linearRows ring)
  rw [Nat.mul_one]
  exact repeatSquare ring 2 27 small k

open SquarePowerRates.UpperConstruction in
private def frame (field : _root_.Application.Field F) (x k : Nat) (positive : 2 ≤ x) :
    {f : Frame field // f.b = x^(k+1)} := by
  by_cases binary : x = 2
  · subst x; exact binaryFrame field k
  let a := x-1
  let base := ScalarAlgebra.fieldRing F (_root_.Application.toBookField field)
  let algebra := Deferred.grids base (FiniteData.add a a) 0
  let ring := algebra.2.1
  let d := algebra.2.2.2.2.1
  refine ⟨⟨x^(k+1),fun _ => raw x k,d,fun _ => .inr ?_⟩, rfl⟩
  let grid := algebra.2.2.2.2.2.2
  have small := Rectangle.middleRows ring a (Rectangle.convolutionRows ring a a grid.1 grid.2.1)
  have axis : a.succ = x := by unfold a; omega
  have width : (FiniteData.add a a).succ = 2*x-1 := by
    rw [bookAdd_eq, ← axis]
    change a+a+1 = 2*(a+1)-1
    omega
  have price : let w := (FiniteData.add a a).succ; FiniteData.mul (FiniteData.mul w w) w = (2*x-1)^3 := by
    dsimp only
    rw [width,bookMul_eq,bookMul_eq,Nat.pow_succ,Nat.pow_two]
  rw [price,axis] at small
  exact ⟨algebra.1,ring,algebra.2.2.1,algebra.2.2.2.1,algebra.2.2.2.2.2.1,
    repeatSquare ring x ((2*x-1)^3) small k⟩

end CyclePower

-- The order certificate continues independently after the prefix.
-- Only the first interval is billed. Require its actual schedule,
-- side and descended rank to agree with the minimizing calculation.
open SquarePowerRates.UpperConstruction ScheduleData in
private def intervalFrame (field : _root_.Application.Field F) (side : Nat)
    (incumbent : Option Nat) :
    Option {f : Frame field // side ≤ f.b} := Id.run do
  let other := triplingFrame field side incumbent
  let target := max 1 side
  let q := (FirstInterval.minimum target (Nat.le_max_left _ _)).val
  if let some cap := incumbent then
    if cap ≤ q.price then return other
  if let some f := other then
    if f.val.rank ≤ q.price then return other
  let n := 16
  let order : PolynomialGrowth.DoublingOrder := ⟨n,NaturalOrder.toBookLE 4 n (show 4 ≤ 16 by decide)⟩
  let rows := ShortRecipe.midpointRows n q.x 0 1
  let witness := ShortRecipe.triples n 2 n
  let path := rows ++ witness.extract 1 witness.size
  let recipe := ShortRecipe.select path order (NaturalOrder.toBookLE _ _ (Nat.le_refl _))
  let counts : MidpointCounts := ⟨(FirstInterval.words q.B)^6,1,
    FirstInterval.side q.B q.x,FirstInterval.samples q.B⟩
  let some batch := recipeBatch field order recipe rows (rows.size-1) q.B
      ⟨FirstInterval.limit q.B,1,1⟩ (some counts) | return other
  if batch.toFrame.rank ≠ q.price then return other
  if cover : side ≤ batch.b then return some ⟨batch.toFrame,cover⟩
  return other

-- Keep the cheaper covering restriction. Both the compiler and the
-- emitter see the same row count. A recursive strip must also retain
-- the precision floor used by the minimum-cost proof.
private def geometryFrame (field : _root_.Application.Field F) (side floor : Nat) :
    Option {f : Frame field // side ≤ f.b} := Id.run do
  let q := (CyclePower.search (max 2 side) (Nat.le_max_left _ _) 0).val
  if q.price < floor then return intervalFrame field side none
  let f := CyclePower.frame field q.x q.k q.positive
  if f.val.rank ≠ q.price then return intervalFrame field side none
  let other := intervalFrame field side (some q.price)
  if let some candidate := other then
    if floor ≤ candidate.val.rank ∧ candidate.val.rank ≤ q.price then return other
  return some ⟨f.val,Nat.le_trans (Nat.le_max_right _ _) (Nat.le_trans q.cover
    (Nat.le_of_eq f.property.symm))⟩

-- The rate check already gives at least two bits of side for each
-- block copy. This is a consequence of the measured price and adds
-- no size constraint to the search.
private theorem blockRoom {B p w d copies total height : Nat} (hp : 1 ≤ p)
    (paid : 0 < total → B ≤ copies ∧ 2 ≤ w)
    (rate : (3+rankBits (copyBits w) d copies)*(4*p) ≤ height*total*(9*p+1)) :
    2*B ≤ height*total := by
  have pos : 0 < height*total*(9*p+1) :=
    Nat.lt_of_lt_of_le (Nat.mul_pos (by omega) (by omega)) rate
  obtain ⟨copies_le,width⟩ := paid (Nat.pos_of_mul_pos_left (Nat.pos_of_mul_pos_right pos))
  have bits_le : 6*16 ≤ copyBits w := by
    have h := Nat.pow_le_pow_left width (6*16)
    exact Nat.le_trans ((Nat.le_log2 (n := w^(6*16)) (Nat.ne_of_gt (Nat.pow_pos (by omega)))).mpr h)
      (Nat.le_succ _)
  have enough : 6*B ≤ rankBits (copyBits w) d copies := by
    have mul := Nat.mul_le_mul bits_le copies_le
    unfold rankBits
    omega
  apply Nat.le_of_mul_le_mul_right (c := 9*p+1) _ (by omega)
  refine Nat.le_trans ?_ rate
  calc
    _ = B * (2*(9*p+1)) := by ac_rfl
    _ ≤ B * (6*(4*p)) := Nat.mul_le_mul_left _ (by omega)
    _ = (6*B)*(4*p) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_right _ (by omega)

-- Keep the lower bound available before constructing the full
-- interpolation schedule, including on the general midpoint path.
private structure Offer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) where
  lower : Nat
  base : 128 ≤ lower
  make : Unit → {l : Layer field p hp required // 2^lower ≤ l.b}

-- A midpoint proposal names a row before the independent order
-- witness. Its quoted price is also a ceiling on the realised rank.
private inductive Proposal where
  | regular
  | triple (x steps : Nat) (grid : GridPlan)
  | midpoint (rows : Array ShortRecipe.Row) (plan : MidpointPlan)

open SquarePowerRates.UpperConstruction ScheduleData in
private def priceRecipe (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (order : PolynomialGrowth.DoublingOrder)
    (recipe : Σ' s : Nat, DoublingRecipeAtOrder order s)
    (B : Nat) (proposal : Proposal) (required : Nat)
    (lower : Nat) (low : lower ≤ 2*B)
    (otherwise : Unit → {l : Layer field p hp required // 2^lower ≤ l.b}) :
    {l : Layer field p hp required // 2^lower ≤ l.b} := by
  let rows := match proposal with
    | .midpoint path _ => path
    | .triple x k _ => ShortRecipe.triples order.1 x k
    | .regular => #[]
  let realize := recipeBatch field order recipe rows
  let (position,grid,quote) := match proposal with
    | .regular => (recipe.1-1,interpolationGrid field p order recipe (recipe.1-1) B required,none)
    | .triple _ _ plan => (recipe.1-1,plan,none)
    | .midpoint path plan => (path.size-1,⟨plan.limit,plan.rounds,plan.blocks⟩,some plan.counts)
  let keep := match proposal with
    | .regular => false
    | _ => true
  match compileBatch keep field order recipe rows position B grid quote with
  | none => exact otherwise ()
  | some priced =>
    let batch := priced.1
    let trim := fun side => match proposal with
      | .regular => none
      | .triple x steps plan =>
        let (j,copies,shape) := restrictedShape x steps B plan side
        (realize j copies shape none).map Batch.toFrame
      | .midpoint path plan =>
        -- Keep the measured block, but charge only the repetitions
        -- needed for this face and rebuild the smaller node grid.
        -- Here one block contributes t, while the full batch
        -- groups all v blocks before adding the recovered square.
        let need := max 1 (ceilRatio (bits (side-1)) plan.counts.side.log2)
        let v := min plan.blocks need
        let u := min plan.rounds (ceilRatio need v)
        (realize (path.size-1) B ⟨u*(grid.limit/plan.rounds),u,v⟩ none).map Batch.toFrame
    let r := rankBits (copyBits batch.radix) (bits (batch.degree*batch.degree)) batch.budget
    let ceiling := match proposal with
      | .midpoint _ plan => plan.price
      | _ => r
    by_cases ok : r ≤ ceiling ∧ required ≤ batch.side.log2*batch.repeats ∧
        (3+r)*(4*p) ≤ batch.side.log2*batch.repeats*(9*p+1) ∧ fitsReference p hp r = true
    · obtain ⟨_,size,rate,better⟩ := ok
      have price := fitsLayer (w := batch.radix) (d := batch.degree) (copies := batch.budget)
        (total := batch.repeats) batch.positive size rate
      rw [← batch.power] at price
      have covered : 2^lower ≤ batch.b := by
        have h := Nat.le_trans low (blockRoom hp batch.paid rate)
        rw [batch.power]
        exact (fitsLayer (w := batch.radix) (d := batch.degree) (copies := batch.budget)
          batch.positive h rate).1
      have bound := Nat.mul_le_mul_right (batch.degree*batch.degree) batch.fits
      have cost := Nat.le_trans (Nat.pow_le_pow_left (Nat.mul_le_mul_left 5 bound) (4*p)) price.2
      refine ⟨⟨batch.toFrame, trim, price.1, cost, Or.inr ?_⟩,covered⟩
      apply Nat.lt_of_le_of_lt bound
      exact Nat.lt_of_le_of_lt (Nat.le_trans (fitsRank _ _ _)
        (Nat.pow_le_pow_right (by decide) (fitsReference_sound better))) (referenceSide field p hp)
    · -- A whole-copy estimate can fail even on an affordable batch.
      -- In that case check the separate charge against the measured
      -- side, the requested size and the same reference ceiling.
      let direct := priced.2 ()
      let fine := direct.val
      by_cases fits : fine ≤ ceiling ∧ max lower required ≤ batch.b.log2 ∧
          bits (5^(4*p)) + fine*(4*p) ≤ batch.b.log2*(9*p+1) ∧
          fitsReference p hp fine = true
      · obtain ⟨_,size,rate,better⟩ := fits
        have positive : batch.b ≠ 0 := by
          rw [batch.power]
          exact Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero batch.positive))
        have side := Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) size)
          (Nat.log2_self_le positive)
        refine ⟨⟨batch.toFrame, trim, Nat.le_trans (Nat.pow_le_pow_right (by decide)
          (Nat.le_max_right _ _)) side,wholeLayer positive direct.property rate, Or.inr ?_⟩,
          Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)) side⟩
        exact Nat.lt_of_le_of_lt (Nat.le_trans direct.property
          (Nat.pow_le_pow_right (by decide) (fitsReference_sound better))) (referenceSide field p hp)
      · exact otherwise ()

private def regularOffer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (within : required ≤ (16*(72*p))^2)
    (order : PolynomialGrowth.DoublingOrder) (big : FiniteData.NatLE 16 order.1) :
    Offer field p hp required := by
  let floor := min (2*(16*order.1)) ((16*(72*p))^2)
  let regular : Unit → {l : Layer field p hp required // 2^floor ≤ l.b} := fun _ => by
    let recipe := ShortRecipe.select (ShortRecipe.build order.1) order big
    let B := SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockSizeAtOrder order recipe.1
    have block : 16*order.1 ≤ B := by
      have h := NaturalOrder.fromBookLE _ _
        (SquarePowerRates.UpperConstruction.ScheduleData.compilerBlockBoundsAtOrder order recipe.1).2.1
      simp only [bookMul_eq, bookAdd_eq] at h
      exact h
    exact priceRecipe field p hp order recipe B .regular required floor
      (Nat.le_trans (Nat.min_le_left _ _) (Nat.mul_le_mul_left 2 block)) (fun _ =>
        let l := referenceLayer field p hp (max required floor)
          (Nat.max_le.mpr ⟨within,Nat.min_le_right _ _⟩)
        ⟨⟨l.toFrame,l.restrict,Nat.le_trans (Nat.pow_le_pow_right (by decide)
          (Nat.le_max_left _ _)) l.size,l.cost,l.improves⟩,
          Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)) l.size⟩)
  have enough : 16 ≤ order.1 := NaturalOrder.fromBookLE _ _ big
  have cap : 128 ≤ (16*(72*p))^2 := Nat.le_trans (by omega : 128 ≤ 16*(72*p))
    (Nat.le_pow (by decide : 0 < 2))
  have first : 128 ≤ 2*(16*order.1) := Nat.le_trans (by decide : 128 ≤ 2*(16*16))
    (Nat.mul_le_mul_left 2 (Nat.mul_le_mul_left 16 enough))
  exact ⟨floor,Nat.le_min.mpr ⟨first,cap⟩,regular⟩

private def tripleOffer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (regular : Offer field p hp required)
    (n x k B : Nat) (grid : GridPlan) : Offer field p hp required := by
  by_cases ok : 16 ≤ n ∧ 64 ≤ B
  · obtain ⟨large,blocks⟩ := ok
    let o : PolynomialGrowth.DoublingOrder := ⟨n,NaturalOrder.toBookLE 4 n (Nat.le_trans (by decide) large)⟩
    let h := NaturalOrder.toBookLE _ _ large
    exact ⟨min (2*B) regular.lower, Nat.le_min.mpr ⟨by omega,regular.base⟩, fun _ =>
      priceRecipe field p hp o (ShortRecipe.select (ShortRecipe.triples n x k) o h) B
        (.triple x k grid) required (min (2*B) regular.lower) (Nat.min_le_left _ _) (fun _ =>
          let l := regular.make ()
          ⟨l.val,Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.min_le_right (2*B) regular.lower)) l.property⟩)⟩
  · exact regular

private def midpointOffer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (regular : Offer field p hp required)
    (plan : MidpointPlan) : Offer field p hp required := by
  let B := plan.mass
  by_cases ok : 64 ≤ B
  · let lower := min (2*B) regular.lower
    refine ⟨lower,Nat.le_min.mpr ⟨by omega,regular.base⟩,fun _ => ?_⟩
    let n := 16
    let o : PolynomialGrowth.DoublingOrder :=
      ⟨n,NaturalOrder.toBookLE 4 n (show 4 ≤ 16 by decide)⟩
    let rows := ShortRecipe.midpointRows n plan.start plan.depth plan.intervals
    let witness := ShortRecipe.triples n 2 n
    let path := rows ++ witness.extract 1 witness.size
    let recipe := ShortRecipe.select path o (NaturalOrder.toBookLE _ _ (Nat.le_refl _))
    exact priceRecipe field p hp o recipe B (.midpoint rows plan)
      required lower (Nat.min_le_left _ _) (fun _ =>
        let l := regular.make ()
        ⟨l.val,Nat.le_trans (Nat.pow_le_pow_right (by decide)
          (Nat.min_le_right (2*B) regular.lower)) l.property⟩)
  · exact regular

private def offerAtOrder (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (within : required ≤ (16*(72*p))^2)
    (order : PolynomialGrowth.DoublingOrder) (big : FiniteData.NatLE 16 order.1) :
    Offer field p hp required := by
  let regular := regularOffer field p hp required within order big
  -- Both prices count rank bits, including the diagonal reserve and
  -- basis descent. Try the lower price first, breaking ties in favour
  -- of the midpoint. Each proposal still has to certify its own rate.
  match midpointPath p order.1 required, triplePath p order.1 required with
  | none, none => exact regular
  | some plan, none => exact midpointOffer field p hp required regular plan
  | none, some (n,x,k,B,grid,_) =>
    exact tripleOffer field p hp required regular n x k B grid
  | some plan, some (n,x,k,B,grid,price) =>
    if plan.price ≤ price then
      exact midpointOffer field p hp required
        (tripleOffer field p hp required regular n x k B grid) plan
    else
      exact tripleOffer field p hp required
        (midpointOffer field p hp required regular plan) n x k B grid

private def scheduleAt (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (required : Nat) (within : required ≤ (16*(72*p))^2) : Offer field p hp required := by
  let units := 2*p
  let sol := PolynomialGrowth.leastDoublingOrderAtRate units
  let order : PolynomialGrowth.DoublingOrder := ⟨sol.1, sol.2.1⟩
  have big := PolynomialGrowth.leastDoublingOrderAtRateSupportsRecipe units
    (NaturalOrder.toBookLE _ _ (show 1 ≤ 2*p by omega))
  exact offerAtOrder field p hp required within order big

-- Recursion needs a nontrivial radix, and the minimum-price argument
-- needs the side to cover the precision. Neither requires the full
-- range of the single-block emitter.
private def offer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    Offer field p hp (max 8 (bits p)) := by
  have narrow : p.log2 < p :=
    Nat.lt_of_lt_of_le Nat.lt_two_pow_self (Nat.log2_self_le (by omega : p ≠ 0))
  exact scheduleAt field p hp _ (Nat.le_trans (by unfold bits; omega : max 8 (bits p) ≤ 16*(72*p))
    (Nat.le_pow (by decide : 0 < 2)))

private def layer (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    Layer field p hp (max 8 (bits p)) :=
  ((offer field p hp).make ()).val

-- All proposals refine blocks of at least 64 copies. Only compute the
-- tighter block bound when the uniform 128 bits do not already suffice.
private def available (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (demand : Nat) : {h : Nat // 2^h ≤ (layer field p hp).b} :=
  if demand ≤ 128 then
    ⟨128,Nat.le_trans (Nat.pow_le_pow_right (by decide) (offer field p hp).base)
      ((offer field p hp).make ()).property⟩
  else
    let o := offer field p hp
    if demand ≤ o.lower then ⟨o.lower,(o.make ()).property⟩
    else
      let l := layer field p hp
      have pos := Nat.lt_of_lt_of_le (Nat.pow_pos (by decide : 0 < 2)) l.size
      ⟨l.b.log2,Nat.log2_self_le (Nat.ne_of_gt pos)⟩

private def fitsDecision (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) (x : Nat) :
    Decidable (x ≤ (layer field p hp).b) :=
  let o := available field p hp (bits x)
  if h : bits x ≤ o.val then
    .isTrue (Nat.le_trans (fitsBits x)
      (Nat.le_trans (Nat.pow_le_pow_right (by decide) h) o.property))
  else inferInstance

private theorem areaLower (field : _root_.Application.Field F) (b r : Nat)
    (data : ProgramConstruction.MatrixRankDecomposition F
      (_root_.Application.toBookField field).1 b b b r) (pos : 1 ≤ b) : b*b ≤ r := by
  let i := FiniteData.finiteIndexFromStrictBound b 0 (NaturalOrder.toBookLE _ _ pos)
  have rank := @ProgramConstruction.matrixRankLE_of_decomposition F
    (_root_.Application.toBookField field).1 b b b r data
  have h : FiniteData.mul b b ≤ r := NaturalOrder.fromBookLE _ _
    (@ProgramConstruction.RectangularRankLower.rectangularRankPairBounds F
      (_root_.Application.toBookField field) b b b r i i i rank).1
  rwa [bookMul_eq] at h

-- Crop all three coordinates while the rows are still over the coefficient
-- ring. Only the requested entries ever acquire the two basis indices.
open RankComplexity.RingBasisDescent TensorCalculus in
private def Frame.rectangle (l : Frame field) (m k n : Nat)
    (hm : m ≤ l.b) (hk : k ≤ l.b) (hn : n ≤ l.b) :
    ProgramConstruction.MatrixRankDecomposition F (_root_.Application.toBookField field).1
      m n k l.rank := by
  rcases l.rows () with data | rows
  · exact ProgramConstruction.restrictMatrixRankDecomposition F
      (_root_.Application.toBookField field).1 m n k l.b l.b l.b
      (NaturalOrder.toBookLE _ _ hm) (NaturalOrder.toBookLE _ _ hn)
      (NaturalOrder.toBookLE _ _ hk) l.rank data
  let ring := rows.2.1
  let base := (_root_.Application.toBookField field).1
  let raw := l.raw ()
  let crop := ProgramConstruction.restrictMatrixRankDecomposition rows.1 ring m n k l.b l.b l.b
    (NaturalOrder.toBookLE _ _ hm) (NaturalOrder.toBookLE _ _ hn)
    (NaturalOrder.toBookLE _ _ hk) raw rows.2.2.2.2.2
  have result := tensor_basis_descent F rows.1 (MatrixFormats.Pos m k)
    (MatrixFormats.Pos k n) (MatrixFormats.Pos m n) base ring rows.2.2.1 rows.2.2.2.1 l.degree
    rows.2.2.2.2.1 (ProgramConstruction.matrixCoefficientTensor F base m n k)
    (ProgramConstruction.matrixCoefficientTensor rows.1 ring m n k)
    (fun a b c => project_indicator F rows.1 base ring rows.2.2.1 rows.2.2.2.1
      (finEqual k a.2 b.1) (finEqual n b.2 c.2) (finEqual m c.1 a.1)) raw crop
  rw [bookMul_eq, bookMul_eq] at result
  exact result

private def Frame.descend (l : Frame field) :
    ProgramConstruction.MatrixRankDecomposition F (_root_.Application.toBookField field).1
      l.b l.b l.b l.rank := by
  let raw := l.raw ()
  rcases l.rows () with data | rows
  · exact data
  have result := @SquarePowerRates.RingSeeds.descendPackedSquareDecomposition F rows.1
    (_root_.Application.toBookField field) rows.2.1 rows.2.2.1 rows.2.2.2.1
    l.degree rows.2.2.2.2.1 l.b raw rows.2.2.2.2.2
  rw [bookMul_eq, bookMul_eq] at result
  exact result

-- The rank test already pays for five copies. Use the entire quotient
-- and also the power of two certified by the bit length of the side.
-- Both fit the existing exponent without constructing b^(p+1).
private def boundaryScale (b r p : Nat) :=
  max (5*r/(b*b)) (2^((b.log2*(p+1))/(4*p)))

private theorem boundaryScale_spec {p b r : Nat} (hb : 0 < b) (area : b*b ≤ r)
    (cost : (5*r)^(4*p) ≤ b^(9*p+1)) :
    4 + r/(b*b) ≤ boundaryScale b r p ∧ (boundaryScale b r p)^(4*p) ≤ b^(p+1) := by
  have pos := Nat.mul_pos hb hb
  constructor
  · refine Nat.le_trans ((Nat.le_div_iff_mul_le pos).2 ?_) (Nat.le_max_left _ _)
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self r (b*b)
    omega
  unfold boundaryScale
  rcases Nat.le_total (5*r/(b*b)) (2^((b.log2*(p+1))/(4*p))) with h | h
  · rw [Nat.max_eq_right h, ← Nat.pow_mul]
    exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.div_mul_le_self _ _))
      (by rw [Nat.pow_mul]; exact Nat.pow_le_pow_left (Nat.log2_self_le (Nat.ne_of_gt hb)) _)
  rw [Nat.max_eq_left h]
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos pos : 0 < (b*b)^(4*p))
  rw [← Nat.mul_pow, show (b*b)^(4*p) = b^(2*(4*p)) by rw [Nat.pow_mul b 2, Nat.pow_two],
    ← Nat.pow_add, show 2*(4*p)+(p+1) = 9*p+1 by omega]
  exact Nat.le_trans (Nat.pow_le_pow_left (Nat.mul_div_le _ _) _) cost

private def assemble (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    {required : Nat} (l : Layer field p hp required) (large : 8 ≤ required) : Seed field p := by
  let r := l.toFrame.rank
  -- Reading a bound must not expand every restriction in the seed.
  -- Share one descent between the three coefficient maps and keep
  -- its formal tensor equality with the maps.
  let rows := Thunk.mk fun _ => l.toFrame.descend
  let data : ProgramConstruction.MatrixRankDecomposition F
      (_root_.Application.toBookField field).1 l.b l.b l.b r :=
    ⟨fun i => rows.get.1 i, fun i => rows.get.2.1 i, fun i => rows.get.2.2.1 i, rows.get.2.2.2⟩
  have big : 256 ≤ l.b := Nat.le_trans (by decide : 256 ≤ 2^8)
    (Nat.le_trans (Nat.pow_le_pow_right (by decide) large) l.size)
  have pos : 1 ≤ l.b := Nat.le_trans (by decide) big
  have area := areaLower field l.b r data pos
  have ok := directBoundary pos area l.cost
  have scale := boundaryScale_spec pos area l.cost
  exact ⟨l.b, r, boundaryScale l.b r p, data, big, Nat.le_trans (Nat.le_add_right _ _) scale.1,
    Nat.le_trans ok.1 (Nat.mul_le_mul_left _ scale.1), scale.2⟩

-- Split off all but the first 97 significant bits of b. Keep the
-- remainder of the exponent division in the small radicand. Taking
-- its integer root loses less than one unit at the retained scale.
private def leadingScale (b p : Nat) (hp : 1 ≤ p) :
    {L : Nat // L^(4*p) ≤ b^(p+1)} := by
  let shift := b.log2-96
  let head := b >>> shift
  let e := shift*(p+1)
  let target := head^(p+1) * 2^(e%(4*p))
  let q := leastWidth (4*p-1) (target+1)
  have ix : 4*p-1+1 = 4*p := by omega
  have positive : 0 < q.val := by
    have h := q.property.1
    apply Nat.pos_of_ne_zero
    intro hq
    rw [hq,Nat.zero_pow (Nat.succ_pos _)] at h
    omega
  have root : (q.val-1)^(4*p) ≤ target := by
    have h := q.property.2 (q.val-1) (by omega)
    exact Nat.le_trans (Nat.le_of_eq (congrArg (fun k : Nat => (q.val-1)^k) ix.symm))
      (Nat.le_of_lt_succ h)
  refine ⟨(q.val-1)*2^(e/(4*p)), ?_⟩
  have cut : head*2^shift ≤ b := by
    unfold head
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_mul_le_self _ _
  rw [Nat.mul_pow, ← Nat.pow_mul]
  apply Nat.le_trans (Nat.mul_le_mul_right _ root)
  unfold target
  rw [Nat.mul_assoc, ← Nat.pow_add, Nat.mul_comm (e/(4*p)), Nat.mod_add_div]
  unfold e
  rw [Nat.pow_mul, ← Nat.mul_pow]
  exact Nat.pow_le_pow_left cut _

private def refineScale (s : Seed field p) (hp : 1 ≤ p) : Seed field p := by
  let h := leadingScale s.b p hp
  refine ⟨s.b,s.rank,max s.L h.val,s.data,s.large,Nat.le_trans s.growth (Nat.le_max_left _ _),
    Nat.le_trans s.paid (Nat.mul_le_mul_left _ (Nat.le_max_left _ _)),?_⟩
  rcases Nat.le_total s.L h.val with le | le
  · rw [Nat.max_eq_right le]; exact h.property
  rw [Nat.max_eq_left le]; exact s.rate

def selected (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) : Seed field p :=
  (assemble field p hp (layer field p hp) (Nat.le_max_left _ _)).refineScale hp

private theorem selectedPrecisionFits (field : _root_.Application.Field F)
    (p : Nat) (hp : 1 ≤ p) : p ≤ (selected field p hp).b :=
  Nat.le_trans (fitsBits p) (Nat.le_trans
    (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)) (layer field p hp).size)

def overhead (s : Seed field p) := ProgramConstruction.blockOverhead s.b s.b s.b s.rank

private theorem atomic_cost (x : Atomic.UnrolledProgram field m k n) :
    let c := Atomic.programOperationCounts x
    c.1 + c.2 = @MatrixFormats.algorithmCost F m k n x.algorithm := by
  let c := @rdpc.MatrixMultiplicationExponent.Application.multiplicationProgramOperationCounts F m k n x.algorithm
  have h := @rdpc.MatrixMultiplicationExponent.Application.multiplicationProgramOperationCountsWithinCost
    F m k n x.algorithm
  have eq : FiniteData.add c.2 c.1 = @MatrixFormats.algorithmCost F m k n x.algorithm :=
    ProgramConstruction.InputPadding.padding_width _ _ h.2
  rw [bookAdd_eq, Nat.add_comm] at eq
  exact eq

private theorem overhead_eq (s : Seed field p) :
    s.overhead = 2*s.rank*(s.b*s.b+s.b*s.b+s.b*s.b) := by
  simp only [overhead, ProgramConstruction.blockOverhead, bookMul_eq, bookAdd_eq]

private theorem oneLayer (m k n r : Nat) :
    ProgramConstruction.powerCost m n k r 1 = r + 2*r*(m*n+m*k+n*k) := by
  change FiniteData.add (FiniteData.mul r 1) (FiniteData.mul (FiniteData.mul 2 r)
    (FiniteData.add (FiniteData.add (FiniteData.mul (FiniteData.mul m n) 1)
      (FiniteData.mul (FiniteData.mul m k) 1)) (FiniteData.mul (FiniteData.mul n k) 1))) = _
  simp only [bookAdd_eq, bookMul_eq, Nat.mul_one]

private theorem layerBound (s : Seed field p) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) :
    s.rank + 2*s.rank*(m*n+m*k+n*k) + m*n ≤ (7*s.rank+2) * (m*k*n) := by
  have mn := Nat.mul_le_mul_right n (Nat.le_mul_of_pos_right m hk)
  have mk := Nat.le_mul_of_pos_right (m*k) hn
  have nk : n*k ≤ m*k*n := by
    rw [Nat.mul_comm n k]; exact Nat.mul_le_mul_right n (Nat.le_mul_of_pos_left _ hm)
  have vol := Nat.mul_pos (Nat.mul_pos hm hk) hn
  have h := Nat.mul_le_mul_left (2*s.rank) (Nat.add_le_add (Nat.add_le_add mn mk) nk)
  have h' : 7*s.rank+1 ≤ 7*s.rank+2 := Nat.le_succ _
  apply Nat.le_trans _ (Nat.mul_le_mul_right _ h')
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc 7]
  have t := Nat.le_mul_of_pos_right s.rank vol
  have hh : 2*s.rank*(m*n+m*k+n*k) ≤ 6*(s.rank*(m*k*n)) := by
    refine Nat.le_trans h (Nat.le_of_eq ?_)
    rw [← Nat.two_mul, ← Nat.succ_mul, ← Nat.mul_assoc 6]
    rw [show 6 = 2*(Nat.succ 2) from rfl]
    ac_rfl
  omega

def crop (s : Seed field p) (m k n : Nat) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n)
    (a : m ≤ s.b) (e : k ≤ s.b) (c : n ≤ s.b) :
    Budget field m k n ((7*s.rank+2) * (m*k*n)) := by
  let result := @ProgramConstruction.compileRankRectangle F (_root_.Application.toBookField field).1
    m n k s.b s.b s.b (NaturalOrder.toBookLE _ _ a) (NaturalOrder.toBookLE _ _ c)
    (NaturalOrder.toBookLE _ _ e) s.rank s.data
  let code : Atomic.UnrolledProgram field m k n := ⟨result.1, result.2.1⟩
  refine ⟨.leaf code, ?_⟩
  change (Atomic.programOperationCounts code).1 + (Atomic.programOperationCounts code).2 + m*n ≤ _
  have eq : @MatrixFormats.algorithmCost F m k n code.algorithm =
      ProgramConstruction.powerCost m n k s.rank 1 := result.2.2
  rw [atomic_cost, eq, oneLayer]
  exact s.layerBound hm hk hn

-- A level combines three pairs of faces of its own square. Charge
-- that area once, even when the recursion above it has many levels.
private theorem powerStep (b r d : Nat) :
    ProgramConstruction.powerCost b b b r (d+1) =
      r * ProgramConstruction.powerCost b b b r d + 6*r*(b*b)^(d+1) := by
  let face := FiniteData.mul (FiniteData.mul b b) (FiniteData.pow (FiniteData.mul b b) d)
  change FiniteData.add (FiniteData.mul r (ProgramConstruction.powerCost b b b r d))
    (FiniteData.mul (FiniteData.mul 2 r) (FiniteData.add (FiniteData.add face face) face)) = _
  simp only [face, bookAdd_eq, bookMul_eq, bookPow_eq, Nat.pow_succ']
  rw [← Nat.two_mul, ← Nat.succ_mul, show Nat.succ 2 = 3 from rfl, show 6 = 2*3 from rfl]
  have regroup (x : Nat) : (2*r)*(3*x) = (2*3*r)*x := calc
    (2*r)*(3*x) = ((2*r)*3)*x := (Nat.mul_assoc _ _ _).symm
    _ = (2*(r*3))*x := congrArg (fun y => y*x) (Nat.mul_assoc _ _ _)
    _ = (2*(3*r))*x := congrArg (fun y => (2*y)*x) (Nat.mul_comm r 3)
    _ = (2*3*r)*x := congrArg (fun y => y*x) (Nat.mul_assoc _ _ _).symm
  rw [regroup]

-- A complete power spends 6*r face operations per level. Reserve
-- u per output whenever a single step can replenish that reserve.
private theorem reserveBudget (s : Seed field p) (u : Nat)
    (step : (6*s.rank+u)*(s.b*s.b) ≤ s.b*s.b*s.L*u) (d : Nat) :
    ProgramConstruction.powerCost s.b s.b s.b s.rank d +
      u*(s.b*s.b)^d ≤ (u+1)*(s.b*s.b*s.L)^d := by
  induction d with
  | zero =>
    change 1 + u*(s.b*s.b)^0 ≤ _
    rw [Nat.pow_zero, Nat.pow_zero, Nat.mul_one, Nat.mul_one, Nat.add_comm]; exact Nat.le_refl _
  | succ d ih =>
    let r := s.rank
    let area := s.b*s.b
    let M := area*s.L
    let cost := ProgramConstruction.powerCost s.b s.b s.b r d
    have hr : r ≤ M := Nat.le_trans (Nat.le_succ _) s.paid
    rw [powerStep, Nat.add_assoc, ← Nat.add_mul, Nat.pow_succ', ← Nat.mul_assoc (6*s.rank+u)]
    calc
      _ ≤ M*cost + M*u*area^d :=
        Nat.add_le_add (Nat.mul_le_mul_right _ hr) (Nat.mul_le_mul_right _ step)
      _ = M*(cost + u*area^d) := by rw [Nat.mul_add, Nat.mul_assoc M u]
      _ ≤ M*((u+1)*M^d) := Nat.mul_le_mul_left _ ih
      _ = _ := by change _ = (u+1)*M^(d+1); rw [Nat.pow_succ]; ac_rfl

-- The same coefficient must pay for a strip of width b and must
-- replenish the reserve at a complete level. Take the least integer
-- satisfying both inequalities, retaining one unit per output.
private def unitCost (s : Seed field p) :=
  max (ceilRatio (7*s.rank+2) s.b) (max 1 (ceilRatio (6*s.rank) (s.L-1)) + 1)

private theorem unit_le (s : Seed field p) :
    s.unitCost ≤ 7*s.rank+2 := by
  have big := s.large
  have growth := s.growth
  refine Nat.max_le.mpr ⟨(ceil_spec (by omega : 0 < s.b)).2 _
    (Nat.le_mul_of_pos_right _ (by omega)), Nat.succ_le_succ (Nat.max_le.mpr ⟨by omega,?_⟩)⟩
  exact (ceil_spec (by omega : 0 < s.L-1)).2 _
    (Nat.le_trans (by omega) (Nat.le_mul_of_pos_right _ (by omega)))

private theorem unitBudget (s : Seed field p) (d : Nat) :
    ProgramConstruction.powerCost s.b s.b s.b s.rank d + (s.b*s.b)^d ≤
      s.unitCost*(s.b*s.b*s.L)^d := by
  let u := max 1 (ceilRatio (6*s.rank) (s.L-1))
  have growth := s.growth
  have room : 6*s.rank ≤ u*(s.L-1) :=
    Nat.le_trans (ceil_spec (by omega : 0 < s.L-1)).1
      (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))
  have step : (6*s.rank+u)*(s.b*s.b) ≤ s.b*s.b*s.L*u := by
    rw [Nat.mul_comm _ (s.b*s.b), Nat.mul_assoc (s.b*s.b) s.L, Nat.mul_comm s.L u]
    apply Nat.mul_le_mul_left
    exact Nat.le_trans (Nat.add_le_add_right room _) (by
      rw [← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]; exact Nat.le_refl _)
  exact Nat.le_trans (Nat.add_le_add_left (Nat.le_mul_of_pos_left _ (Nat.le_max_left 1 _)) _)
    (Nat.le_trans (s.reserveBudget u step d) (Nat.mul_le_mul_right _ (Nat.le_max_right _ _)))

-- Keep the area alongside the operation count. This evaluates the
-- block recurrence in one pass, without expanding a coefficient.
private def powerBill (b r : Nat) : Nat → Nat × Nat
  | 0 => (1,1)
  | d+1 =>
    let v := powerBill b r d
    let area := v.2*(b*b)
    (r*v.1 + 6*r*area,area)

private theorem powerBill_eq (b r d : Nat) :
    powerBill b r d = (ProgramConstruction.powerCost b b b r d, (b*b)^d) := by
  induction d with
  | zero => rfl
  | succ d ih => rw [powerBill, ih, powerStep, Nat.pow_succ]

-- Evaluate an exact block bill by two powers and one division when
-- the rank exceeds the area. Clearing the denominator avoids any
-- choice of subtraction inside an arbitrary supplied field.
private theorem bill_identity (b r d : Nat) (strict : b*b < r) :
    (powerBill b r d).1 * (r-b*b) + 6*r*(b*b)*(b*b)^d =
      (r-b*b+6*r*(b*b))*r^d := by
  let a := b*b
  let u := r-a
  let v := 6*r*a
  induction d with
  | zero => simp only [powerBill,Nat.pow_zero,Nat.mul_one,Nat.one_mul]
  | succ d ih =>
    have area : (powerBill b r d).2 = a^d := by rw [powerBill_eq]
    change (powerBill b r d).1*u + v*a^d = (u+v)*r^d at ih
    have combine : 6*r*(a^d*a)*u + v*(a^d*a) = v*a^d*r := by
      have e : 6*r*(a^d*a)*u = v*a^d*u := by unfold v; ac_rfl
      rw [e,← Nat.mul_assoc v (a^d),← Nat.mul_add,show u+a = r by unfold u a; omega]
    change (r*(powerBill b r d).1 + 6*r*((powerBill b r d).2*a))*u +
      v*a^(d+1) = (u+v)*r^(d+1)
    rw [area,Nat.pow_succ a,Nat.pow_succ r,Nat.add_mul, Nat.add_assoc, combine,
      Nat.mul_comm r, Nat.mul_right_comm _ r u, ← Nat.add_mul, ih, Nat.mul_assoc]

private def fastPowerBill (b r d : Nat) :=
  let a := b*b
  if a < r then
    let v := 6*r*a
    let area := a^d
    (((r-a+v)*r^d - v*area)/(r-a),area)
  else powerBill b r d

@[local csimp] private theorem powerBill_fast : @powerBill = @fastPowerBill := by
  funext b r d
  dsimp only [fastPowerBill]
  split
  · rename_i h
    have area : (powerBill b r d).2 = (b*b)^d := by rw [powerBill_eq]
    apply Prod.ext
    · dsimp only
      rw [← bill_identity b r d h,Nat.add_sub_cancel,Nat.mul_div_cancel _ (by omega)]
    exact area
  rfl

-- One charge for every operation and one for every output, as in
-- Budget. The latter pays for merges between inner panels.
private def powerCharge (s : Seed field p) (d : Nat) :=
  let bill := powerBill s.b s.rank d
  bill.1 + bill.2

private theorem powerCharge_le (s : Seed field p) (d : Nat) :
    s.powerCharge d ≤ s.unitCost * (s.b^d*s.b^d) * s.L^d := by
  have bound := s.unitBudget d
  rw [Nat.mul_pow (s.b*s.b),Nat.mul_pow s.b, ← Nat.mul_assoc s.unitCost] at bound
  simpa only [powerCharge,powerBill_eq,Nat.mul_pow s.b] using bound

private def chargedPower (s : Seed field p) (d : Nat) :
    Budget field (s.b^d) (s.b^d) (s.b^d) (s.powerCharge d) := by
  let ring := (_root_.Application.toBookField field).1
  let t := FiniteData.pow s.b d
  let code : Atomic.UnrolledProgram field t t t :=
    ⟨@ProgramConstruction.blockPowerAlgorithm F ring s.b s.b s.b s.rank s.data d,
      @ProgramConstruction.blockPowerAlgorithm_correct F ring s.b s.b s.b s.rank s.data d⟩
  have size : t = s.b ^ d := bookPow_eq _ _
  have ok : charge (.leaf code) ≤ s.powerCharge d := by
    change (Atomic.programOperationCounts code).1 + (Atomic.programOperationCounts code).2 + t*t ≤ _
    rw [atomic_cost, show t*t = s.b^d*s.b^d by rw [size]]
    have price := NaturalOrder.fromBookLE _ _
      (@ProgramConstruction.blockPowerAlgorithm_cost F ring s.b s.b s.b s.rank s.data d)
    simp only [powerCharge,powerBill_eq,Nat.mul_pow s.b]
    exact Nat.add_le_add price (Nat.le_refl _)
  exact Budget.reindex ⟨.leaf code, ok⟩ size size size

private def gridPower (s : Seed field p) (d : Nat) :
    Budget field (s.b^d) (s.b^d) (s.b^d)
      (s.unitCost * (s.b^d*s.b^d) * s.L^d) := by
  exact (s.chargedPower d).relax (s.powerCharge_le d)

def power (s : Seed field p) (d : Nat) :
    Budget field (s.b^d) (s.b^d) (s.b^d)
      ((7*s.rank+2) * (s.b^d*s.b^d) * s.L^d) := by
  exact (s.gridPower d).relax (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ s.unit_le))

def basis (s : Seed field p) : Basis field s.b s.L (7*s.rank+2) :=
  ⟨by have := s.large; omega, s.growth, by omega, s.crop, s.power⟩

end Seed

-- Choose only powers that fit. No (d+1)-st power is allocated in order
-- to discover that the d-th power was sufficient.
private def depth (b : Nat) (hb : 2 ≤ b) (s : Nat) : Nat :=
  if h : s < b then 0 else depth b hb (s/b) + 1
termination_by s
decreasing_by exact Nat.div_lt_self (by omega) hb

private theorem window (b : Nat) (hb : 2 ≤ b) (s : Nat) (hs : 0 < s) :
    b ^ depth b hb s ≤ s ∧ s < b ^ depth b hb s * b := by
  rw [depth]
  split
  · rw [Nat.pow_zero, Nat.one_mul]; exact ⟨hs, ‹s < b›⟩
  · have pos : 0 < b := by omega
    obtain ⟨lo, hi⟩ := window b hb (s/b) ((Nat.one_le_div_iff pos).2 (by omega))
    rw [Nat.pow_succ]
    exact ⟨(Nat.le_div_iff_mul_le pos).1 lo, (Nat.div_lt_iff_lt_mul pos).1 hi⟩
termination_by s
decreasing_by exact Nat.div_lt_self hs hb

namespace Seed
variable {p : Nat}

def factor (s : Seed field p) := 4 * s.b * (7*s.rank+2)

-- The uniform constant is 4 b (7 r + 2). Preserve the
-- published multiplier by proving its dominance before quantifying sizes.
private theorem dominated (s : Seed field p) (hp : 1 ≤ p) :
    s.factor ≤ (s.overhead+1)^(4*p) * s.b^(9*p+1) + 1 := by
  have h' : 7*s.rank+1 ≤ s.overhead+2 := by
    rw [overhead_eq]
    have hb := s.large
    have bb := Nat.mul_le_mul hb hb
    have a := Nat.mul_le_mul_left (2*s.rank) (show 4 ≤ s.b*s.b+s.b*s.b+s.b*s.b by omega)
    omega
  have h : 8 ≤ s.b := Nat.le_trans (by decide) s.large
  have hl : s.overhead+1 ≤ (s.overhead+1)^(4*p) := by
    exact Nat.le_trans (Nat.le_of_eq (Nat.pow_one _).symm)
      (Nat.pow_le_pow_right (by omega) (by omega))
  have hr : 8*s.b ≤ s.b^(9*p+1) := by
    exact Nat.le_trans (Nat.mul_le_mul_right s.b h) (by
      rw [← Nat.pow_two]; exact Nat.pow_le_pow_right (by omega) (by omega))
  apply Nat.le_trans _ (Nat.le_succ _)
  apply Nat.le_trans _ (Nat.mul_le_mul hl hr)
  calc
    _ ≤ 4*s.b*(2*(s.overhead+1)) := Nat.mul_le_mul_left _ (by omega)
    _ = _ := by rw [show 8 = 4*2 from rfl]; ac_rfl

private theorem rankLower (s : Seed field p) : s.b ≤ s.rank := by
  have pos : 1 ≤ s.b := Nat.le_trans (by decide) s.large
  exact Nat.le_trans (Nat.le_mul_of_pos_right _ pos) (areaLower field s.b s.rank s.data pos)


-- The first cyclic convolution covers every short face at a price
-- below the area of the selected seed. Its power also covers the
-- precision floor. This is the same first cycle used by geometryFrame.
private def shortBits (b : Nat) := 2*b.log2/5

private def shortCycle (s : Seed field p) (bound : p ≤ s.b) :
    {f : Frame field // 2^shortBits s.b ≤ f.b ∧ p ≤ f.rank ∧ f.rank ≤ s.b*s.b} := by
  let k := shortBits s.b
  have big := s.large
  have log : 8 ≤ s.b.log2 := (Nat.le_log2 (by omega : s.b ≠ 0)).2 big
  have len : k-1+1 = k := by unfold k shortBits; omega
  let f := CyclePower.binaryFrame field (k-1)
  have price : f.val.rank = 27^k := by
    change 27^(k-1+1)*(1*1) = _
    rw [len,Nat.mul_one]
  refine ⟨f.val,?_,?_,?_⟩
  · rw [f.property, len]; exact Nat.le_refl _
  · rw [price]
    refine Nat.le_trans bound (Nat.le_trans (fitsBits _) ?_)
    have enough : bits s.b ≤ 4*k := by unfold bits k shortBits; omega
    apply Nat.le_trans (Nat.pow_le_pow_right (by decide) enough)
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  rw [price]
  have two := Nat.log2_self_le (by omega : s.b ≠ 0)
  apply Nat.le_trans (Nat.pow_le_pow_left (by decide : 27 ≤ 2^5) k)
  apply Nat.le_trans _ (Nat.mul_le_mul two two)
  rw [← Nat.pow_mul, ← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) (by unfold k shortBits; omega)

-- Keep the rank of the fitted prefix visible until after charging
-- the three rectangular faces. This equality also covers every strip.
private def clipped (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (x : Nat) (h : x ≤ (selected field p hp).b) :
    {f : Frame field // x ≤ f.b ∧ p ≤ f.rank ∧ f.rank ≤ (selected field p hp).rank ∧
      (x ≤ 2^shortBits (selected field p hp).b →
        f.rank ≤ (selected field p hp).b * (selected field p hp).b)} := by
  let full : Unit → {f : Frame field // x ≤ f.b ∧ p ≤ f.rank ∧
      f.rank ≤ (selected field p hp).rank ∧
      (x ≤ 2^shortBits (selected field p hp).b →
        f.rank ≤ (selected field p hp).b * (selected field p hp).b)} := fun _ => by
    let f := fit (layer field p hp) (max p x)
      (Nat.max_le.mpr ⟨selectedPrecisionFits field p hp,h⟩)
    obtain ⟨enough,cover⟩ := Nat.max_le.mp f.property.1
    have pos := Nat.le_trans hp enough
    have area := areaLower field f.val.b f.val.rank f.val.descend pos
    let s := selected field p hp
    by_cases take : x ≤ 2^shortBits s.b ∧ s.b*s.b < f.val.rank
    · let cheaper := s.shortCycle (selectedPrecisionFits field p hp)
      have area := cheaper.property.2.2
      exact ⟨cheaper.val,Nat.le_trans take.1 cheaper.property.1,cheaper.property.2.1,
        Nat.le_trans area (Nat.le_trans (Nat.le_of_lt take.2) f.property.2),fun _ => area⟩
    exact ⟨f.val,cover,Nat.le_trans enough
      (Nat.le_trans (Nat.le_mul_of_pos_right _ pos) area),f.property.2,
      fun short => Nat.le_of_not_gt (fun high => take ⟨short,high⟩)⟩
  -- The measured rank can pay for the precision without enlarging the face.
  match geometryFrame field x p with
  | none => exact full ()
  | some ⟨f,cover⟩ =>
    let r := bits f.rank
    let o := available field p hp ((r+1)/2)
    by_cases ok : r ≤ o.val+o.val ∧ p ≤ f.rank
    · have bound : 2^o.val ≤ (selected field p hp).b := o.property
      have area := areaLower field _ _ (selected field p hp).data (Nat.le_trans hp
        (selectedPrecisionFits field p hp))
      have pay : f.rank ≤ (selected field p hp).b * (selected field p hp).b := by
        refine Nat.le_trans (fitsBits _) (Nat.le_trans (Nat.pow_le_pow_right (by decide) ok.1) ?_)
        rw [Nat.pow_add]
        exact Nat.mul_le_mul bound bound
      exact ⟨f,cover,ok.2,Nat.le_trans pay area,fun _ => pay⟩
    · exact full ()

private def fitted (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (x : Nat) (h : x ≤ (selected field p hp).b) :
    {f : Frame field // x ≤ f.b ∧ p ≤ f.rank ∧ f.rank ≤ (selected field p hp).rank} := by
  let q := clipped field p hp x h
  exact ⟨q.val,q.property.1,q.property.2.1,q.property.2.2.1⟩

private def faceCost (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (h : max m (max k n) ≤ (selected field p hp).b) :=
  let r := (fitted field p hp (max m (max k n)) h).val.rank
  r + 2*r*(m*n+m*k+n*k)

-- Every face cut uses its own measured prefix, including remainders
-- inside a recursive multiplication. The precision lower bound is the
-- same one used to prove existence of a minimum across all precisions.
private def pricedFrame (field : _root_.Application.Field F) (p : Nat)
    (m k n : Nat) {R : Nat}
    (budget : R + 2*R*(m*n+m*k+n*k) + m*n ≤ (7*R+2)*(m*k*n))
    (f : {l : Frame field // max m (max k n) ≤ l.b ∧ p ≤ l.rank ∧ l.rank ≤ R}) :
    {q : Budget field m k n ((7*R+2) * (m*k*n)) //
      p ≤ (price q.plan).1 + (price q.plan).2 ∧
      (price q.plan).1 + (price q.plan).2 = f.val.rank + 2*f.val.rank*(m*n+m*k+n*k)} := by
  have sides := Nat.max_le.mp f.property.1
  let r := f.val.rank
  let data := f.val.rectangle m k n sides.1 (Nat.max_le.mp sides.2).1 (Nat.max_le.mp sides.2).2
  let result := @ProgramConstruction.compileRankRectangle F (_root_.Application.toBookField field).1
    m n k m n k (FiniteData.natLE_refl _) (FiniteData.natLE_refl _) (FiniteData.natLE_refl _)
    r data
  let code : Atomic.UnrolledProgram field m k n := ⟨result.1, result.2.1⟩
  have exactCost : (price (.leaf code)).1 + (price (.leaf code)).2 =
      r + 2*r*(m*n+m*k+n*k) := by
    dsimp only [price]
    rw [atomic_cost]
    exact Eq.trans result.2.2 (oneLayer _ _ _ _)
  refine ⟨⟨.leaf code, ?_⟩, ?_, exactCost⟩
  · unfold charge
    rw [exactCost]
    have hr : r ≤ R := f.property.2.2
    exact Nat.le_trans (Nat.add_le_add (Nat.add_le_add hr
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 2 hr))) (Nat.le_refl _)) budget
  · dsimp only
    rw [exactCost]
    exact Nat.le_trans f.property.2.1 (Nat.le_add_right _ _)

private def exactTerminal (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n)
    (a : m ≤ (selected field p hp).b) (e : k ≤ (selected field p hp).b)
    (c : n ≤ (selected field p hp).b) :
    {q : Budget field m k n ((7*(selected field p hp).rank+2) * (m*k*n)) //
      p ≤ (price q.plan).1 + (price q.plan).2 ∧
      (price q.plan).1 + (price q.plan).2 =
        faceCost field p hp m k n (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩)} :=
  pricedFrame field p m k n ((selected field p hp).layerBound hm hk hn)
    (fitted field p hp (max m (max k n)) (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩))

private def terminal (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n)
    (a : m ≤ (selected field p hp).b) (e : k ≤ (selected field p hp).b)
    (c : n ≤ (selected field p hp).b) :
    {q : Budget field m k n ((7*(selected field p hp).rank+2) * (m*k*n)) //
      p ≤ (price q.plan).1 + (price q.plan).2} :=
  let q := exactTerminal field p hp m k n hm hk hn a e c
  ⟨q.val, q.property.1⟩

private theorem facePrice (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 0 < m) (hk : 0 < k) (hn : 0 < n)
    (a : m ≤ (selected field p hp).b) (e : k ≤ (selected field p hp).b)
    (c : n ≤ (selected field p hp).b) :
    let q := (terminal field p hp m k n hm hk hn a e c).val
    (price q.plan).1 + (price q.plan).2 =
      faceCost field p hp m k n (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) :=
  (exactTerminal field p hp m k n hm hk hn a e c).property.2

private theorem faceBoundAt (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (x : Nat) (hx : x ≤ (selected field p hp).b)
    (m k n : Nat) (hm : 0 < m)
    (a : m ≤ x) (e : k ≤ x) (c : n ≤ x) {R : Nat}
    (hr : (fitted field p hp (max m (max k n))
      (Nat.le_trans (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) hx)).val.rank ≤ R) :
    faceCost field p hp m k n (Nat.le_trans (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) hx)
      + m*n ≤ (7*R+2)*(x*x) := by
  let f := fitted field p hp (max m (max k n)) (Nat.le_trans
    (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) hx)
  let r := f.val.rank
  change r + 2*r*(m*n+m*k+n*k) + m*n ≤ _
  have pos := Nat.lt_of_lt_of_le hm a
  have mn := Nat.mul_le_mul a c
  have sum := Nat.add_le_add (Nat.add_le_add mn (Nat.mul_le_mul a e)) (Nat.mul_le_mul c e)
  calc
    _ ≤ R*(x*x) + 2*R*(x*x+x*x+x*x) + x*x :=
      Nat.add_le_add (Nat.add_le_add (Nat.le_trans hr (Nat.le_mul_of_pos_right _ (Nat.mul_pos pos pos)))
        (Nat.mul_le_mul (Nat.mul_le_mul_left 2 hr) sum)) mn
    _ ≤ (7*R+2)*(x*x) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_assoc 2, Nat.mul_assoc 7]
      omega

private theorem faceBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (x : Nat) (hx : x ≤ (selected field p hp).b)
    (m k n : Nat) (hm : 0 < m)
    (a : m ≤ x) (e : k ≤ x) (c : n ≤ x) :
    faceCost field p hp m k n (Nat.le_trans (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) hx)
      + m*n ≤ (7*(selected field p hp).rank+2)*(x*x) := by
  exact faceBoundAt field p hp x hx m k n hm a e c
    (fitted field p hp (max m (max k n)) (Nat.le_trans
      (Nat.max_le.mpr ⟨a,Nat.max_le.mpr ⟨e,c⟩⟩) hx)).property.2.2

private theorem faces_le (s : Seed field p) (_hp : 1 ≤ p) :
    7*s.rank+2 ≤ s.b*s.unitCost := by
  have big := s.large
  rw [Nat.mul_comm s.b]
  exact Nat.le_trans (ceil_spec (by omega : 0 < s.b)).1
    (Nat.mul_le_mul_right _ (Nat.le_max_left _ _))

-- One axis of a bottom strip is strictly shorter than b. Each other
-- axis has at most a/b complete panels and one actual remainder.
private def measuredBottom (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a : Nat) (ha : (selected field p hp).b ≤ a) :
    let s := selected field p hp
    ∀ m k n, 0 < m → 0 < k → 0 < n → m ≤ a → k ≤ a → n ≤ a →
      (m < s.b ∨ k < s.b ∨ n < s.b) → Budget field m k n (4 * ((7*s.rank+2)*(a*a))) := by
  let s := selected field p hp
  have hb := s.basis.two
  have bp : 0 < s.b := by omega
  dsimp only
  intro m k n hm hk hn am ak an small
  let w : Basis.Measure s.b :=
    ⟨fun _ => 1, fun i => i/s.b+1, fun _ _ _ => Nat.succ_pos _, fun i => by
      rw [Nat.mul_one]; split <;> omega⟩
  let H := 7*s.rank+2
  let q := Basis.fringeWith hb w (H*(s.b*s.b))
    (fun i j l hi hj hl u v z => by
      simp only [w, Nat.mul_one]
      refine ⟨(terminal field p hp i j l hi hj hl u v z).val.plan, ?_⟩
      unfold charge
      rw [facePrice field p hp i j l hi hj hl u v z]
      exact faceBound field p hp s.b (Nat.le_refl _) i j l hi u v z) m k n hm hk hn
  refine q.relax ?_
  have few : ∀ i, i < s.b → w.total i ≤ 1 := by
    intro i h
    simp only [w, Nat.div_eq_of_lt h, Nat.zero_add, Nat.le_refl]
  have span : ∀ i, i ≤ a → s.b*w.total i ≤ 2*a := by
    intro i h
    dsimp only [w]
    rw [Nat.mul_add, Nat.mul_one]
    have := Nat.mul_div_le i s.b
    change s.b ≤ a at ha
    omega
  have g := Basis.grid_le (H := H) (L := s.L)
    (small.imp (few _) (Or.imp (few _) (few _))) (span m am) (span k ak) (span n an) 0
  simp only [Basis.allowance, Nat.pow_zero, Nat.mul_one, Nat.one_mul] at g
  calc
    _ = w.total m * (w.total n * (w.total k * (H * (s.b*s.b)))) := by ac_rfl
    _ ≤ H * (2*a * (2*a)) := g
    _ = 4 * (H * (a*a)) := by rw [show 4 = 2*2 from rfl]; ac_rfl

private def measuredGrid (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a : Nat) (ha : (selected field p hp).b ≤ a) :
    let s := selected field p hp
    Basis.Grid field s.b s.L s.unitCost a := by
  let s := selected field p hp
  have hb := s.basis.two
  have bp : 0 < s.b := by omega
  refine ⟨hb, s.growth, by unfold unitCost; omega, s.gridPower, ?_⟩
  intro m k n hm hk hn am ak an small
  refine (measuredBottom field p hp a ha m k n hm hk hn am ak an small).relax ?_
  simp only [Basis.allowance, Nat.pow_zero, Nat.mul_one]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (s.faces_le hp))

-- Four copies of the previous allowance cover the three recursive
-- strips and the current grid. The outer grid only pays for blocks
-- that fit, subject to this minimum reserve for its strips.
private def reserve (s : Seed field p) := ceilRatio (4*s.b) s.L

private theorem reserve_spec (s : Seed field p) :
    4*s.b ≤ s.reserve*s.L ∧ s.reserve ≤ s.b := by
  have h := ceil_spec (v := 4*s.b) (Nat.lt_of_lt_of_le (by decide) s.growth)
  exact ⟨h.1, h.2 _ (by rw [Nat.mul_comm 4]; exact Nat.mul_le_mul_left _ s.growth)⟩

private def cap (s : Seed field p) (a d : Nat) := max s.reserve (a/s.b^d)

private def gridFactor (s : Seed field p) := 4 * s.reserve * s.unitCost

-- Pay the three remainder strips at their actual depth. If the full
-- inner grid uses b units, e = ceil(3b/(L-3)) is the least surcharge
-- with 3(b+e) ≤ eL. The leading grid needs only x+e units for x blocks.
private def strips (s : Seed field p) := ceilRatio (3*s.b) (s.L-3)

private theorem coverStrips (s : Seed field p) :
    3*(s.b+s.strips) ≤ s.strips*s.L := by
  have h := s.growth
  have hb := s.large
  have paid : 3*s.b ≤ s.strips*(s.L-3) := (ceil_spec (by omega : 0 < s.L-3)).1
  rw [Nat.mul_sub,Nat.mul_comm s.strips 3] at paid
  omega

-- Leave enough room for the first sixteen complete blocks. Above
-- that threshold the exponent itself absorbs a factor of two.
private def panelReserve (s : Seed field p) := ceilRatio (25*s.b) (8*s.L)

private theorem assembledGrowth (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    1024 ≤ (assemble field p hp (layer field p hp) (Nat.le_max_left _ _)).L := by
  let s := assemble field p hp (layer field p hp) (Nat.le_max_left _ _)
  have hb : 2^128 ≤ s.b := (available field p hp 16).property
  have big := s.large
  have log : 128 ≤ s.b.log2 := (Nat.le_log2 (by omega : s.b ≠ 0)).2 hb
  refine Nat.le_trans (m := 2^((s.b.log2*(p+1))/(4*p))) ?_ (Nat.le_max_right _ _)
  change 2^10 ≤ _
  exact Nat.pow_le_pow_right (by decide) ((Nat.le_div_iff_mul_le (by omega)).2
    (Nat.le_trans (by omega : 10*(4*p) ≤ 128*(p+1)) (Nat.mul_le_mul_right _ log)))

private theorem selectedGrowth (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    1024 ≤ (selected field p hp).L := by
  exact Nat.le_trans (assembledGrowth field p hp) (Nat.le_max_left _ _)

private theorem squareScale (s : Seed field p) (hp : 1 ≤ p) : s.L*s.L ≤ s.b := by
  have hb := s.large
  apply (Nat.pow_le_pow_iff_left (by omega : 2*p ≠ 0)).mp
  rw [← Nat.pow_two, ← Nat.pow_mul, show 2*(2*p) = 4*p by omega]
  exact Nat.le_trans s.rate (Nat.pow_le_pow_right (by omega) (by omega))

private theorem panelBounds (s : Seed field p) (hp : 1 ≤ p) (hl : 1024 ≤ s.L) :
    2*s.b ≤ s.panelReserve*s.L ∧ s.strips + 16 ≤ s.panelReserve ∧
      5*s.panelReserve ≤ 4*s.reserve := by
  let R := s.panelReserve
  have large := Nat.le_trans (Nat.mul_le_mul_right _ hl) (s.squareScale hp)
  have pay : 25*s.b ≤ R*(8*s.L) := (ceil_spec (by omega : 0 < 8*s.L)).1
  have upper : R*(8*s.L) ≤ 25*s.b+8*s.L-1 := Nat.div_mul_le_self _ _
  rw [Nat.mul_left_comm R 8] at pay upper
  have small := Nat.mul_le_mul_left R hl
  rw [Nat.mul_comm R 1024] at small
  have enough := s.reserve_spec.1
  have big := s.large
  change 2*s.b ≤ R*s.L ∧ s.strips + 16 ≤ R ∧ 5*R ≤ 4*s.reserve
  have long : 16 ≤ R := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < s.L)
    omega
  have extra : s.strips ≤ R-16 := by
    apply (ceil_spec (by omega : 0 < s.L-3)).2
    rw [Nat.mul_sub,Nat.sub_mul,Nat.mul_comm (R-16) 3]
    omega
  refine ⟨by omega, by omega, ?_⟩
  apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < s.L)
  rw [Nat.mul_assoc,Nat.mul_assoc 4]
  omega

-- The per-level reserve already pays for the entire measured bottom,
-- including both incomplete panels on its two long axes.
private theorem panelFaces (s : Seed field p) (hp : 1 ≤ p) (hl : 1024 ≤ s.L)
    (area : s.b*s.b ≤ s.rank) :
    4*(7*s.rank+2) ≤ s.b*s.unitCost ∧ 5*(7*s.rank+2) ≤ s.gridFactor := by
  have large := Nat.le_trans (Nat.mul_le_mul_right _ hl) (s.squareScale hp)
  have big := s.large
  have rank := Nat.le_trans (Nat.le_mul_of_pos_right _ (by omega : 0 < s.b)) area
  have unit : 6*s.rank ≤ s.unitCost*s.L := by
    refine Nat.le_trans (ceil_spec (by omega : 0 < s.L-1)).1 (Nat.mul_le_mul ?_ (Nat.sub_le _ _))
    unfold unitCost
    omega
  rw [Nat.mul_comm s.unitCost] at unit
  have first := Nat.mul_le_mul_right s.unitCost large
  rw [Nat.mul_assoc] at first
  have full : 4*s.L ≤ s.reserve := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < s.L)
    rw [Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left 4 (s.squareScale hp)) s.reserve_spec.1
  have last := Nat.mul_le_mul_right s.unitCost full
  rw [Nat.mul_assoc] at last
  refine ⟨Nat.le_trans ?_ first, ?_⟩
  · omega
  unfold gridFactor
  rw [Nat.mul_assoc]
  exact Nat.le_trans (by omega) (Nat.mul_le_mul_left 4 last)

private def panelPlan (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a m k n : Nat) (ha : (selected field p hp).b < a)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    let s := selected field p hp
    let d := depth s.b s.basis.two a
    Budget field m k n (Basis.allowance (a/s.b^d+s.strips) s.L s.unitCost a d) := by
  let s := selected field p hp
  let d := depth s.b s.basis.two a
  have hb := s.large
  change s.b < a at ha
  have bounds := window s.b s.basis.two a (by omega)
  have hi : a < s.b^d*s.b := bounds.2
  have hd : 0 < d := by
    by_cases h : d = 0
    · rw [h, Nat.pow_zero, Nat.one_mul] at hi; omega
    omega
  have pos : 1 ≤ a/s.b^d := (Nat.one_le_div_iff (Nat.pow_pos (by omega))).2 bounds.1
  have paid (x : Nat) : x*s.L + 3*(s.b+s.strips) ≤ (x+s.strips)*s.L := by
    rw [Nat.add_mul]
    exact Nat.add_le_add_left s.coverStrips _
  refine (measuredGrid field p hp a (Nat.le_of_lt ha)).assemblePaid (s.b+s.strips)
    ?_ (paid _) (by omega) d (a/s.b^d) _ (by omega) (paid _) (.inl hd)
    m k n hm hk hn (.inl (Nat.lt_of_le_of_lt hm hi)) (.inl (Nat.div_le_div_right hm))
  intro i j l hi hj hl ai aj al small
  refine (measuredBottom field p hp a (Nat.le_of_lt ha) i j l hi hj hl ai aj al small).relax ?_
  have area := areaLower field s.b s.rank s.data (by omega)
  have face := (s.panelFaces hp (selectedGrowth field p hp) area).1
  rw [Basis.allowance, Nat.pow_zero, Nat.mul_one, ← Nat.mul_assoc 4]
  exact Nat.mul_le_mul_right _ (Nat.le_trans face (Nat.mul_le_mul_right _ (Nat.le_add_right _ _)))

-- With exact panels the three fringe calls have no entries to
-- multiply. Omit them, including the addition along the inner axis.
-- Charge the exact number of whole cubes along all three axes.
private abbrev tiled (t m k n : Nat) :=
  t ≤ m ∧ t ≤ k ∧ t ≤ n ∧ t*(m/t) = m ∧ t*(k/t) = k ∧ t*(n/t) = n

private def activeCharge (s : Seed field p) (a m k n d : Nat) :=
  let t := s.b^d
  if tiled t m k n then (m/t)*((n/t)*((k/t)*s.powerCharge d))
  else Basis.allowance (a/t+s.strips) s.L s.unitCost a d

private theorem activeCharge_le (s : Seed field p) (a m k n d : Nat)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    s.activeCharge a m k n d ≤ Basis.allowance (a/s.b^d+s.strips) s.L s.unitCost a d := by
  let t := s.b^d
  dsimp only [activeCharge]
  split
  · have few : m/t ≤ a/t+s.strips ∨ k/t ≤ a/t+s.strips ∨ n/t ≤ a/t+s.strips :=
      .inl (Nat.le_trans (Nat.div_le_div_right hm) (Nat.le_add_right _ _))
    exact Nat.le_trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _
      (Nat.mul_le_mul_left _ (s.powerCharge_le d)))) (Basis.grid_le few
        (Nat.le_trans (Nat.mul_div_le _ _) hm) (Nat.le_trans (Nat.mul_div_le _ _) hk)
        (Nat.le_trans (Nat.mul_div_le _ _) hn) d)
  exact Nat.le_refl _

private def activePlan (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a m k n : Nat) (ha : (selected field p hp).b < a)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    let s := selected field p hp
    let d := depth s.b s.basis.two a
    Budget field m k n (s.activeCharge a m k n d) := by
  let s := selected field p hp
  let d := depth s.b s.basis.two a
  let t := s.b^d
  by_cases h : tiled t m k n
  · have ht : 0 < t := Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.large)
    dsimp only [activeCharge]
    rw [ite_eq_left h]
    obtain ⟨i,j,l,rows,mid,cols⟩ := h
    let q := (s.chargedPower d).repeatInner (k/t) ((Nat.one_le_div_iff ht).2 j)
    let z := (q.repeatColumns (n/t) ((Nat.one_le_div_iff ht).2 l)).repeatRows (m/t)
      ((Nat.one_le_div_iff ht).2 i)
    exact z.reindex rows mid cols
  dsimp only [activeCharge]
  rw [ite_eq_right h]
  exact panelPlan field p hp a m k n ha hm hk hn

private def gridPlan (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a m k n : Nat) (ha : (selected field p hp).b < a)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    let s := selected field p hp
    let d := depth s.b s.basis.two a
    Budget field m k n (4 * Basis.allowance (s.cap a d) s.L s.unitCost a d) := by
  let s := selected field p hp
  let d := depth s.b s.basis.two a
  have h := s.panelBounds hp (selectedGrowth field p hp)
  have cost : a/s.b^d + s.strips ≤ 4 * s.cap a d := by
    unfold cap; omega
  refine (activePlan field p hp a m k n ha hm hk hn).relax
    (Nat.le_trans (s.activeCharge_le a m k n d hm hk hn) ?_)
  unfold Basis.allowance
  rw [← Nat.mul_assoc 4, ← Nat.mul_assoc 4, ← Nat.mul_assoc 4]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ cost))

-- Project a full power onto one rectangle. Padding preserves the
-- formal polynomial witness and every gate's operation count.
private def powerTile (s : Seed field p) (d i j l : Nat)
    (x : i ≤ s.b^d) (y : j ≤ s.b^d) (z : l ≤ s.b^d) :
    Budget field i j l (s.powerCharge d) := by
  let ring := (_root_.Application.toBookField field).1
  let t := FiniteData.pow s.b d
  have eq : t = s.b^d := bookPow_eq _ _
  have xx := NaturalOrder.toBookLE i t (by rw [eq]; exact x)
  have yy := NaturalOrder.toBookLE j t (by rw [eq]; exact y)
  have zz := NaturalOrder.toBookLE l t (by rw [eq]; exact z)
  let data := @ProgramConstruction.blockPowerAlgorithm F ring s.b s.b s.b s.rank s.data d
  let code : Atomic.UnrolledProgram field i j l :=
    ⟨@ProgramConstruction.padAlgorithm F ring i j l t t t xx yy zz data,
      @ProgramConstruction.padAlgorithm_correct F ring i j l t t t xx yy zz data
        (@ProgramConstruction.blockPowerAlgorithm_correct F ring s.b s.b s.b s.rank s.data d)⟩
  refine ⟨.leaf code, ?_⟩
  change (Atomic.programOperationCounts code).1 + (Atomic.programOperationCounts code).2 + i*l ≤ _
  rw [atomic_cost, show code.algorithm = _ from
    (rfl : code.algorithm = @ProgramConstruction.padAlgorithm F ring i j l t t t xx yy zz data),
    ProgramConstruction.padAlgorithm_cost]
  simp only [powerCharge,powerBill_eq,Nat.mul_pow s.b]
  exact Nat.add_le_add (NaturalOrder.fromBookLE _ _
    (@ProgramConstruction.blockPowerAlgorithm_cost F ring s.b s.b s.b s.rank s.data d))
    (Nat.mul_le_mul x z)

private def tileCount (t x : Nat) := x/t + if x%t = 0 then 0 else 1

private def tileVolume (t m k n : Nat) :=
  tileCount t m * tileCount t k * tileCount t n

private theorem volume_le {t a : Nat} (ht : t ≤ a)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    tileVolume t m k n * t^3 ≤ 8*a^3 := by
  have axis {x : Nat} (small : x ≤ a) : tileCount t x * t ≤ 2*a := by
    have h := Nat.div_mul_le_self x t
    unfold tileCount
    rw [Nat.add_mul]
    split <;> simp only [Nat.zero_mul,Nat.one_mul] <;> omega
  calc
    _ = (tileCount t m*t)*(tileCount t k*t)*(tileCount t n*t) := by
      unfold tileVolume
      rw [show t^3 = t*t*t by rw [Nat.pow_succ,Nat.pow_two]]
      ac_rfl
    _ ≤ (2*a)*(2*a)*(2*a) := Nat.mul_le_mul (Nat.mul_le_mul (axis hm) (axis hk)) (axis hn)
    _ = _ := by rw [show 8 = 2*2*2 from rfl,Nat.pow_succ,Nat.pow_two]; ac_rfl

private def tiles (s : Seed field p) (d : Nat) (ht : 2 ≤ s.b^d)
    (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) :
    Budget field m k n (s.powerCharge d * tileVolume (s.b^d) m k n) := by
  let t := s.b^d
  let w : Basis.Measure t := ⟨fun _ => 1,tileCount t,by
    intro i ip _
    have h := Nat.div_add_mod i t
    unfold tileCount
    split
    · by_cases zero : i/t = 0
      · rw [zero,Nat.mul_zero] at h; omega
      exact Nat.pos_of_ne_zero zero
    exact Nat.succ_pos _,fun _ => by rw [Nat.mul_one]; exact Nat.le_refl _⟩
  refine Basis.fringeWith ht w (s.powerCharge d) ?_ m k n hm hk hn
  intro i j l _ _ _ x y z
  simpa only [w,Nat.mul_one] using s.powerTile d i j l x y z

-- Compare numerical budgets before instantiating either program.
private def cheaper {u v : Nat} (left : Unit → Budget field m k n u)
    (right : Unit → Budget field m k n v) : Budget field m k n (min u v) :=
  if h : u ≤ v then (left ()).relax (Nat.le_min.mpr ⟨Nat.le_refl _,h⟩)
  else (right ()).relax (Nat.le_min.mpr ⟨Nat.le_of_not_ge h,Nat.le_refl _⟩)

private def adjacent (s : Seed field p) (m k n d : Nat) :=
  min (s.powerCharge d * tileVolume (s.b^d) m k n) (s.powerCharge (d+1))

private def bestPlan (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (a m k n : Nat) (ha : (selected field p hp).b < a)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) (mi : 0 < m) (ki : 0 < k) (ni : 0 < n) :
    let s := selected field p hp
    let d := depth s.b s.basis.two a
    Budget field m k n (min (min (4 * Basis.allowance (s.cap a d) s.L s.unitCost a d)
      (s.activeCharge a m k n d)) (s.adjacent m k n d)) := by
  let s := selected field p hp
  let d := depth s.b s.basis.two a
  have w := window s.b s.basis.two a (Nat.lt_of_lt_of_le mi hm)
  have hi : a < s.b^(d+1) := by rw [Nat.pow_succ]; exact w.2
  have ht : 2 ≤ s.b^d := by
    have hb := s.basis.two
    change s.b < a at ha
    by_cases e : d = 0
    · rw [e, Nat.pow_one] at hi; omega
    exact Nat.le_trans hb (Nat.le_pow (by omega))
  refine cheaper (fun _ => ?_) (fun _ => ?_)
  · let q := gridPlan field p hp a m k n ha hm hk hn
    let r := activePlan field p hp a m k n ha hm hk hn
    exact ⟨q.plan,Nat.le_min.mpr ⟨q.bound,r.bound⟩⟩
  exact cheaper (fun _ => s.tiles d ht mi ki ni) (fun _ => s.powerTile (d+1) m k n
    (Nat.le_trans hm (Nat.le_of_lt hi)) (Nat.le_trans hk (Nat.le_of_lt hi))
    (Nat.le_trans hn (Nat.le_of_lt hi)))

-- The smaller grid uses Y copies of a depth-d cube. The larger
-- power caps that count by b²L. Split the third power of the rate
-- test between the volume bound and the cap, entirely in Nat.
private theorem mixWith {D U t a Y Q q w h : Nat}
    {K : Nat} (positive : 0 < K) (total : w+h = q*3) (cube : D^q ≤ U^q*t^w)
    (volume : Y*t^3 ≤ K*a^3) (cap : Y^h ≤ Q^(q*3)) :
    (D*Y)^q ≤ (K*U*Q)^q * a^w := by
  apply (Nat.pow_le_pow_iff_left (by decide : 3 ≠ 0)).mp
  calc
    _ = (D^q)^3 * Y^(w+h) := by rw [Nat.mul_pow, Nat.mul_pow, total, Nat.pow_mul Y]
    _ ≤ (U^q*t^w)^3 * (Y^w * Q^(q*3)) := by
      rw [Nat.pow_add]
      exact Nat.mul_le_mul (Nat.pow_le_pow_left cube _) (Nat.mul_le_mul_left _ cap)
    _ = (U^q)^3 * (Y*t^3)^w * Q^(q*3) := by
      rw [Nat.mul_pow, Nat.mul_pow, ← Nat.pow_mul t, Nat.mul_comm w, Nat.pow_mul t]
      ac_rfl
    _ ≤ (U^q)^3 * (K*a^3)^w * Q^(q*3) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left volume _))
    _ ≤ (U^q)^3 * (K^(q*3)*(a^3)^w) * Q^(q*3) := by
      rw [Nat.mul_pow K]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _
        (Nat.pow_le_pow_right positive (by omega))))
    _ = _ := by
      rw [← Nat.pow_mul a, Nat.mul_comm 3, Nat.pow_mul a, Nat.mul_pow _ (a^w),
        ← Nat.pow_mul (K*U*Q), Nat.mul_pow, Nat.mul_pow K U, ← Nat.pow_mul U]
      ac_rfl

private theorem mixPowers {D U t a Y Q q w h : Nat}
    (total : w+h = q*3) (cube : D^q ≤ U^q*t^w)
    (volume : Y*t^3 ≤ 8*a^3) (cap : Y^h ≤ Q^(q*3)) :
    (D*Y)^q ≤ (8*U*Q)^q * a^w := by
  exact mixWith (by decide) total cube volume cap

-- At most four panels on each axis cost at most 64 cubes. Above
-- that range padding each axis costs at most a quarter of its length
-- measured against the largest dimension, and (5/4)³ < 2.
private theorem volume_split {t a : Nat} (pos : 0 < t)
    (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    tileVolume t m k n ≤ 64 ∨ tileVolume t m k n * t^3 ≤ 2*a^3 := by
  by_cases few : a < 4*t
  · have axis {x : Nat} (h : x ≤ a) : tileCount t x ≤ 4 := by
      have block := (Nat.div_lt_iff_lt_mul pos).mpr (Nat.lt_of_le_of_lt h few)
      unfold tileCount
      split <;> omega
    exact .inl (Nat.mul_le_mul (Nat.mul_le_mul (axis hm) (axis hk)) (axis hn))
  right
  have axis {x : Nat} (h : x ≤ a) : tileCount t x * t * 4 ≤ 5*a := by
    have len := Nat.div_mul_le_self x t
    unfold tileCount
    rw [Nat.add_mul]
    split <;> simp only [Nat.zero_mul,Nat.one_mul] <;> omega
  apply Nat.le_of_mul_le_mul_right _ (by decide : 0 < 4^3)
  calc
    _ = (tileCount t m*t*4)*(tileCount t k*t*4)*(tileCount t n*t*4) := by
      unfold tileVolume
      simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul]
      ac_rfl
    _ ≤ (5*a)*(5*a)*(5*a) := Nat.mul_le_mul (Nat.mul_le_mul (axis hm) (axis hk)) (axis hn)
    _ = 5^3*a^3 := by rw [← Nat.mul_pow,Nat.pow_succ,Nat.pow_two]
    _ ≤ _ := by
      rw [Nat.mul_right_comm 2]
      exact Nat.mul_le_mul_right _ (by decide : 5^3 ≤ 2*4^3)

-- Pay the remaining 3p-1 copies of the block count with the next
-- power. Only bit lengths enter the uniform multiplier.
private def adjacentReserve (s : Seed field p) :=
  2 ^ ceilRatio ((bits s.b*2 + bits s.L)*(3*p-1)) (4*p*3)

private theorem adjacentReserve_spec (s : Seed field p) (hp : 1 ≤ p) :
    (s.b*s.b*s.L)^(3*p-1) ≤ s.adjacentReserve^(4*p*3) := by
  have cost : s.b*s.b*s.L ≤ 2^(bits s.b*2 + bits s.L) := by
    rw [Nat.pow_add,Nat.pow_mul,Nat.pow_two]
    exact Nat.mul_le_mul (Nat.mul_le_mul (fitsBits _) (fitsBits _)) (fitsBits _)
  refine Nat.le_trans (Nat.pow_le_pow_left cost _) ?_
  unfold adjacentReserve
  rw [← Nat.pow_mul, ← Nat.pow_mul]
  exact Nat.pow_le_pow_right (by decide) (ceil_spec (by omega : 0 < 4*p*3)).1

private def adjacentFactor (s : Seed field p) := 8*s.unitCost*s.adjacentReserve

private theorem cappedPowers (s : Seed field p) (hp : 1 ≤ p) {a d : Nat}
    (lo : s.b^d ≤ a) (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) {R Q : Nat}
    (budget : R^(3*p-1) ≤ Q^(4*p*3))
    (next : s.powerCharge (d+1) ≤ s.unitCost*(s.b^d*s.b^d)*s.L^d*R) :
    (s.adjacent m k n d)^(4*p) ≤ (8*s.unitCost*Q)^(4*p)*a^(9*p+1) ∧
    (s.adjacent m k n d)^(4*p) ≤
      (max (64*s.unitCost) (2*s.unitCost*Q))^(4*p)*a^(9*p+1) := by
  let t := s.b^d
  let D := s.unitCost*(t*t)*s.L^d
  let X := tileVolume t m k n
  let Y := min X R
  have paid : s.adjacent m k n d ≤ D*Y := by
    unfold Y
    rcases Nat.le_total X R with h | h
    · rw [Nat.min_eq_left h]
      exact Nat.le_trans (Nat.min_le_left _ _) (Nat.mul_le_mul_right _ (s.powerCharge_le d))
    rw [Nat.min_eq_right h]
    apply Nat.le_trans (Nat.min_le_right _ _)
    exact next
  have cube : D^(4*p) ≤ s.unitCost^(4*p)*t^(9*p+1) := by
    have grow : (s.L^d)^(4*p) ≤ t^(p+1) := by
      unfold t
      rw [← Nat.pow_mul, Nat.mul_comm d, Nat.pow_mul, ← Nat.pow_mul s.b, Nat.mul_comm d, Nat.pow_mul s.b]
      exact Nat.pow_le_pow_left s.rate _
    unfold D
    rw [Nat.mul_pow,Nat.mul_pow s.unitCost, Nat.mul_assoc, ← Nat.pow_two, ← Nat.pow_mul,
      show 9*p+1 = 2*(4*p)+(p+1) by omega,Nat.pow_add t (2*(4*p))]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ grow)
  have vol : Y*t^3 ≤ 8*a^3 :=
    Nat.le_trans (Nat.mul_le_mul_right _ (Nat.min_le_left X R)) (volume_le lo hm hk hn)
  have cap : Y^(3*p-1) ≤ Q^(4*p*3) :=
    Nat.le_trans (Nat.pow_le_pow_left (Nat.min_le_right X R) _) budget
  refine ⟨Nat.le_trans (Nat.pow_le_pow_left paid _) (mixPowers (by omega) cube vol cap),?_⟩
  have size : 0 < t := Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.large)
  rcases volume_split size hm hk hn with few | wide
  · have small : D*Y ≤ 64*D := by
      rw [Nat.mul_comm D]
      exact Nat.mul_le_mul_right _ (Nat.le_trans (Nat.min_le_left X R) few)
    apply Nat.le_trans (Nat.pow_le_pow_left (Nat.le_trans paid small) _)
    apply Nat.le_trans _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (Nat.le_max_left _ _) _))
    rw [Nat.mul_pow, Nat.mul_pow 64 s.unitCost, Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ (Nat.le_trans cube (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left lo _)))
  have vol' : Y*t^3 ≤ 2*a^3 := Nat.le_trans (Nat.mul_le_mul_right _ (Nat.min_le_left X R)) wide
  exact Nat.le_trans (Nat.pow_le_pow_left paid _) (Nat.le_trans
    (mixWith (by decide) (by omega) cube vol' cap)
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (Nat.le_max_right _ _) _)))

private theorem adjacentBound (s : Seed field p) (hp : 1 ≤ p) {a d : Nat}
    (lo : s.b^d ≤ a) (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    (s.adjacent m k n d)^(4*p) ≤ s.adjacentFactor^(4*p)*a^(9*p+1) := by
  refine (s.cappedPowers hp lo hm hk hn (s.adjacentReserve_spec hp) ?_).1
  apply Nat.le_trans (s.powerCharge_le (d+1))
  rw [Nat.pow_succ, Nat.pow_succ s.L]
  exact Nat.le_of_eq (by ac_rfl)

-- In positive depth the current cube already pays for its three
-- faces. Multiplying that charge by b² pays for the next faces.
-- The r recursive calls only need the current operation count.
private theorem nextCharge (s : Seed field p) {d : Nat} (hd : 0 < d) :
    s.powerCharge (d+1) ≤ s.powerCharge d * (s.rank+s.b*s.b) := by
  let A := s.b*s.b
  let C := ProgramConstruction.powerCost s.b s.b s.b s.rank
  have faces : 6*s.rank*A^d ≤ C d := by
    cases d with
    | zero => exact False.elim (Nat.lt_irrefl 0 hd)
    | succ i =>
      unfold C
      rw [powerStep]
      exact Nat.le_add_left _ _
  simp only [powerCharge,powerBill_eq]
  rw [powerStep]
  change s.rank*C d + 6*s.rank*A^(d+1) + A^(d+1) ≤ (C d + A^d)*(s.rank+A)
  rw [Nat.mul_add, Nat.pow_succ, ← Nat.mul_assoc (6*s.rank),
    Nat.add_mul _ _ A, ← Nat.add_assoc _ (C d * A)]
  exact Nat.add_le_add (Nat.add_le_add
    (by rw [Nat.mul_comm s.rank]; exact Nat.mul_le_mul_right _ (Nat.le_add_right _ _))
    (Nat.mul_le_mul_right _ faces)) (Nat.le_refl _)

-- The flattened area lower bound lets the compiler price r+b²
-- with one extra bit of rank. Avoid forming another large product.
private def stepReserve (s : Seed field p) :=
  2 ^ ceilRatio ((bits s.rank+1)*(3*p-1)) (4*p*3)

private theorem stepReserve_spec (s : Seed field p) (hp : 1 ≤ p) :
    (s.rank+s.b*s.b)^(3*p-1) ≤ s.stepReserve^(4*p*3) := by
  have area := areaLower field s.b s.rank s.data (Nat.le_trans (by decide) s.large)
  have cap : s.rank+s.b*s.b ≤ 2^(bits s.rank+1) := by
    have h := fitsBits s.rank
    rw [Nat.pow_succ]
    omega
  refine Nat.le_trans (Nat.pow_le_pow_left cap _) ?_
  unfold stepReserve
  rw [← Nat.pow_mul, ← Nat.pow_mul]
  exact Nat.pow_le_pow_right (by decide) (ceil_spec (by omega : 0 < 4*p*3)).1

private def pairedFactor (s : Seed field p) :=
  min s.adjacentFactor (max (64*s.unitCost) (2*s.unitCost*s.stepReserve))

private theorem pairedBound (s : Seed field p) (hp : 1 ≤ p) {a d : Nat}
    (hd : 0 < d) (lo : s.b^d ≤ a) (hm : m ≤ a) (hk : k ≤ a) (hn : n ≤ a) :
    (s.adjacent m k n d)^(4*p) ≤ s.pairedFactor^(4*p)*a^(9*p+1) := by
  unfold pairedFactor
  rcases Nat.le_total s.adjacentFactor (max (64*s.unitCost) (2*s.unitCost*s.stepReserve)) with h | h
  · rw [Nat.min_eq_left h]
    exact s.adjacentBound hp lo hm hk hn
  rw [Nat.min_eq_right h]
  exact (s.cappedPowers hp lo hm hk hn (s.stepReserve_spec hp)
    (Nat.le_trans (s.nextCharge hd) (Nat.mul_le_mul_right _ (s.powerCharge_le d)))).2

-- For x complete blocks across the outer grid, the extra x fits
-- under the same rate after taking out the uniform reserve.
private theorem payScaled (s : Seed field p) (hp : 1 ≤ p) {x : Nat} (hx : x ≤ s.b)
    {k R : Nat} (room : k*s.b ≤ R*s.L) :
    (k*x)^(4*p) ≤ R^(4*p)*x^(p+1) := by
  have hb := s.large
  rw [Nat.mul_pow]
  apply Nat.le_of_mul_le_mul_right (c := s.b^(p+1)) _ (Nat.pow_pos (by omega))
  have e : 4*p = (4*p-(p+1))+(p+1) := by omega
  calc
    _ = k^(4*p)*((x^(4*p-(p+1))*s.b^(p+1))*x^(p+1)) := by
      conv => lhs; lhs; rhs; rw [e, Nat.pow_add]
      ac_rfl
    _ ≤ k^(4*p)*((s.b^(4*p-(p+1))*s.b^(p+1))*x^(p+1)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hx _)))
    _ = (k*s.b)^(4*p)*x^(p+1) := by rw [← Nat.pow_add, ← e, Nat.mul_pow, Nat.mul_assoc]
    _ ≤ (R*s.L)^(4*p)*x^(p+1) := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left room _)
    _ ≤ _ := by
      rw [Nat.mul_pow, Nat.mul_right_comm _ (x^(p+1))]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ s.rate)

private theorem payBlocks (s : Seed field p) (hp : 1 ≤ p) {x : Nat} (hx : x ≤ s.b) :
    x^(4*p) ≤ s.reserve^(4*p)*x^(p+1) := by
  have hb := s.large
  simpa only [Nat.one_mul] using
    s.payScaled hp hx (by have := s.reserve_spec.1; omega : 1*s.b ≤ s.reserve*s.L)

private theorem payCap (s : Seed field p) (hp : 1 ≤ p) {a d : Nat}
    (lo : s.b^d ≤ a) (hi : a < s.b^d*s.b) :
    (s.cap a d * s.L^d)^(4*p) ≤ s.reserve^(4*p) * a^(p+1) := by
  let x := a/s.b^d
  have ht : 0 < s.b^d := Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.large)
  have hx : x ≤ s.b := Nat.le_of_lt ((Nat.div_lt_iff_lt_mul ht).2 (by rw [Nat.mul_comm]; exact hi))
  have hcap : (s.cap a d)^(4*p) ≤ s.reserve^(4*p) * x^(p+1) := by
    unfold cap
    by_cases h : x ≤ s.reserve
    · rw [Nat.max_eq_left h]
      exact Nat.le_mul_of_pos_right _ (Nat.pow_pos ((Nat.one_le_div_iff ht).2 lo))
    rw [Nat.max_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h))]
    exact s.payBlocks hp hx
  have hpow : (s.L^d)^(4*p) ≤ (s.b^d)^(p+1) := by
    rw [← Nat.pow_mul, Nat.mul_comm d, Nat.pow_mul, ← Nat.pow_mul s.b, Nat.mul_comm d, Nat.pow_mul s.b]
    exact Nat.pow_le_pow_left s.rate _
  rw [Nat.mul_pow]
  refine Nat.le_trans (Nat.mul_le_mul hcap hpow) ?_
  rw [Nat.mul_assoc, ← Nat.mul_pow, Nat.mul_comm x]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.mul_div_le _ _) _)

private theorem gridBound (s : Seed field p) (hp : 1 ≤ p) {a d : Nat}
    (lo : s.b^d ≤ a) (hi : a < s.b^d*s.b) :
    (4 * Basis.allowance (s.cap a d) s.L s.unitCost a d)^(4*p) ≤
      s.gridFactor^(4*p) * a^(9*p+1) := by
  have eq : 4 * Basis.allowance (s.cap a d) s.L s.unitCost a d =
      (4*s.unitCost) * a^2 * (s.cap a d * s.L^d) := by
    unfold Basis.allowance
    rw [Nat.pow_two]; ac_rfl
  rw [eq, Nat.mul_pow]
  apply Nat.le_trans (Nat.mul_le_mul_left _ (s.payCap hp lo hi))
  unfold gridFactor
  rw [Nat.mul_pow, ← Nat.pow_mul, show 9*p+1 = 2*(4*p)+(p+1) by omega,
    Nat.pow_add a (2*(4*p)), Nat.mul_right_comm 4 s.reserve, Nat.mul_pow (4*s.unitCost)]
  exact Nat.le_of_eq (by ac_rfl)

private theorem payPanels (s : Seed field p) (hp : 1 ≤ p) (hl : 1024 ≤ s.L)
    {x : Nat} (pos : 0 < x) (hx : x ≤ s.b) :
    (x+s.strips)^(4*p) ≤ s.panelReserve^(4*p)*x^(p+1) := by
  obtain ⟨room,extra,_⟩ := s.panelBounds hp hl
  by_cases few : x ≤ 16
  · exact Nat.le_trans (Nat.pow_le_pow_left (by omega : x+s.strips ≤ s.panelReserve) _)
      (Nat.le_mul_of_pos_right _ (Nat.pow_pos pos))
  by_cases short : x ≤ s.strips
  · have pay : 2^(4*p) ≤ x^(p+1) := by
      rw [Nat.pow_mul]
      exact Nat.le_trans (Nat.pow_le_pow_left (by omega : 2^4 ≤ x) _) (Nat.pow_le_pow_right pos (by omega))
    have lim : x+s.strips ≤ s.panelReserve*2 := by omega
    refine Nat.le_trans (Nat.pow_le_pow_left lim _) ?_
    rw [Nat.mul_pow]
    exact Nat.mul_le_mul_left _ pay
  exact Nat.le_trans (Nat.pow_le_pow_left (by omega : x+s.strips ≤ 2*x) _)
    (s.payScaled hp hx room)

private def panelFactor (s : Seed field p) := s.panelReserve*s.unitCost

private theorem panelBound (s : Seed field p) (hp : 1 ≤ p) (hl : 1024 ≤ s.L) {a d : Nat}
    (lo : s.b^d ≤ a) (hi : a < s.b^d*s.b) :
    (Basis.allowance (a/s.b^d+s.strips) s.L s.unitCost a d)^(4*p) ≤
      s.panelFactor^(4*p) * a^(9*p+1) := by
  let x := a/s.b^d
  have ht : 0 < s.b^d := Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.large)
  have hx : x ≤ s.b := Nat.le_of_lt ((Nat.div_lt_iff_lt_mul ht).2 (by rw [Nat.mul_comm]; exact hi))
  have hpow : (s.L^d)^(4*p) ≤ (s.b^d)^(p+1) := by
    rw [← Nat.pow_mul, Nat.mul_comm d, Nat.pow_mul, ← Nat.pow_mul s.b, Nat.mul_comm d, Nat.pow_mul s.b]
    exact Nat.pow_le_pow_left s.rate _
  have cost := Nat.mul_le_mul (s.payPanels hp hl ((Nat.one_le_div_iff ht).2 lo) hx) hpow
  rw [Nat.mul_assoc, ← Nat.mul_pow x, Nat.mul_comm x] at cost
  have paid := Nat.le_trans cost (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.mul_div_le _ _) _))
  have eq : Basis.allowance (a/s.b^d+s.strips) s.L s.unitCost a d =
      s.unitCost * a^2 * ((x+s.strips) * s.L^d) := by
    unfold Basis.allowance x
    rw [Nat.pow_two]; ac_rfl
  rw [eq, Nat.mul_pow, Nat.mul_pow (x+s.strips)]
  apply Nat.le_trans (Nat.mul_le_mul_left _ paid)
  unfold panelFactor
  rw [Nat.mul_pow, ← Nat.pow_mul, show 9*p+1 = 2*(4*p)+(p+1) by omega,
    Nat.pow_add a (2*(4*p)), Nat.mul_pow s.panelReserve]
  exact Nat.le_of_eq (by ac_rfl)

-- For a short face use the first-cycle rank bound. Above the cut
-- the exponent itself pays at least the fractional power of the cut.
private def faceScale (p j : Nat) := 2^((j*(p+1))/(4*p))

private theorem faceScale_rate {a : Nat} (ha : 0 < a) :
    (faceScale p a.log2)^(4*p) ≤ a^(p+1) := by
  unfold faceScale
  rw [← Nat.pow_mul]
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.div_mul_le_self _ _))
    (by rw [Nat.pow_mul]; exact Nat.pow_le_pow_left (Nat.log2_self_le (Nat.ne_of_gt ha)) _)

private def faceFactor (s : Seed field p) :=
  max (7*(s.b*s.b)+2) (ceilRatio (7*s.rank+2) (faceScale p (shortBits s.b)))

private theorem faceFactor_le (s : Seed field p) (area : s.b*s.b ≤ s.rank) :
    s.faceFactor ≤ 7*s.rank+2 := by
  have pos : 0 < faceScale p (shortBits s.b) := Nat.pow_pos (by decide)
  exact Nat.max_le.mpr ⟨by omega,(ceil_spec pos).2 _ (Nat.le_mul_of_pos_right _ pos)⟩

-- The same coefficient applies to every positive rectangle at this precision.
private def envelopeFactor (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :=
  let s := selected field p hp
  max s.faceFactor (min (min s.gridFactor s.panelFactor) s.pairedFactor)

-- Divide the measured charge by the available fractional power as
-- well as by area. At depth d the exact recursion already certifies
-- L^d, so a fully tiled power costs at most one unit per short block.
private def allowanceScale (p : Nat) (hp : 1 ≤ p) (a floor : Nat) :=
  max floor (leadingScale a p hp).val

private theorem allowanceScale_rate {p a floor : Nat} (hp : 1 ≤ p)
    (paid : floor^(4*p) ≤ a^(p+1)) :
    (allowanceScale p hp a floor)^(4*p) ≤ a^(p+1) := by
  unfold allowanceScale
  rcases Nat.le_total floor (leadingScale a p hp).val with h | h
  · rw [Nat.max_eq_right h]; exact (leadingScale a p hp).property
  rw [Nat.max_eq_left h]; exact paid

private theorem areaRate {a price C floor : Nat} (hp : 1 ≤ p)
    (paid : floor^(4*p) ≤ a^(p+1))
    (upper : price ≤ C*(a*a*allowanceScale p hp a floor)) :
    price^(4*p) ≤ C^(4*p)*a^(9*p+1) := by
  refine Nat.le_trans (Nat.pow_le_pow_left upper _) ?_
  rw [Nat.mul_pow, Nat.mul_pow, ← Nat.pow_two, ← Nat.pow_mul,
    show 9*p+1 = 2*(4*p)+(p+1) by omega, Nat.pow_add a (2*(4*p))]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (allowanceScale_rate hp paid))

private def activeFactor (s : Seed field p) (hp : 1 ≤ p) (a m k n d : Nat) :=
  ceilRatio (s.activeCharge a m k n d) (a*a*allowanceScale p hp a (s.L^d))

private theorem activeBound (s : Seed field p) (hp : 1 ≤ p) {a d m k n : Nat}
    (lo : s.b^d ≤ a) :
    (s.activeCharge a m k n d)^(4*p) ≤
      (s.activeFactor hp a m k n d)^(4*p)*a^(9*p+1) := by
  have paid : (s.L^d)^(4*p) ≤ a^(p+1) := by
    rw [← Nat.pow_mul, Nat.mul_comm d, Nat.pow_mul]
    apply Nat.le_trans (Nat.pow_le_pow_left s.rate _)
    rw [← Nat.pow_mul, Nat.mul_comm, Nat.pow_mul]
    exact Nat.pow_le_pow_left lo _
  have pos : 0 < allowanceScale p hp a (s.L^d) :=
    Nat.lt_of_lt_of_le (Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.growth)) (Nat.le_max_left _ _)
  have ha := Nat.lt_of_lt_of_le (Nat.pow_pos (Nat.lt_of_lt_of_le (by decide) s.large)) lo
  exact areaRate hp paid (ceil_spec (Nat.mul_pos (Nat.mul_pos ha ha) pos)).1

-- For one layer, retain the exact rank and aspect ratios. This bound
-- is computed from the schedule without materialising any rank rows.
private def envelope (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) :=
  let a := max m (max k n)
  letI := fitsDecision field p hp a
  if h : a ≤ (layer field p hp).b then ceilRatio (faceCost field p hp m k n h)
    (a*a*allowanceScale p hp a (faceScale p a.log2))
  else
    let s := selected field p hp
    min (min (min s.gridFactor s.panelFactor) s.pairedFactor)
      (s.activeFactor hp a m k n (depth s.b s.basis.two a))

namespace Mixed
open ArithmeticPrograms ProgramConstruction BlockPrograms BlockProgramPolynomials
variable {F : Type} {R : ScalarAlgebra.CommRing F} {b r k l n i : Nat}
local notation "Ix" => FiniteData.Fin
local notation "Arr" => FiniteData.Array

-- Only literal indices change when a kernel moves into the outer
-- coefficient table. The input and register numbering stay fixed.
private def renameGate (f : Ix k → Ix l) : Gate k i n → Gate l i n
  | .literal j => .literal (f j)
  | .input j => .input j
  | .add j h => .add j h
  | .sub j h => .sub j h
  | .mul j h => .mul j h

private def renameProgram (f : Ix k → Ix l) (x : UnrolledProgram k i n) :
    UnrolledProgram l i n := by
  induction x with
  | nil => exact .nil
  | step t _ g ih => exact .step t ih (renameGate f g)

private theorem rename_cost (f : Ix k → Ix l) (x : UnrolledProgram k i n) :
    programCost l i n (renameProgram f x) = programCost k i n x := by
  induction x with
  | nil => rfl
  | step t prev g ih =>
    change FiniteData.add (programCost _ _ _ (renameProgram f prev))
      (gateCost _ _ _ (renameGate f g)) =
      FiniteData.add (programCost _ _ _ prev) (gateCost _ _ _ g)
    rw [ih]
    cases g <;> rfl

private theorem rename_polynomial (ring : ScalarAlgebra.CommRing F)
    (A : Arr F k) (B : Arr F l) (f : Ix k → Ix l) (same : ∀ j, B (f j) = A j)
    (x : UnrolledProgram k i n) :
    programPolynomial F ring l i n B (renameProgram f x) = programPolynomial F ring k i n A x := by
  induction x with
  | nil => rfl
  | step t prev g ih =>
    funext j
    cases j with
    | fzero =>
      change gatePolynomial F ring l i t B (programPolynomial F ring l i t B (renameProgram f prev))
        (renameGate f g) = gatePolynomial F ring k i t A (programPolynomial F ring k i t A prev) g
      rw [ih]
      cases g with
      | literal u =>
        exact congrArg (PolynomialAlgebra.constant F ring i) (same u)
      | _ => rfl
    | fsucc _ j => exact congrFun ih j

private abbrev tableSize (b r : Nat) :=
  (FiniteData.mul r (FiniteData.add (MatrixFormats.inputCount b b b) (FiniteData.mul b b))).succ

private def moveTo (f : Ix k → Ix l) (x : FixedMatrixProgram k n n n) :
    FixedMatrixProgram l n n n := ⟨x.1,renameProgram f x.2.1,x.2.2⟩

private theorem move_correct (A : Arr F k) (B : Arr F l) (f : Ix k → Ix l)
    (same : ∀ j, B (f j) = A j) (x : FixedMatrixProgram k n n n)
    (good : FixedMatrixCorrect F R k n n n A x) :
    FixedMatrixCorrect F R l n n n B (moveTo f x) := by
  intro u v
  unfold moveTo
  dsimp only
  rw [rename_polynomial R A B f same]
  exact good u v

-- A single output-zero row holds the inner table. Every coefficient
-- identity for the outer square is unchanged, while the block
-- recurrence pays for the entire additional row.
private def injected (space : k ≤ FiniteData.mul b b) (j : Ix k) :
    Ix (FiniteData.mul b b) :=
  FiniteData.finiteIndexFromStrictBound _ (FiniteData.finValue _ j)
    (NaturalOrder.toBookLE _ _ (Nat.le_trans
      (NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ j)) space))

private def storeRow (R : ScalarAlgebra.CommRing F) (A : Arr F k)
    (xy : MatrixFormats.Pos b b) : F :=
  let j := (FiniteData.finProductEquiv b b).2.1 xy
  let i := FiniteData.finValue _ j
  if h : i < k then A (FiniteData.finiteIndexFromStrictBound k i
    (NaturalOrder.toBookLE _ _ h)) else ScalarAlgebra.zero F R

private theorem readRow (R : ScalarAlgebra.CommRing F) (A : Arr F k)
    (space : k ≤ FiniteData.mul b b) (j : Ix k) :
    storeRow R A ((FiniteData.finProductEquiv b b).1 (injected space j)) = A j := by
  have h : FiniteData.finValue k j < k := NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ j)
  simp only [storeRow,(FiniteData.finProductEquiv b b).2.2.1,injected,
    FiniteData.finiteIndexFromStrictBound_value,dite_eq_left h]
  apply congrArg A
  apply FiniteData.finValue_injective
  exact FiniteData.finiteIndexFromStrictBound_value _ _ _

private def withTable (M : MatrixRankDecomposition F R b b b r) (A : Arr F k) :
    MatrixRankDecomposition F R b b b (r+1) := by
  let push := BlockSplicing.prependTable (MatrixFormats.Pos b b → F) r
  let zero := fun _ : MatrixFormats.Pos b b => ScalarAlgebra.zero F R
  refine ⟨push (storeRow R A) M.1,push zero M.2.1,push zero M.2.2.1,?_⟩
  intro x y z
  unfold TensorCalculus.sumRankOne TensorCalculus.rankOne
  rw [ScalarAlgebra.sum_succ]
  change _ = ScalarAlgebra.add F R
    (ScalarAlgebra.mul F R (ScalarAlgebra.mul F R (storeRow R A x) (ScalarAlgebra.zero F R))
      (ScalarAlgebra.zero F R)) (TensorCalculus.sumRankOne F _ _ _ R r M.1 M.2.1 M.2.2.1 x y z)
  rw [ScalarAlgebra.mul_zero,ScalarAlgebra.zero_add]
  exact M.2.2.2 x y z

private def address (b r : Nat) (xy : MatrixFormats.Pos b b) : Ix (tableSize b (r+1)) :=
  coefficientIndex b b b (r+1) (.fzero r) (FiniteData.finSumJoin
    (MatrixFormats.inputCount b b b) (FiniteData.mul b b) (Sum.inl (FiniteData.finSumJoin
      (FiniteData.mul b b) (FiniteData.mul b b) (Sum.inl ((FiniteData.finProductEquiv b b).2.1 xy)))))

private def redirect (r : Nat) (space : k ≤ FiniteData.mul b b) (j : Ix k) :=
  address b r ((FiniteData.finProductEquiv b b).1 (injected space j))

private theorem readTable (M : MatrixRankDecomposition F R b b b r) (A : Arr F k)
    (space : k ≤ FiniteData.mul b b) (j : Ix k) :
    coefficientTable F R b b b (r+1) (withTable M A) (redirect r space j) = A j :=
  Eq.trans (BlockLayout.coefficientLeftLookup F R b b b (r+1) (withTable M A) (.fzero r)
    ((FiniteData.finProductEquiv b b).1 (injected space j))) (readRow R A space j)

private def cost {s : Nat} (x : FixedMatrixProgram k s s s) :=
  programCost k (MatrixFormats.inputCount s s s) x.1 x.2.1

private def next (b r t C : Nat) := r*C + 6*r*((t*b)*(t*b))

private theorem next_cost (b r t : Nat) (x : FixedMatrixProgram (tableSize b r) t t t) :
    cost (extendMatrixProgram b b b r t t t x) = next b r t (cost x) := by
  unfold cost next
  refine Eq.trans (BlockProgramCosts.extendMatrixProgramCost b b b r t t t x) ?_
  simp only [bookAdd_eq, bookMul_eq]
  let C := programCost _ _ x.1 x.2.1
  let A := (t*b)*(t*b)
  have eq : 2*(b*b)*(t*t) = 2*A := by unfold A; ac_rfl
  change (2*(b*b)*(t*t)+2*(b*b)*(t*t)+C+2*A)*r = r*C+6*r*A
  rw [eq,show 2*A+2*A+C+2*A = C+6*A by omega,Nat.add_mul]
  congr 1 <;> ac_rfl

private def bill (b r t c : Nat) : Nat → Nat
  | 0 => c
  | d+1 => next b r (t*b^d) (bill b r t c d)

private def liftBlocks (M : MatrixRankDecomposition F R b b b r) {t : Nat}
    (x : FixedMatrixProgram (tableSize b r) t t t)
    (good : FixedMatrixCorrect F R (tableSize b r) t t t (coefficientTable F R b b b r M) x)
    (d : Nat) :
    {y : FixedMatrixProgram (tableSize b r) (t*b^d) (t*b^d) (t*b^d) //
      FixedMatrixCorrect F R (tableSize b r) _ _ _ (coefficientTable F R b b b r M) y ∧
      cost y = bill b r t (cost x) d} := by
  induction d with
  | zero =>
    rw [Nat.pow_zero,Nat.mul_one]
    exact ⟨x,good,rfl⟩
  | succ d ih =>
    have len : t*b^(d+1) = FiniteData.mul (t*b^d) b := by
      rw [bookMul_eq,Nat.pow_succ,Nat.mul_assoc]
    rw [len]
    refine ⟨extendMatrixProgram b b b r _ _ _ ih.val,
      BlockCorrectness.extendMatrixProgramCorrect F R b b b _ _ _ r M ih.val ih.property.1,?_⟩
    refine Eq.trans (next_cost b r _ ih.val) ?_
    rw [ih.property.2,bill]

namespace Middle
open PolynomialAlgebra

-- One shared evaluation at 1 for each row and column. Reversing
-- the column puts its dot product with the row at degree one.
private theorem removeEndpoint (R : ScalarAlgebra.CommRing F) (x y z : F) :
    ScalarAlgebra.add F R (ScalarAlgebra.add F R x (ScalarAlgebra.add F R y z))
      (ScalarAlgebra.neg F R y) = ScalarAlgebra.add F R x z := by
  rw [ScalarAlgebra.add_assoc,ScalarAlgebra.add_comm F R y z,
    ScalarAlgebra.add_assoc F R z,ScalarAlgebra.add_neg,ScalarAlgebra.add_zero]

private def middle (R : ScalarAlgebra.CommRing F) (a b c d : Polynomial F n) :=
  let full := mul F R n (add F R n a b) (add F R n c d)
  let low := mul F R n a d
  let high := mul F R n b c
  add F R n (add F R n full (neg F R n low)) (neg F R n high)

private theorem middle_eq (R : ScalarAlgebra.CommRing F) (a b c d : Polynomial F n) :
    PolynomialEq F R n (middle R a b c d)
      (add F R n (mul F R n a c) (add F R n (mul F R n b d)
        (constant F R n (ScalarAlgebra.zero F R)))) := by
  intro m
  have expand (v : Polynomial F n) :
      coefficient F R n (mul F R n (add F R n a b) v) m =
      ScalarAlgebra.add F R (coefficient F R n (mul F R n a v) m)
        (coefficient F R n (mul F R n b v) m) := by
    rw [mul_comm F R n _ v m,mul_add F R n v a b m,coefficient_add,
      mul_comm F R n v a m,mul_comm F R n v b m]
  unfold middle
  dsimp only
  rw [coefficient_add,coefficient_add,mul_add F R n _ c d m,coefficient_add,
    expand,expand,coefficient_neg,coefficient_neg,removeEndpoint,
    ScalarAlgebra.add_assoc F R (coefficient F R n (mul F R n a c) m),
    removeEndpoint,coefficient_add,add_zero F R n _ m]

-- Two binary middle extractions give a length-four contraction.
-- The sums passed to the outer extraction are shared by all
-- outputs in their row or column.
private theorem pairValue (R : ScalarAlgebra.CommRing F) (a b c d : Polynomial F n)
    (m : Monomial n) :
    coefficient F R n (middle R a b c d) m =
      ScalarAlgebra.add F R (coefficient F R n (mul F R n a c) m)
        (coefficient F R n (mul F R n b d) m) := by
  rw [middle_eq R a b c d m,coefficient_add,add_zero F R n _ m]

private def four (R : ScalarAlgebra.CommRing F) (a b c d x y z t : Polynomial F n) :=
  let full := middle R (add F R n a c) (add F R n b d) (add F R n x z) (add F R n y t)
  let low := middle R a b z t
  let high := middle R c d x y
  add F R n (add F R n full (neg F R n low)) (neg F R n high)

private theorem four_eq (R : ScalarAlgebra.CommRing F) (a b c d x y z t : Polynomial F n) :
    PolynomialEq F R n (four R a b c d x y z t)
      (add F R n (mul F R n a x) (add F R n (mul F R n b y) (add F R n (mul F R n c z)
        (add F R n (mul F R n d t) (constant F R n (ScalarAlgebra.zero F R)))))) := by
  intro m
  have pair (a b c d : Polynomial F n) := pairValue R a b c d m
  have outer (a b c d : Polynomial F n) := pair a b c d
  simp only [middle,coefficient_add,coefficient_neg] at outer
  unfold four
  dsimp only
  rw [coefficient_add,coefficient_add,coefficient_neg,coefficient_neg,
    pair,pair,pair,ScalarAlgebra.neg_add_distrib,ScalarAlgebra.neg_add_distrib,
    ScalarAlgebra.add_interchange F R (coefficient F R n _ m),ScalarAlgebra.add_interchange,
    outer,outer,ScalarAlgebra.add_interchange]
  rw [coefficient_add,coefficient_add,coefficient_add,add_zero F R n _ m,
    ScalarAlgebra.add_assoc]

private abbrev lo : Ix 2 := .fzero 1
private abbrev hi : Ix 2 := .fsucc 1 (.fzero 0)
private abbrev input := MatrixFormats.inputCount 2 2 2
private abbrev Code (k n : Nat) := UnrolledProgram k input n

-- Number the wires in insertion order. The book numbers registers
-- back from the newest gate.
private def wire (i : Nat) {n : Nat} (h : i < n := by decide) : Ix n :=
  FiniteData.finiteIndexFromStrictBound n (n-1-i) (NaturalOrder.toBookLE _ _ (by omega : n-1-i < n))

private def next {n : Nat} (j : Ix n) : Ix (n+1) := .fsucc n j
private def load (k : Nat) : Code k 12 :=
  let t : Code k 0 := .nil
  let x := MatrixFormats.leftIndex 2 2 2
  let y := MatrixFormats.rightIndex 2 2 2
  let t := t.step 0 (.input (x lo lo))
  let t := t.step 1 (.input (x lo hi))
  let t := t.step 2 (.input (x hi lo))
  let t := t.step 3 (.input (x hi hi))
  let t := t.step 4 (.input (y lo lo))
  let t := t.step 5 (.input (y hi lo))
  let t := t.step 6 (.input (y lo hi))
  let t := t.step 7 (.input (y hi hi))
  let t := t.step 8 (.add (wire 0) (wire 1))
  let t := t.step 9 (.add (wire 2) (wire 3))
  let t := t.step 10 (.add (wire 4) (wire 5))
  t.step 11 (.add (wire 6) (wire 7))

private def extract (t : UnrolledProgram k i n) (a b c d u v : Ix n) : UnrolledProgram k i (n+5) :=
  let t := t.step n (.mul u v)
  let t := t.step (n+1) (.mul (next a) (next d))
  let t := t.step (n+2) (.sub (.fsucc _ (.fzero _)) (.fzero _))
  let t := t.step (n+3) (.mul (next (next (next b))) (next (next (next c))))
  t.step (n+4) (.sub (.fsucc _ (.fzero _)) (.fzero _))

private def code (k : Nat) : Code k 32 :=
  let t := extract (load k) (wire 0) (wire 1) (wire 4) (wire 5) (wire 8) (wire 10)
  let t := extract t (wire 0) (wire 1) (wire 6) (wire 7) (wire 8) (wire 11)
  let t := extract t (wire 2) (wire 3) (wire 4) (wire 5) (wire 9) (wire 10)
  extract t (wire 2) (wire 3) (wire 6) (wire 7) (wire 9) (wire 11)

private def output (i j : Ix 2) : Ix 32 :=
  if FiniteData.finValue 2 i = 0 then
    if FiniteData.finValue 2 j = 0 then wire 16 else wire 21
  else if FiniteData.finValue 2 j = 0 then wire 26 else wire 31

private def terminal (k : Nat) : FixedMatrixProgram k 2 2 2 :=
  ⟨32,code k,fun ij =>
    let pos := (FiniteData.finProductEquiv 2 2).1 ij
    output pos.1 pos.2⟩

private theorem count (k : Nat) : cost (terminal k) = 24 := by rfl

private theorem axes (i : Ix 2) : i = lo ∨ i = hi := by
  cases i with
  | fzero => exact .inl rfl
  | fsucc _ j =>
    cases j with
    | fzero => exact .inr rfl
    | fsucc _ j => exact nomatch j

-- The four gates selected as outputs agree as formal polynomials,
-- independently of the surrounding kernel's coefficient table.
private theorem correct (R : ScalarAlgebra.CommRing F) (A : Arr F k) :
    FixedMatrixCorrect F R k 2 2 2 A (terminal k) := by
  intro i j
  let x := fun a b => «variable» F R input (MatrixFormats.leftIndex 2 2 2 a b)
  let y := fun a b => «variable» F R input (MatrixFormats.rightIndex 2 2 2 a b)
  have eq := middle_eq R (x i lo) (x i hi) (y lo j) (y hi j)
  simp only [terminal,(FiniteData.finProductEquiv 2 2).2.2.2]
  rcases axes i with rfl | rfl <;> rcases axes j with rfl | rfl <;> exact eq


private abbrev a0 : Ix 4 := .fzero 3
private abbrev a1 : Ix 4 := .fsucc 3 (.fzero 2)
private abbrev a2 : Ix 4 := .fsucc 3 (.fsucc 2 (.fzero 1))
private abbrev a3 : Ix 4 := .fsucc 3 (.fsucc 2 (.fsucc 1 (.fzero 0)))
private abbrev input4 := MatrixFormats.inputCount 4 4 4
private abbrev FourCode (k n : Nat) := UnrolledProgram k input4 n

-- Evaluate a two-coordinate binary product on a 3 by 3 grid.
-- The four corners are input wires. Five additions suffice for
-- the remaining five grid points.
private def loadFour (t : FourCode k n) (x : Ix 4 → Ix input4) : FourCode k (n+9) :=
  let t := t.step n (.input (x a0))
  let t := t.step (n+1) (.input (x a1))
  let t := t.step (n+2) (.input (x a2))
  let t := t.step (n+3) (.input (x a3))
  let t := t.step (n+4) (.add (wire n (by omega)) (wire (n+1) (by omega)))
  let t := t.step (n+5) (.add (wire (n+2) (by omega)) (wire (n+3) (by omega)))
  let t := t.step (n+6) (.add (wire n (by omega)) (wire (n+2) (by omega)))
  let t := t.step (n+7) (.add (wire (n+1) (by omega)) (wire (n+3) (by omega)))
  t.step (n+8) (.add (wire (n+6) (by omega)) (wire (n+7) (by omega)))

private def loadGrid (k : Nat) : FourCode k 72 :=
  let x := MatrixFormats.leftIndex 4 4 4
  let y := fun i j => MatrixFormats.rightIndex 4 4 4 j i
  let t : FourCode k 0 := .nil
  let t := loadFour (loadFour (loadFour (loadFour t (x a0)) (x a1)) (x a2)) (x a3)
  loadFour (loadFour (loadFour (loadFour t (y a0)) (y a1)) (y a2)) (y a3)

-- Each output uses nine products and eight subtractions. Only
-- the three middle coefficients survive the first extraction.
private def extractFour (t : FourCode k n) (x y : Nat)
    (hx : x+9 ≤ n := by decide) (hy : y+9 ≤ n := by decide) : FourCode k (n+17) :=
  let t := extract t (wire (x+6) (by omega)) (wire (x+7) (by omega))
    (wire (y+6) (by omega)) (wire (y+7) (by omega)) (wire (x+8) (by omega)) (wire (y+8) (by omega))
  let t := extract t (wire x (by omega)) (wire (x+1) (by omega))
    (wire (y+2) (by omega)) (wire (y+3) (by omega)) (wire (x+4) (by omega)) (wire (y+5) (by omega))
  let t := extract t (wire (x+2) (by omega)) (wire (x+3) (by omega))
    (wire y (by omega)) (wire (y+1) (by omega)) (wire (x+5) (by omega)) (wire (y+4) (by omega))
  let t := t.step (n+15) (.sub (wire (n+4) (by omega)) (wire (n+9) (by omega)))
  t.step (n+16) (.sub (.fzero _) (.fsucc _ (.fzero _)))

private def extractRow (t : FourCode k n) (x : Nat)
    (hx : x+9 ≤ n := by decide) (hy : 72 ≤ n := by decide) : FourCode k (n+68) :=
  let t := extractFour t x 36 hx (by omega)
  let t := extractFour t x 45 (by omega) (by omega)
  let t := extractFour t x 54 (by omega) (by omega)
  extractFour t x 63 (by omega) (by omega)

private def fourProgram (k : Nat) : FixedMatrixProgram k 4 4 4 :=
  let t := extractRow (extractRow (extractRow (extractRow (loadGrid k) 0) 9) 18) 27
  ⟨344,t,fun ij =>
    let p := (FiniteData.finProductEquiv 4 4).1 ij
    wire (88 + 68*FiniteData.finValue 4 p.1 + 17*FiniteData.finValue 4 p.2)
      (by
        have bound (i : Ix 4) : FiniteData.finValue 4 i < 4 :=
          NaturalOrder.fromBookLE _ _ (FiniteData.finValue_lt _ i)
        exact Nat.lt_of_le_of_lt (Nat.add_le_add
          (Nat.add_le_add_left (Nat.mul_le_mul_left 68
            (show FiniteData.finValue 4 p.1 ≤ 3 from Nat.le_of_lt_succ (bound p.1))) 88)
          (Nat.mul_le_mul_left 17
            (show FiniteData.finValue 4 p.2 ≤ 3 from Nat.le_of_lt_succ (bound p.2)))) (by decide))⟩

private theorem fourCost (k : Nat) : cost (fourProgram k) = 312 := by rfl

private theorem splitFour (i : Ix 4) : i = a0 ∨ i = a1 ∨ i = a2 ∨ i = a3 := by
  cases i with
  | fzero => exact .inl rfl
  | fsucc _ i =>
    cases i with
    | fzero => exact .inr (.inl rfl)
    | fsucc _ i =>
      rcases axes i with rfl | rfl
      · exact .inr (.inr (.inl rfl))
      · exact .inr (.inr (.inr rfl))

private theorem fourCorrect (R : ScalarAlgebra.CommRing F) (A : Arr F k) :
    FixedMatrixCorrect F R k 4 4 4 A (fourProgram k) := by
  intro i j
  let x := fun a b => «variable» F R input4 (MatrixFormats.leftIndex 4 4 4 a b)
  let y := fun a b => «variable» F R input4 (MatrixFormats.rightIndex 4 4 4 a b)
  have eq := four_eq R (x i a0) (x i a1) (x i a2) (x i a3) (y a0 j) (y a1 j) (y a2 j) (y a3 j)
  simp only [fourProgram,(FiniteData.finProductEquiv 4 4).2.2.2]
  rcases splitFour i with rfl | rfl | rfl | rfl <;>
    rcases splitFour j with rfl | rfl | rfl | rfl <;> exact eq

end Middle

-- The leaf contains no literals. The same terminal can therefore
-- be lifted through every chosen table, without a storage row.
private def withMiddle (M : MatrixRankDecomposition F R b b b r) (d : Nat) :
    let t := 2*b^d
    {z : MatrixFormats.MatrixAlgorithm F t t t //
      MatrixFormats.FormalCorrect F R t t t z ∧ MatrixFormats.algorithmCost F t t t z =
        bill b r 2 24 d} := by
  let A := coefficientTable F R b b b r M
  let y := liftBlocks M (Middle.terminal _) (Middle.correct R A) d
  let t := 2*b^d
  exact ⟨⟨y.val.1,⟨_,A,y.val.2.1⟩,
    fun i l => y.val.2.2 ((FiniteData.finProductEquiv t t).2.1 ⟨i,l⟩)⟩,y.property.1,
    Eq.trans y.property.2 (congrArg (fun c => bill b r 2 c d) (Middle.count _))⟩

-- Price of the entire binary tower, including the work above its
-- last level. Both equalities retain the exact boundary term.
private theorem binaryPrice (d : Nat) :
    let y := bill 2 27 2 24 d
    let x := ProgramConstruction.powerCost 2 2 2 27 (d+1)
    (23*y+648*4^(d+1) = 3144*27^d) ∧
    (23*x+648*4^(d+1) = 18117*27^d) := by
  dsimp only
  induction d with
  | zero =>
    rw [oneLayer,bill]
    decide
  | succ d ih =>
    rw [bill,next,powerStep,show 2*2 = 4 by decide]
    have area : (2*2^d*2)*(2*2^d*2) = 4^(d+1+1) := by
      rw [← Nat.pow_succ',← Nat.pow_succ,← Nat.mul_pow]
    rw [area,Nat.pow_succ 4 (d+1),Nat.pow_succ 27 d]
    rw [← Nat.mul_assoc 3144,← Nat.mul_assoc 18117,← ih.1,← ih.2]
    have step (x w : Nat) : 23*(27*x+6*27*(w*4))+648*(w*4) = (23*x+648*w)*27 := by
      rw [show 6*27 = 162 by decide]
      omega
    exact ⟨step _ _,step _ _⟩

private theorem middlePrice (d : Nat) :
    18117 * bill 2 27 2 24 d ≤ 3144 * ProgramConstruction.powerCost 2 2 2 27 (d+1) := by
  obtain ⟨lo,hi⟩ := binaryPrice d
  have left := congrArg (fun n : Nat => 18117*n) lo
  have right := congrArg (fun n : Nat => 3144*n) hi
  rw [Nat.mul_left_comm 18117 3144] at left
  have eq := left.trans right.symm
  clear left right lo hi
  omega

-- Contracting the other two middle coefficients first removes
-- fifteen recursive products at every binary layer. The boundary
-- term includes every face combination in the emitted program.
private theorem contractedCost (d : Nat) :
    bill 2 12 2 24 d + 144*4^d = 168*12^d ∧
    bill 2 12 2 24 d ≤ bill 2 27 2 24 d := by
  induction d with
  | zero => rw [bill,bill]; decide
  | succ d ih =>
    have area : (2*2^d*2)*(2*2^d*2) = 16*4^d := by
      rw [← Nat.pow_succ',← Nat.pow_succ,← Nat.mul_pow, Nat.pow_succ', Nat.pow_succ']
      rw [show 2*2 = 4 by decide]
      rw [← Nat.mul_assoc]
    rw [bill,bill,next,next,area,Nat.pow_succ 4,Nat.pow_succ 12,← Nat.mul_assoc 168,← ih.1]
    constructor
    · have eq (x y : Nat) : 12*x+72*(16*y)+144*(y*4) = (x+144*y)*12 := by omega
      exact eq _ _
    exact Nat.add_le_add (Nat.mul_le_mul (by decide) ih.2) (Nat.mul_le_mul_right _ (by decide))

-- Exact cost after sharing the length-four grid. A two-level
-- opening costs 312, with identical face charges above it.
private theorem fourPrice (d : Nat) :
    bill 2 12 4 312 d + 576*4^d = 888*12^d ∧
    bill 2 12 4 312 d ≤ bill 2 12 2 24 (d+1) := by
  induction d with
  | zero => rw [bill,bill,bill,next]; decide
  | succ d ih =>
    have size : 2*2^(d+1) = 4*2^d := by rw [Nat.pow_succ',← Nat.mul_assoc]
    have area : (4*2^d*2)*(4*2^d*2) = 64*4^d := by
      rw [Nat.mul_right_comm 4 (2^d) 2, Nat.mul_mul_mul_comm,← Nat.mul_pow]
    rw [bill,bill,next,next,size,area,
      Nat.pow_succ 4,Nat.pow_succ 12,← Nat.mul_assoc 888,← ih.1]
    constructor
    · have eq (x y : Nat) : 12*x+72*(64*y)+576*(y*4) = (x+576*y)*12 := by omega
      exact eq _ _
    exact Nat.add_le_add_right (Nat.mul_le_mul_left _ ih.2) _

-- Attach a program with an arbitrary table, preserving its exact
-- side and cost. The new table can itself be stored at a later level.
private def above (M : MatrixRankDecomposition F R b b b r)
    (A : Arr F k) (space : k ≤ FiniteData.mul b b)
    (x : FixedMatrixProgram k n n n) (ok : FixedMatrixCorrect F R k n n n A x) (d : Nat) :
    let t := n*b^d
    {y : FixedMatrixProgram (tableSize b (r+1)) t t t //
      FixedMatrixCorrect F R (tableSize b (r+1)) t t t
        (coefficientTable F R b b b (r+1) (withTable M A)) y ∧
      cost y = bill b (r+1) n (cost x) d} := by
  let P := withTable M A
  let start := moveTo (redirect r space) x
  have good := move_correct (R := R) A (coefficientTable F R b b b (r+1) P)
    (redirect r space) (readTable M A space) x ok
  let y := liftBlocks P start good d
  have same : cost start = cost x := rename_cost (redirect r space) x.2.1
  exact ⟨y.val,y.property.1,Eq.trans y.property.2 (congrArg (fun c => bill b (r+1) n c d) same)⟩

private def finish (M : MatrixRankDecomposition F R b b b r)
    (A : Arr F k) (space : k ≤ FiniteData.mul b b)
    (x : FixedMatrixProgram k n n n) (ok : FixedMatrixCorrect F R k n n n A x) (d : Nat) :
    let t := n*b^d
    {z : MatrixFormats.MatrixAlgorithm F t t t //
      MatrixFormats.FormalCorrect F R t t t z ∧
      MatrixFormats.algorithmCost F t t t z = bill b (r+1) n (cost x) d} := by
  let y := above M A space x ok d
  let P := withTable M A
  let t := n*b^d
  exact ⟨⟨y.val.1,⟨_,coefficientTable F R b b b (r+1) P,y.val.2.1⟩,
    fun i l => y.val.2.2 ((FiniteData.finProductEquiv t t).2.1 ⟨i,l⟩)⟩,y.property.1,y.property.2⟩

private def threeLevels {w u : Nat} (M : MatrixRankDecomposition F R b b b r)
    (N : MatrixRankDecomposition F R w w w u)
    (inner : tableSize 2 12 ≤ FiniteData.mul w w)
    (outer : tableSize w (u+1) ≤ FiniteData.mul b b) (k j d : Nat) :
    let t := 2*2^k
    let c := bill 2 12 2 24 k
    let side := t*w^j*b^d
    {z : MatrixFormats.MatrixAlgorithm F side side side //
      MatrixFormats.FormalCorrect F R side side side z ∧ MatrixFormats.algorithmCost F side side side z =
        bill b (r+1) (t*w^j) (bill w (u+1) t c j) d} := by
  let P : MatrixRankDecomposition F R 2 2 2 12 :=
    Rectangle.contractedRows R 1 (Rectangle.linearRows R)
  let A := coefficientTable F R 2 2 2 12 P
  let first := liftBlocks P (Middle.terminal _) (Middle.correct R A) k
  let second := above N A inner first.val first.property.1 j
  let B := coefficientTable F R w w w (u+1) (withTable N A)
  let last := finish M B outer second.val second.property.1 d
  refine ⟨last.val,last.property.1,?_⟩
  rw [last.property.2,second.property.2,first.property.2,Middle.count]

-- A shared four-entry opening can be used below both large
-- decomposition tables. Quote it without constructing either table.
private def openingCost : Nat → Nat
  | 0 => 24
  | d+1 => 888*12^d-576*4^d

private theorem openingBounds (k : Nat) :
    4*12^k ≤ openingCost k ∧ openingCost k ≤ bill 2 12 2 24 k := by
  cases k with
  | zero => exact ⟨by decide,Nat.le_refl _⟩
  | succ d =>
    rw [openingCost,← (fourPrice d).1,Nat.add_sub_cancel]
    refine ⟨?_,(fourPrice d).2⟩
    have price := (fourPrice d).1
    have area := Nat.pow_le_pow_left (by decide : 4 ≤ 12) d
    rw [Nat.pow_succ]
    omega

private theorem charge_mono {x y : Nat} (le : x ≤ y) (b r t d : Nat) :
    bill b r t x d ≤ bill b r t y d := by
  induction d with
  | zero => exact le
  | succ d ih => exact Nat.add_le_add_right (Nat.mul_le_mul_left _ ih) _

private def sharedLevels {w u : Nat} (M : MatrixRankDecomposition F R b b b r)
    (N : MatrixRankDecomposition F R w w w u)
    (inner : tableSize 2 12 ≤ FiniteData.mul w w)
    (outer : tableSize w (u+1) ≤ FiniteData.mul b b) (k j d : Nat) :
    let t := 2*2^k
    let c := openingCost k
    let side := t*w^j*b^d
    {z : MatrixFormats.MatrixAlgorithm F side side side //
      MatrixFormats.FormalCorrect F R side side side z ∧ MatrixFormats.algorithmCost F side side side z =
        bill b (r+1) (t*w^j) (bill w (u+1) t c j) d} := by
  cases k with
  | zero => exact threeLevels M N inner outer 0 j d
  | succ k =>
    let P : MatrixRankDecomposition F R 2 2 2 12 :=
      Rectangle.contractedRows R 1 (Rectangle.linearRows R)
    let A := coefficientTable F R 2 2 2 12 P
    let first := liftBlocks P (Middle.fourProgram _) (Middle.fourCorrect R A) k
    let second := above N A inner first.val first.property.1 j
    let B := coefficientTable F R w w w (u+1) (withTable N A)
    let last := finish M B outer second.val second.property.1 d
    dsimp only
    rw [show 2*2^(k+1) = 4*2^k by rw [Nat.pow_succ',← Nat.mul_assoc]]
    refine ⟨last.val,last.property.1,?_⟩
    rw [last.property.2,second.property.2,first.property.2,Middle.fourCost,
      openingCost,← (fourPrice k).1,Nat.add_sub_cancel]

private def joined {w u : Nat} (M : MatrixRankDecomposition F R b b b r)
    (N : MatrixRankDecomposition F R w w w u) (space : tableSize w u ≤ FiniteData.mul b b)
    (j d : Nat) :
    let t := w^j*b^d
    {z : MatrixFormats.MatrixAlgorithm F t t t //
      MatrixFormats.FormalCorrect F R t t t z ∧
      MatrixFormats.algorithmCost F t t t z =
        bill b (r+1) (w^j) (ProgramConstruction.powerCost w w w u j) d} := by
  let A := coefficientTable F R w w w u N
  let x := powerMatrixProgram w w w u j
  let y := finish M A space x (BlockCorrectness.powerMatrixProgramCorrect F R w w w u N j) d
  dsimp only
  rw [← bookPow_eq w j]
  have price : cost x = ProgramConstruction.powerCost w w w u j :=
    BlockProgramCosts.powerMatrixProgramCost w w w u j
  exact ⟨y.val,y.property.1,Eq.trans y.property.2
    (congrArg (fun c => bill b (r+1) (FiniteData.pow w j) c d) price)⟩

-- The innermost level may itself be a power of an admitted
-- convolution prefix. Reuse its entire coefficient table in the
-- added row of N and the resulting table in the added row of M.
private def prefixLevels {w u v z : Nat} (M : MatrixRankDecomposition F R b b b r)
    (N : MatrixRankDecomposition F R w w w u) (P : MatrixRankDecomposition F R v v v z)
    (inner : tableSize v z ≤ FiniteData.mul w w)
    (outer : tableSize w (u+1) ≤ FiniteData.mul b b) (H j d : Nat) :
    let t := v^H
    let c := ProgramConstruction.powerCost v v v z H
    let side := t*w^j*b^d
    {y : MatrixFormats.MatrixAlgorithm F side side side //
      MatrixFormats.FormalCorrect F R side side side y ∧ MatrixFormats.algorithmCost F side side side y =
        bill b (r+1) (t*w^j) (bill w (u+1) t c j) d} := by
  let A := coefficientTable F R v v v z P
  let first := powerMatrixProgram v v v z H
  let second := above N A inner first (BlockCorrectness.powerMatrixProgramCorrect F R v v v z P H) j
  let B := coefficientTable F R w w w (u+1) (withTable N A)
  let last := finish M B outer second.val second.property.1 d
  have price : cost first = ProgramConstruction.powerCost v v v z H :=
    BlockProgramCosts.powerMatrixProgramCost v v v z H
  dsimp only
  rw [← bookPow_eq v H]
  refine ⟨last.val,last.property.1,?_⟩
  rw [last.property.2,second.property.2,price]

private def slots (w u : Nat) := u*(w*w+w*w+w*w)+1

private theorem slots_eq (w u : Nat) : tableSize w u = slots w u := by
  simp only [tableSize,slots,MatrixFormats.inputCount,bookAdd_eq,bookMul_eq]

-- Carry the side and the exact charge through the same recurrence.
-- Neither projection traverses the arithmetic program or its rows.
private def summary (b r t c : Nat) : Nat → Nat × Nat
  | 0 => (t,c)
  | d+1 =>
    let x := summary b r t c d
    (x.1*b,next b r x.1 x.2)

private theorem summary_eq (b r t c d : Nat) :
    summary b r t c d = (t*b^d,bill b r t c d) := by
  induction d with
  | zero => simp only [summary,bill,Nat.pow_zero,Nat.mul_one]
  | succ d ih => rw [summary,ih,bill,Nat.pow_succ,← Nat.mul_assoc]

-- The inner cube changes only the initial cost and the area scale
-- in the outer recurrence. Separate those two contributions, so
-- pricing d levels need not visit the d intermediate programs.
private theorem offset (b r t c d : Nat) :
    bill b r t c d + (t*t)*r^d =
      (t*t)*(powerBill b r d).1 + c*r^d := by
  induction d with
  | zero => simp only [bill,powerBill,Nat.pow_zero,Nat.mul_one,Nat.add_comm]
  | succ d ih =>
    have area : (powerBill b r d).2 = (b*b)^d := by rw [powerBill_eq]
    have faces : 6*r*((t*b^d*b)*(t*b^d*b)) = (t*t)*(6*r*((b*b)^d*(b*b))) := by
      rw [Nat.mul_pow]; ac_rfl
    have scaled := congrArg (fun v => r*v) ih
    rw [Nat.mul_add,Nat.mul_add r ((t*t)*(powerBill b r d).1)] at scaled
    rw [bill,next,Nat.pow_succ r,powerBill]
    dsimp only
    rw [area,faces,Nat.mul_add (t*t),Nat.add_right_comm,Nat.add_right_comm _ ((t*t)*(6*r*_))]
    have f (v : Nat) : v*(r^d*r) = r*(v*r^d) := by ac_rfl
    rw [f,f,scaled,Nat.mul_left_comm r (t*t)]

private def fastSummary (b r t c d : Nat) :=
  let p := r^d
  (t*b^d, (t*t)*(powerBill b r d).1 + c*p - (t*t)*p)

@[local csimp] private theorem summary_fast : @summary = @fastSummary := by
  funext b r t c d
  rw [summary_eq,fastSummary]
  rw [← offset,Nat.add_sub_cancel]

end Mixed

-- A cube carries a symbolic projection of its arithmetic cost.
-- Only the winning comparison demands a polynomial program.
private structure Cube (field : _root_.Application.Field F) where
  side : Nat
  count : Nat
  make : Unit → {z : Atomic.UnrolledProgram field side side side //
    MatrixFormats.algorithmCost F side side side z.algorithm = count}

private def Cube.power (f : Frame field) (j : Nat) : Cube field := by
  let R := (_root_.Application.toBookField field).1
  refine ⟨f.b^j,(powerBill f.b f.rank j).1,fun _ => ?_⟩
  rw [powerBill_eq]
  dsimp only
  let t := FiniteData.pow f.b j
  let code : Atomic.UnrolledProgram field t t t :=
    ⟨@ProgramConstruction.blockPowerAlgorithm F R f.b f.b f.b f.rank f.descend j,
      @ProgramConstruction.blockPowerAlgorithm_correct F R f.b f.b f.b f.rank f.descend j⟩
  have same : f.b^j = t := (bookPow_eq _ _).symm
  rw [same]
  exact ⟨code,ProgramConstruction.BlockProgramCosts.powerMatrixProgramCost f.b f.b f.b f.rank j⟩

private def Cube.middlePower (f : Frame field) (d : Nat) : Cube field := by
  let z := Mixed.summary f.b f.rank 2 24 d
  refine ⟨z.1,z.2,fun _ => ?_⟩
  unfold z
  rw [Mixed.summary_eq]
  exact ⟨⟨(Mixed.withMiddle f.descend d).val,(Mixed.withMiddle f.descend d).property.1⟩,
    (Mixed.withMiddle f.descend d).property.2⟩

private def Cube.restrictedPower (field : _root_.Application.Field F) (d : Nat) :
    {q : Cube field // q.side = 2^(d+1) ∧ q.count ≤ Mixed.bill 2 27 2 24 d} := by
  let R := (_root_.Application.toBookField field).1
  let M := Rectangle.contractedRows R 1 (Rectangle.linearRows R)
  let kernel : Frame field := ⟨2,fun _ => 12,1,fun _ => .inl M⟩
  let q := Cube.middlePower kernel d
  have same : q.side = 2^(d+1) := by
    change (Mixed.summary 2 12 2 24 d).1 = _
    rw [Mixed.summary_eq,Nat.pow_succ']
  let c := 168*12^d-144*4^d
  have price : q.count = c := by
    change (Mixed.summary 2 12 2 24 d).2 = _
    rw [Mixed.summary_eq]
    unfold c
    rw [← (Mixed.contractedCost d).1,Nat.add_sub_cancel]
  refine ⟨⟨q.side,c,fun _ => ?_⟩,same,Nat.le_trans (Nat.le_of_eq price.symm) ?_⟩
  · rw [← price]
    exact q.make ()
  change (Mixed.summary 2 12 2 24 d).2 ≤ _
  rw [Mixed.summary_eq]
  exact (Mixed.contractedCost d).2

-- At binary depth d+2 the first two levels can use the shared
-- four-entry grid. The exact quotation does not build the wires.
private def Cube.fourPower (field : _root_.Application.Field F) (d : Nat) :
    {q : Cube field // q.side = 2^(d+2) ∧ q.count ≤ Mixed.bill 2 12 2 24 (d+1)} := by
  let t := 4*2^d
  let C := 888*12^d-576*4^d
  have value : C = Mixed.bill 2 12 4 312 d := by
    unfold C
    rw [← (Mixed.fourPrice d).1,Nat.add_sub_cancel]
  refine ⟨⟨t,C,fun _ => ?_⟩,?_,Nat.le_trans (Nat.le_of_eq value) (Mixed.fourPrice d).2⟩
  · let R := (_root_.Application.toBookField field).1
    let M : ProgramConstruction.MatrixRankDecomposition F R 2 2 2 12 :=
      Rectangle.contractedRows R 1 (Rectangle.linearRows R)
    let A := ProgramConstruction.BlockPrograms.coefficientTable F R 2 2 2 12 M
    let y := Mixed.liftBlocks M (Mixed.Middle.fourProgram _) (Mixed.Middle.fourCorrect R A) d
    rw [value]
    exact ⟨⟨⟨y.val.1,⟨_,A,y.val.2.1⟩,fun i j => y.val.2.2
      ((FiniteData.finProductEquiv t t).2.1 ⟨i,j⟩)⟩,y.property.1⟩,
      Eq.trans y.property.2 (congrArg (fun c => Mixed.bill 2 12 4 c d) (Mixed.Middle.fourCost _))⟩
  · change 4*2^d = 2^(d+2)
    rw [Nat.add_comm d 2,Nat.pow_add]

private def Cube.sharedPower (field : _root_.Application.Field F) (d : Nat) :
    {q : Cube field // q.side = 2^(d+1) ∧ q.count ≤ Mixed.bill 2 27 2 24 d} := by
  cases d with
  | zero => exact Cube.restrictedPower field 0
  | succ d =>
    let y := Cube.fourPower field d
    exact ⟨y.val,y.property.1,Nat.le_trans y.property.2 (Mixed.contractedCost (d+1)).2⟩

private theorem Cube.sharedCount (field : _root_.Application.Field F) (d : Nat) :
    (Cube.sharedPower field d).val.count = Mixed.openingCost d := by
  cases d <;> rfl

private def Cube.recursive (f : Frame field) (j : Nat) :
    {q : Cube field // q.side = f.b^j ∧ q.count ≤ (Cube.power f j).count} := by
  have original : (Cube.power f j).side = f.b^j := rfl
  by_cases leaf : f.b = 2 ∧ f.rank = 27 ∧ 1 ≤ j
  case neg => exact ⟨Cube.power f j,original,Nat.le_refl _⟩
  cases j with
  | zero => omega
  | succ d =>
    let q := Cube.sharedPower field d
    refine ⟨q.val,by rw [q.property.1,leaf.1],?_⟩
    change q.val.count ≤ (powerBill f.b f.rank (d+1)).1
    rw [powerBill_eq,leaf.1,leaf.2.1]
    apply Nat.le_trans q.property.2
    have pay := Mixed.middlePrice d
    dsimp only
    omega

private def Cube.stack (s : Seed field p) (f : Frame field) (j d : Nat)
    (space : Mixed.slots f.b f.rank ≤ s.b*s.b) : Cube field := by
  let side := f.b^j
  let cost := (powerBill f.b f.rank j).1
  let z := Mixed.summary s.b (s.rank+1) side cost d
  refine ⟨z.1,z.2,fun _ => ?_⟩
  unfold z
  rw [Mixed.summary_eq]
  dsimp only
  by_cases single : d = 0
  · rw [single,Nat.pow_zero,Nat.mul_one,Mixed.bill]
    exact (Cube.power f j).make ()
  have cap : Mixed.tableSize f.b f.rank ≤ FiniteData.mul s.b s.b := by
    rw [Mixed.slots_eq,bookMul_eq]
    exact space
  let q := Mixed.joined s.data f.descend cap j d
  refine ⟨⟨q.val,q.property.1⟩,?_⟩
  unfold cost
  rw [powerBill_eq]
  exact q.property.2

-- A complete binary tower replaces one inner layer. Its table
-- occupies one row of the inner decomposition, which in turn
-- occupies one row of the outer decomposition.
private def Cube.nest (s : Seed field p) (f : Frame field) (Z j d : Nat)
    (live : 0 < Z) (inside : Mixed.slots 2 12 ≤ f.b*f.b)
    (outside : Mixed.slots f.b (f.rank+1) ≤ s.b*s.b) :
    let A := Z
    let t := 2^A*f.b^j
    let c := Mixed.bill f.b (f.rank+1) (2^A) (Mixed.bill 2 12 2 24 (A-1)) j
    {q : Cube field // q.side = t*s.b^d ∧ q.count = Mixed.bill s.b (s.rank+1) t c d} := by
  let A := Z
  let k := A-1
  let C := 168*12^k-144*4^k
  let inner := Mixed.summary f.b (f.rank+1) (2^A) C j
  let outer := Mixed.summary s.b (s.rank+1) inner.1 inner.2 d
  have eq : C = Mixed.bill 2 12 2 24 k := by
    unfold C
    rw [← (Mixed.contractedCost k).1,Nat.add_sub_cancel]
  refine ⟨⟨outer.1,outer.2,fun _ => ?_⟩,?_⟩
  · have pos : 0 < A := live
    have size : 2^A = 2*2^k := by
      rw [← Nat.pow_succ',show k.succ = A by unfold k; omega]
    have small : Mixed.tableSize 2 12 ≤ FiniteData.mul f.b f.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact inside
    have room : Mixed.tableSize f.b (f.rank+1) ≤ FiniteData.mul s.b s.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact outside
    let y := Mixed.threeLevels s.data f.descend small room k j d
    unfold outer inner
    rw [Mixed.summary_eq,Mixed.summary_eq,eq,size]
    exact ⟨⟨y.val,y.property.1⟩,y.property.2⟩
  simp only [outer,inner,Mixed.summary_eq,eq,k,A,and_self]

private def Cube.sharedNest (s : Seed field p) (f : Frame field) (Z j d : Nat)
    (live : 0 < Z) (inside : Mixed.slots 2 12 ≤ f.b*f.b)
    (outside : Mixed.slots f.b (f.rank+1) ≤ s.b*s.b) :
    let A := Z
    let t := 2^A*f.b^j
    let c := Mixed.bill f.b (f.rank+1) (2^A) (Mixed.openingCost (A-1)) j
    {q : Cube field // q.side = t*s.b^d ∧ q.count = Mixed.bill s.b (s.rank+1) t c d} := by
  by_cases unit : Z = 1
  · subst Z
    exact Cube.nest s f 1 j d live inside outside
  let A := Z
  let k := A-1
  let C := Mixed.openingCost k
  let inner := Mixed.summary f.b (f.rank+1) (2^A) C j
  let outer := Mixed.summary s.b (s.rank+1) inner.1 inner.2 d
  refine ⟨⟨outer.1,outer.2,fun _ => ?_⟩,?_⟩
  · have pos : 0 < A := live
    have size : 2^A = 2*2^k := by
      rw [← Nat.pow_succ',show k.succ = A by unfold k; omega]
    have small : Mixed.tableSize 2 12 ≤ FiniteData.mul f.b f.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact inside
    have room : Mixed.tableSize f.b (f.rank+1) ≤ FiniteData.mul s.b s.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact outside
    let y := Mixed.sharedLevels s.data f.descend small room k j d
    unfold outer inner
    rw [Mixed.summary_eq,Mixed.summary_eq,size]
    exact ⟨⟨y.val,y.property.1⟩,y.property.2⟩
  simp only [outer,inner,Mixed.summary_eq,C,k,A,and_self]

private def Cube.prefixPower (s : Seed field p) (f g : Frame field) (H j d : Nat)
    (inside : Mixed.slots g.b g.rank ≤ f.b*f.b)
    (outside : Mixed.slots f.b (f.rank+1) ≤ s.b*s.b) :
    let t := g.b^H*f.b^j
    let c := Mixed.bill f.b (f.rank+1) (g.b^H)
      (ProgramConstruction.powerCost g.b g.b g.b g.rank H) j
    {q : Cube field // q.side = t*s.b^d ∧ q.count = Mixed.bill s.b (s.rank+1) t c d} := by
  let C := (powerBill g.b g.rank H).1
  let inner := Mixed.summary f.b (f.rank+1) (g.b^H) C j
  let outer := Mixed.summary s.b (s.rank+1) inner.1 inner.2 d
  refine ⟨⟨outer.1,outer.2,fun _ => ?_⟩,?_⟩
  · have small : Mixed.tableSize g.b g.rank ≤ FiniteData.mul f.b f.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact inside
    have room : Mixed.tableSize f.b (f.rank+1) ≤ FiniteData.mul s.b s.b := by
      rw [Mixed.slots_eq,bookMul_eq]
      exact outside
    let y := Mixed.prefixLevels s.data f.descend g.descend small room H j d
    unfold outer inner C
    rw [Mixed.summary_eq,Mixed.summary_eq,powerBill_eq]
    exact ⟨⟨y.val,y.property.1⟩,y.property.2⟩
  simp only [outer,inner,C,Mixed.summary_eq,powerBill_eq,and_self]

private def Cube.crop (q : Cube field) (ok : max m (max k n) ≤ q.side) :
    {z : MatrixMultiplicationProgram field m k n // (price z).1+(price z).2 = q.count} := by
  let R := (_root_.Application.toBookField field).1
  by_cases fit : m = q.side ∧ k = q.side ∧ n = q.side
  · obtain ⟨rfl,rfl,rfl⟩ := fit
    let u := q.make ()
    exact ⟨.leaf u.val,Eq.trans (atomic_cost u.val) u.property⟩
  have h := Nat.max_le.mp ok
  have x := NaturalOrder.toBookLE _ _ h.1
  have y := NaturalOrder.toBookLE _ _ (Nat.max_le.mp h.2).1
  have z := NaturalOrder.toBookLE _ _ (Nat.max_le.mp h.2).2
  let u := q.make ()
  let code : Atomic.UnrolledProgram field m k n :=
    ⟨@ProgramConstruction.padAlgorithm F R m k n _ _ _ x y z u.val.algorithm,
      @ProgramConstruction.padAlgorithm_correct F R m k n _ _ _ x y z u.val.algorithm u.val.correct⟩
  refine ⟨.leaf code,?_⟩
  dsimp only [price]
  exact Eq.trans (atomic_cost code)
    (Eq.trans (@ProgramConstruction.padAlgorithm_cost F R m k n _ _ _ x y z u.val.algorithm) u.property)

private structure Bid (field : _root_.Application.Field F) (p a : Nat) where
  cube : Cube field
  covers : a ≤ cube.side
  floor : a ≤ p → p ≤ cube.count

private def Bid.best {a : Nat} (x y : Bid field p a) : Bid field p a :=
  if x.cube.count ≤ y.cube.count then x else y

namespace Mixed

-- Charge the additions to a reserve proportional to the last face.
-- When u ≥ 2*w² the exponential part is exactly the supplied rank.
private def growth (w u : Nat) := max u (2*(w*w))

private theorem coreCost (w u j : Nat) :
    ProgramConstruction.powerCost w w w u j + 12*(w*w)*(w*w)^j ≤
      (1+12*(w*w))*growth w u^j := by
  let a := w*w
  let v := growth w u
  have le : u ≤ v := Nat.le_max_left _ _
  have twice : 2*a ≤ v := Nat.le_max_right _ _
  induction j with
  | zero =>
    change 1 + 12*a*a^0 ≤ (1+12*a)*v^0
    simp only [Nat.pow_zero,Nat.mul_one,Nat.le_refl]
  | succ j ih =>
    have pay : 6*u*(a^j*a) + 12*a*(a^j*a) ≤ v*(12*a*a^j) := by
      have comp : u+2*a ≤ 2*v := by omega
      apply Nat.le_trans _ (Nat.le_of_eq (show (2*v)*(6*(a^j*a)) = v*(12*a*a^j) by
        rw [show 12 = 2*6 by decide]; ac_rfl))
      apply Nat.le_trans _ (Nat.mul_le_mul_right (6*(a^j*a)) comp)
      rw [Nat.add_mul,show 12 = 2*6 by decide]
      exact Nat.le_of_eq (by ac_rfl)
    rw [powerStep,Nat.pow_succ,Nat.pow_succ (growth w u),Nat.add_assoc]
    apply Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_right _ le) pay)
    rw [← Nat.mul_add]
    exact Nat.le_trans (Nat.mul_le_mul_left v ih) (Nat.le_of_eq (by unfold v; ac_rfl))

private theorem towerCost (b r t c L U : Nat)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (d : Nat) :
    bill b r t c d + U*((t*b^d)*(t*b^d)) ≤ (c+U*(t*t))*(b*b*L)^d := by
  induction d with
  | zero => simp only [bill,Nat.pow_zero,Nat.mul_one,Nat.le_refl]
  | succ d ih =>
    let z := t*b^d
    have step : 6*r*((z*b)*(z*b)) + U*((z*b)*(z*b)) ≤ b*b*L*(U*(z*z)) := by
      rw [← Nat.add_mul]
      exact Nat.le_trans (Nat.mul_le_mul_right _ room) (Nat.le_of_eq (by ac_rfl))
    rw [bill,next,Nat.pow_succ b,Nat.pow_succ (b*b*L),← Nat.mul_assoc t,Nat.add_assoc]
    apply Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_right _ enough) step)
    rw [← Nat.mul_add,Nat.mul_comm (b*b*L),← Nat.mul_assoc (c+U*(t*t))]
    exact Nat.mul_le_mul_right _ ih

private theorem bill_floor {r t c : Nat} (hr : 0 < r) (b d : Nat) :
    c ≤ bill b r t c d := by
  induction d with
  | zero => exact Nat.le_refl _
  | succ d ih =>
    exact Nat.le_trans ih (Nat.le_trans (Nat.le_mul_of_pos_left _ hr) (Nat.le_add_right _ _))

private theorem power_floor {w u j : Nat} (hw : 0 < w) (hj : 0 < j) :
    u ≤ ProgramConstruction.powerCost w w w u j := by
  cases j with
  | zero => omega
  | succ j =>
    rw [powerStep]
    exact Nat.le_trans (by omega : u ≤ 6*u) (Nat.le_trans
      (Nat.le_mul_of_pos_right _ (Nat.pow_pos (Nat.mul_pos hw hw))) (Nat.le_add_left _ _))

-- If a first block of side 2^z fits, strip full outer radices
-- until the remaining binary height lies between z and z+bits b.
-- Below the threshold no outer layer is charged.
private def outer (b z a : Nat) (hb : 2 ≤ b) := depth b hb (a/2^z)
private def height (b z a : Nat) (hb : 2 ≤ b) := (a/b^(outer b z a hb)).log2

private theorem windowBits (b z a : Nat) (hb : 2 ≤ b) (ha : 0 < a) :
    let d := outer b z a hb
    let l := height b z a hb
    2^l*b^d ≤ a ∧ a < 2^(l+1)*b^d ∧ (0 < d → z ≤ l) ∧ l ≤ z+bits b := by
  let d := outer b z a hb
  let l := height b z a hb
  have t : 0 < b^d := Nat.pow_pos (by omega)
  have pow : 0 < 2^z := Nat.pow_pos (by decide)
  have bounds : b^d ≤ a ∧ (0 < d → 2^z*b^d ≤ a) ∧ a < (2^z*b)*b^d := by
    by_cases h : 0 < a/2^z
    · have split := window b hb (a/2^z) h
      have lo := (Nat.le_div_iff_mul_le pow).mp split.1
      rw [Nat.mul_comm] at lo
      have hi := (Nat.div_lt_iff_lt_mul pow).mp split.2
      exact ⟨Nat.le_trans (Nat.le_mul_of_pos_left _ pow) lo,fun _ => lo,
        Nat.lt_of_lt_of_eq hi (by unfold d outer; ac_rfl)⟩
    have small : a < 2^z := Nat.lt_of_not_ge fun ge =>
      h ((Nat.one_le_div_iff pow).mpr ge)
    have eq : d = 0 := by
      unfold d outer
      rw [depth,dite_eq_left (by omega : a/2^z < b)]
    simp only [eq,Nat.pow_zero,Nat.mul_one]
    exact ⟨ha,by omega,Nat.lt_of_lt_of_le small (Nat.le_mul_of_pos_right _ (by omega))⟩
  have pos := (Nat.one_le_div_iff t).mpr bounds.1
  have low := Nat.log2_self_le (Nat.ne_of_gt pos)
  refine ⟨(Nat.le_div_iff_mul_le t).mp low,(Nat.div_lt_iff_lt_mul t).mp Nat.lt_log2_self,
    fun hd => (Nat.le_log2 (Nat.ne_of_gt pos)).mpr ((Nat.le_div_iff_mul_le t).mpr (bounds.2.1 hd)),?_⟩
  apply Nat.le_of_not_gt
  intro h
  have cap : 2^z*b ≤ 2^l := Nat.le_trans (Nat.mul_le_mul_left _ (fitsBits b)) (by
    rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by decide) (Nat.le_of_lt h))
  exact Nat.not_le_of_lt ((Nat.div_lt_iff_lt_mul t).mpr bounds.2.2) (Nat.le_trans cap low)

private def stages (w l : Nat) := l/w.log2+1
private def credit (p l : Nat) := l*(p+1)/(4*p)
private def excess (p w u : Nat) := bits (growth w u) - (2*w.log2+credit p w.log2)

private theorem stageBounds {w : Nat} (hw : 2 ≤ w) (l : Nat) :
    l+1 ≤ w.log2*stages w l ∧ w.log2*stages w l ≤ l+w.log2 := by
  have pos : 0 < w.log2 := (Nat.le_log2 (by omega : w ≠ 0)).mpr hw
  unfold stages
  rw [Nat.mul_comm]
  exact ⟨(Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _),
    by rw [Nat.succ_mul]; exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _⟩

private theorem credit_le {p w : Nat} (hp : 1 ≤ p) (l : Nat) :
    credit p w.log2 * stages w l ≤ credit p l + credit p w.log2 := by
  have h : credit p w.log2 * (4*p) ≤ w.log2*(p+1) := Nat.div_mul_le_self _ _
  unfold stages
  rw [Nat.mul_succ]
  apply Nat.add_le_add_right
  apply (Nat.le_div_iff_mul_le (by omega : 0 < 4*p)).mpr
  rw [Nat.mul_right_comm]
  apply Nat.le_trans (Nat.mul_le_mul_right _ h)
  rw [Nat.mul_right_comm]
  exact Nat.mul_le_mul_right _ (Nat.mul_div_le _ _)

private def innerBits (p w u J : Nat) :=
  4+2*bits w+2*w.log2+credit p w.log2+excess p w u*J

private def outerBits (p w U J z : Nat) :=
  bits U+2*(w.log2+J) - credit p z

private theorem coreReserve {w : Nat} (hw : 2 ≤ w) (u j : Nat) :
    ProgramConstruction.powerCost w w w u j + w^j*w^j ≤
      2^(4+2*bits w+bits (growth w u)*j) := by
  have pos : 1 ≤ w*w := Nat.mul_pos (by omega) (by omega)
  have area : w^j*w^j ≤ 12*(w*w)*(w*w)^j := by
    rw [← Nat.mul_pow]
    exact Nat.le_mul_of_pos_left _ (by omega)
  apply Nat.le_trans (Nat.add_le_add_left area _)
  apply Nat.le_trans (coreCost w u j)
  rw [Nat.pow_add _ _ (_*j),Nat.pow_mul 2 (bits (growth w u))]
  apply Nat.mul_le_mul _ (Nat.pow_le_pow_left (fitsBits (growth w u)) j)
  rw [Nat.pow_add,Nat.mul_comm 2 (bits w),Nat.pow_mul,Nat.pow_two]
  exact Nat.le_trans (show 1+12*(w*w) ≤ 16*(w*w) by omega)
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul (fitsBits w) (fitsBits w)))

-- The greatest binary height whose excess (3 per doubling) fits
-- the area of a complete inner level. The rational brackets only
-- accelerate the integer comparisons, which settle the exact height.
private def lastHeight (A lo hi : Nat) (low : 3^lo ≤ 4^A) (high : 4^A < 3^hi) :
    {k : Nat // 3^k ≤ 4^A ∧ 4^A < 3^(k+1)} := by
  by_cases done : hi ≤ lo+1
  · exact ⟨lo,low,Nat.lt_of_lt_of_le high (Nat.pow_le_pow_right (by decide) done)⟩
  let m := (lo+hi)/2
  by_cases fit : 3^m ≤ 4^A
  · exact lastHeight A m hi fit high
  exact lastHeight A lo m low (Nat.lt_of_not_ge fit)
termination_by hi-lo
decreasing_by all_goals omega

set_option exponentiation.threshold 1024 in
private def binaryHeight (A : Nat) :
    {k : Nat // 3^k ≤ 4^A ∧ ∀ j, 3^j ≤ 4^A → j ≤ k} := by
  let lo := (612*A)/485
  let hi := (665*A)/527+1
  have low : 3^lo ≤ 4^A := by
    apply (Nat.pow_le_pow_iff_left (by decide : (485:Nat) ≠ 0)).mp
    rw [← Nat.pow_mul,← Nat.pow_mul,Nat.mul_comm A]
    have le : lo*485 ≤ 612*A := Nat.div_mul_le_self _ _
    apply Nat.le_trans (Nat.pow_le_pow_right (by decide) le)
    rw [Nat.pow_mul,Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  have high : 4^A < 3^hi := by
    apply Nat.lt_of_not_ge
    intro wrong
    have get := Nat.pow_le_pow_left wrong 527
    rw [← Nat.pow_mul,← Nat.pow_mul,Nat.mul_comm A,Nat.pow_mul 4] at get
    have h : 665*A < hi*527 := (Nat.div_lt_iff_lt_mul (by decide : 0 < 527)).mp
      (Nat.lt_succ_self _)
    have bad := Nat.le_trans get (Nat.pow_le_pow_left (by decide : 4^527 ≤ 3^665) A)
    rw [← Nat.pow_mul] at bad
    have strict : 3^(665*A) < 3^(665*A+1) := by
      have pos : 0 < 3^(665*A) := Nat.pow_pos (by decide)
      rw [Nat.pow_succ]
      omega
    exact Nat.not_le_of_gt strict (Nat.le_trans (Nat.pow_le_pow_right (by decide) h) bad)
  let k := lastHeight A lo hi low high
  refine ⟨k.val,k.property.1,fun j paid => Nat.le_of_not_gt fun more => ?_⟩
  exact Nat.not_le_of_gt k.property.2 (Nat.le_trans (Nat.pow_le_pow_right (by decide) more) paid)

private theorem heightArea {h A : Nat} (pay : 3^h ≤ 4^A) :
    12^h ≤ 2^(2*h+2*A) := by
  rw [show 12 = 4*3 by decide,Nat.mul_pow,Nat.pow_add,Nat.pow_mul,Nat.pow_mul]
  exact Nat.mul_le_mul_left _ pay

-- Replace the bottom inner power by an actual binary tower of
-- height Z. Its area scales the remaining bill, while the extra A
-- bits of input contribute a full credit at the target precision.
private theorem prepaidCore {w Z : Nat} (hw : 2 ≤ w) (pos : 0 < Z) (room : 3^Z ≤ 4^w.log2) (u j : Nat) :
    let t := 2^Z
    let c := bill 2 12 2 24 (Z-1)
    bill w u t c j+(t*w^j)*(t*w^j) ≤
      2^(2*Z+1+(4+2*bits w+bits (growth w u)*j)) := by
  let t := 2^Z
  let c := bill 2 12 2 24 (Z-1)
  let C := ProgramConstruction.powerCost w w w u j
  let B := 4+2*bits w+bits (growth w u)*j
  have eq : (t*w^j)*(t*w^j) = (t*t)*(w^j*w^j) := by ac_rfl
  have account := offset w u t c j
  rw [powerBill_eq] at account
  have price : bill w u t c j ≤ (t*t)*C+c*u^j :=
    Nat.le_trans (Nat.le_add_right _ _) (Nat.le_of_eq account)
  have cheap : c ≤ 2^(2*Z+(4+2*bits w)) := by
    have low := (contractedCost (Z-1)).1
    have step : c ≤ 168*12^(Z-1) := Nat.le_trans (Nat.le_add_right _ _) (Nat.le_of_eq low)
    have scale : 3^(Z-1) ≤ 4^w.log2 :=
      Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.sub_le _ _)) room
    apply Nat.le_trans (Nat.le_trans step (Nat.mul_le_mul (by decide : 168 ≤ 2^8)
      (heightArea scale))) _
    rw [← Nat.pow_add]
    unfold bits
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have small : c*u^j ≤ 2^(2*Z+B) := by
    have up : u ≤ 2^bits (growth w u) := Nat.le_trans (Nat.le_max_left _ _) (fitsBits _)
    apply Nat.le_trans (Nat.mul_le_mul cheap (Nat.pow_le_pow_left up j))
    rw [← Nat.pow_mul,← Nat.pow_add,Nat.add_assoc]
    exact Nat.le_refl _
  have big : (t*t)*(C+w^j*w^j) ≤ 2^(2*Z+B) := by
    rw [Nat.pow_add,Nat.mul_comm 2 Z,Nat.pow_mul,Nat.pow_two]
    exact Nat.mul_le_mul_left _ (coreReserve hw u j)
  dsimp only
  rw [eq]
  apply Nat.le_trans (Nat.add_le_add_right price _)
  rw [Nat.add_right_comm,← Nat.mul_add]
  apply Nat.le_trans (Nat.add_le_add big small)
  rw [← Nat.two_mul,← Nat.pow_succ',Nat.add_right_comm (2*Z)]
  exact Nat.le_refl _

private theorem prepaidCredit {p : Nat} (hp : 1 ≤ p) (a b : Nat) :
    credit p a+credit p b ≤ credit p (a+b) := by
  apply (Nat.le_div_iff_mul_le (by omega : 0 < 4*p)).mpr
  rw [Nat.add_mul,Nat.add_mul]
  exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)

private theorem coreBits {p w u l J : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (le : stages w l ≤ J) :
    ProgramConstruction.powerCost w w w u (stages w l) ≤
      2^(innerBits p w u J + (2*l+credit p l)) := by
  let j := stages w l
  apply Nat.le_trans (Nat.le_trans (Nat.le_add_right _ _) (coreReserve hw u j))
  apply Nat.pow_le_pow_right (by decide)
  have step : bits (growth w u) ≤ 2*w.log2+credit p w.log2+excess p w u := by
    unfold excess
    omega
  have h := Nat.mul_le_mul_right j step
  rw [Nat.add_mul _ (excess p w u),Nat.add_mul (2*w.log2),Nat.mul_assoc] at h
  have e := Nat.mul_le_mul_left (excess p w u) le
  have low := credit_le (w := w) hp l
  have high := (stageBounds hw l).2
  unfold innerBits
  unfold j at *
  omega

private theorem overheadBits {p w l J z : Nat} (hw : 2 ≤ w)
    (le : stages w l ≤ J) (large : z ≤ l) (U : Nat) :
    U*(w^stages w l*w^stages w l) ≤ 2^(outerBits p w U J z + (2*l+credit p l)) := by
  let j := stages w l
  have width : w^j ≤ 2^(l+(w.log2+J)) := by
    apply Nat.le_trans (Nat.pow_le_pow_left (fitsBits w) j)
    rw [← Nat.pow_mul]
    have h := (stageBounds hw l).2
    apply Nat.pow_le_pow_right (by decide)
    unfold bits j
    rw [Nat.succ_mul]
    omega
  apply Nat.le_trans (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width))
  rw [← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have mono : credit p z ≤ credit p l := Nat.div_le_div_right (Nat.mul_le_mul_right _ large)
  unfold outerBits
  omega

private def boundary (p b w u U z : Nat) :=
  let J := stages w (z+bits b)
  max (innerBits p w u J) (outerBits p w U J z) + 1

private theorem liftRate {p b L l a d c K : Nat}
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (pay : c ≤ (2^K*2^(2*l+credit p l))*(b*b*L)^d) :
    c^(4*p) ≤ (2^K)^(4*p)*a^(9*p+1) := by
  have binary : (2^(2*l+credit p l))^(4*p) ≤ (2^l)^(9*p+1) := by
    rw [← Nat.pow_mul,← Nat.pow_mul,Nat.add_mul,Nat.mul_comm 2 l,Nat.mul_assoc,
      show 9*p+1 = 2*(4*p)+(p+1) by omega,Nat.mul_add l]
    exact Nat.pow_le_pow_right (by decide) (Nat.add_le_add_left (Nat.div_mul_le_self _ _) _)
  have growth : ((b*b*L)^d)^(4*p) ≤ (b^d)^(9*p+1) := by
    rw [← Nat.pow_mul,Nat.mul_comm d,Nat.pow_mul,← Nat.pow_mul b,Nat.mul_comm d,Nat.pow_mul b]
    apply Nat.pow_le_pow_left
    rw [Nat.mul_pow,← Nat.pow_two,← Nat.pow_mul,show 9*p+1 = 2*(4*p)+(p+1) by omega,
      Nat.pow_add b (2*(4*p))]
    exact Nat.mul_le_mul_left _ rate
  apply Nat.le_trans (Nat.pow_le_pow_left pay _)
  rw [Nat.mul_assoc,Nat.mul_pow,Nat.mul_pow (2^(2*l+credit p l))]
  apply Nat.mul_le_mul_left
  exact Nat.le_trans (Nat.mul_le_mul binary growth) (by
    rw [← Nat.mul_pow]; exact Nat.pow_le_pow_left low _)

private theorem mixedRate {p b w u r U z a l d L : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → z ≤ l) (range : l ≤ z+bits b) :
    let j := stages w l
    let cost := bill b r (w^j) (ProgramConstruction.powerCost w w w u j) d
    cost^(4*p) ≤ (2^boundary p b w u U z)^(4*p)*a^(9*p+1) := by
  let j := stages w l
  let J := stages w (z+bits b)
  let t := w^j
  let c := ProgramConstruction.powerCost w w w u j
  let k := max (innerBits p w u J) (outerBits p w U J z)
  have le : j ≤ J := Nat.succ_le_succ (Nat.div_le_div_right range)
  have first : c ≤ 2^(k+(2*l+credit p l)) :=
    Nat.le_trans (coreBits hp hw le) (Nat.pow_le_pow_right (by decide)
      (Nat.add_le_add_right (Nat.le_max_left _ _) _))
  have pay : bill b r t c d ≤ (2^(k+1)*2^(2*l+credit p l))*(b*b*L)^d := by
    by_cases empty : d = 0
    · rw [empty,bill,Nat.pow_zero,Nat.mul_one,← Nat.pow_add]
      exact Nat.le_trans first (Nat.pow_le_pow_right (by decide) (by omega))
    have extra : U*(t*t) ≤ 2^(k+(2*l+credit p l)) :=
      Nat.le_trans (overheadBits hw le (above (by omega)) U) (Nat.pow_le_pow_right (by decide)
        (Nat.add_le_add_right (Nat.le_max_right _ _) _))
    apply Nat.le_trans (Nat.le_trans (Nat.le_add_right _ _) (towerCost b r t c L U enough room d))
    apply Nat.mul_le_mul_right
    apply Nat.le_trans (Nat.add_le_add first extra)
    rw [← Nat.two_mul, Nat.pow_add 2 k (2*l+credit p l), Nat.pow_succ 2 k]
    exact Nat.le_of_eq (by ac_rfl)
  exact liftRate rate low pay

-- Stop at the last full inner power. Only the remaining height h
-- is paid at the cubic rate.
private def innerCap (p w u J : Nat) := 4+2*bits w+excess p w u*J-credit p w.log2
private def outerCap (p U J z : Nat) := bits U+2*J-credit p z
private def firstCap (w u : Nat) := 4+2*bits w+bits (growth w u)

private def panelBits (p b w u U z : Nat) :=
  let A := w.log2
  let J := (z+bits b)/A
  max (firstCap w u) (max (innerCap p w u J) (outerCap p U J z)+A+4)

private def panelSwitch (p b w u U : Nat) :=
  let A := w.log2
  let q := 4*p
  let slope := excess p w u*q + A*(p+1) - 2*q
  let top := bits U*q + (bits b+1)*(p+1) - (4+2*bits w-credit p A)*q - A*(p+1)
  let J := ceilRatio top slope
  let hi := max A ((J+1)*A-(bits b+1))
  let lo := max A (hi-A)
  if panelBits p b w u U lo ≤ panelBits p b w u U hi then lo else hi

private theorem panelSwitch_ge (p b w u U : Nat) : w.log2 ≤ panelSwitch p b w u U := by
  unfold panelSwitch
  dsimp only
  split <;> exact Nat.le_max_left _ _

private theorem innerPanel {p w l j h J : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (eq : w.log2*j+h = l) (small : h < w.log2) (le : j ≤ J) (u : Nat) :
    (2^(h+1))^3 * (ProgramConstruction.powerCost w w w u j + w^j*w^j) ≤
      2^(innerCap p w u J+w.log2+3+(2*l+credit p l)) := by
  apply Nat.le_trans (Nat.mul_le_mul_left _ (coreReserve hw u j))
  rw [← Nat.pow_mul,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  -- Recover the fractional rate on the residual height too. At
  -- most A-h more bits are needed to complete the next inner level.
  have share : credit p w.log2*(j+1) - (w.log2-h) ≤ credit p l := by
    have paid : credit p w.log2*(4*p) ≤ w.log2*(p+1) := Nat.div_mul_le_self _ _
    have level := Nat.mul_le_mul_right (j+1) paid
    have edge : w.log2*(j+1) = l+(w.log2-h) := by rw [Nat.mul_succ]; omega
    rw [Nat.mul_right_comm,Nat.mul_right_comm w.log2,edge,Nat.add_mul] at level
    have gap := Nat.mul_le_mul_left (w.log2-h) (show p+1 ≤ 4*p by omega)
    apply (Nat.le_div_iff_mul_le (by omega : 0 < 4*p)).mpr
    rw [Nat.sub_mul]
    omega
  rw [Nat.mul_succ] at share
  have step : bits (growth w u) ≤ 2*w.log2+credit p w.log2+excess p w u := by
    unfold excess
    omega
  have step' := Nat.mul_le_mul_right j step
  rw [Nat.add_mul,Nat.add_mul,Nat.mul_assoc] at step'
  have extra := Nat.mul_le_mul_left (excess p w u) le
  unfold innerCap
  omega

private theorem outerPanel {p w l j h J z : Nat}
    (eq : w.log2*j+h = l) (small : h < w.log2) (le : j ≤ J) (large : z ≤ l) (U : Nat) :
    (2^(h+1))^3 * (U*(w^j*w^j)) ≤ 2^(outerCap p U J z+w.log2+3+(2*l+credit p l)) := by
  have width := Nat.pow_le_pow_left (fitsBits w) j
  apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width)))
  rw [← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have mono : credit p z ≤ credit p l := Nat.div_le_div_right (Nat.mul_le_mul_right _ large)
  unfold outerCap bits
  have expand : (w.log2+1)*j = w.log2*j+j := Nat.succ_mul _ _
  omega

-- Exact integer minimization of a rising affine budget against
-- a budget falling by a rational amount per complete inner level.
private def falling (B A P Q i : Nat) := B+2*i - ((A*i+A)*P/Q)

private theorem falling_order {B A P Q i j : Nat} (q : 0 < Q) (le : i ≤ j) :
    (2*Q ≤ A*P → falling B A P Q j ≤ falling B A P Q i) ∧
    (A*P ≤ 2*Q → falling B A P Q i ≤ falling B A P Q j) := by
  let u := (A*i+A)*P
  let v := (A*j+A)*P
  have xi : v = u + A*P*(j-i) := by
    unfold v u
    rw [Nat.mul_right_comm A P, Nat.mul_sub]
    rw [Nat.add_mul, Nat.add_mul, Nat.sub_mul]
    have h := Nat.mul_le_mul_right P (Nat.mul_le_mul_left A le)
    omega
  have add (t : Nat) : (u+t*Q)/Q = u/Q+t := by
    rw [Nat.mul_comm t,Nat.add_mul_div_left _ _ q]
  have eq : 2*(j-i) = 2*j-2*i := by omega
  unfold falling
  constructor
  · intro rate
    have paid := Nat.mul_le_mul_right (j-i) rate
    rw [Nat.mul_right_comm] at paid
    have h : (u+2*(j-i)*Q)/Q ≤ v/Q := Nat.div_le_div_right (by omega)
    rw [add] at h
    unfold u v at h
    omega
  intro rate
  have paid := Nat.mul_le_mul_right (j-i) rate
  rw [Nat.mul_right_comm 2] at paid
  have h : v/Q ≤ (u+2*(j-i)*Q)/Q := Nat.div_le_div_right (by omega)
  rw [add] at h
  unfold u v at h
  omega

private theorem crossing {A P Q : Nat} (q : 0 < Q) (fast : 2*Q < A*P)
    (C E B i : Nat) :
    falling B A P Q i ≤ C+E*i ↔ B*Q-C*Q-A*P ≤ (E*Q+A*P-2*Q)*i := by
  have rise : 2*Q*i ≤ A*P*i := Nat.mul_le_mul_right _ (Nat.le_of_lt fast)
  unfold falling
  rw [Nat.sub_le_iff_le_add,Nat.add_comm (C+E*i),← Nat.sub_le_iff_le_add,
    Nat.le_div_iff_mul_le q,Nat.sub_mul,Nat.add_mul,Nat.add_mul,Nat.add_mul,
    Nat.mul_right_comm 2 i,Nat.mul_right_comm E i,Nat.mul_right_comm A i,
    Nat.sub_mul,Nat.add_mul]
  constructor <;> intro h <;> omega

private def balanceLevels (C E B A P Q : Nat) (q : 0 < Q) :
    let price := fun i => max (C+E*i) (falling B A P Q i)
    {i : Nat // 1 ≤ i ∧ ∀ j, 1 ≤ j → price i ≤ price j} := by
  let f := fun i => C+E*i
  let g := falling B A P Q
  let price := fun i => max (f i) (g i)
  have up (i j : Nat) (le : i ≤ j) : f i ≤ f j :=
    Nat.add_le_add_left (Nat.mul_le_mul_left _ le) _
  by_cases slow : A*P ≤ 2*Q
  · exact ⟨1,Nat.le_refl _,fun j le => Nat.max_le.mpr
      ⟨Nat.le_trans (up 1 j le) (Nat.le_max_left _ _),Nat.le_trans
        ((falling_order q le).2 slow) (Nat.le_max_right _ _)⟩⟩
  have fast := Nat.lt_of_not_ge slow
  let top := B*Q-C*Q-A*P
  let slope := E*Q+A*P-2*Q
  let cut := ceilRatio top slope
  let hi := max 1 cut
  let lo := max 1 (hi-1)
  let i := if price lo ≤ price hi then lo else hi
  have choose : 1 ≤ i ∧ price i ≤ price lo ∧ price i ≤ price hi := by
    unfold i
    split
    · rename_i le
      exact ⟨Nat.le_max_left _ _,Nat.le_refl _,le⟩
    rename_i lt
    exact ⟨Nat.le_max_left _ _,Nat.le_of_not_ge lt,Nat.le_refl _⟩
  refine ⟨i,choose.1,?_⟩
  intro j hj
  have div := ceil_spec (v := top) (by unfold slope; omega : 0 < slope)
  by_cases right : hi ≤ j
  · have h : g hi ≤ f hi := by
      apply (crossing q fast C E B hi).mpr
      rw [Nat.mul_comm _ hi]
      exact Nat.le_trans div.1 (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))
    have le := Nat.le_trans (up hi j right) (Nat.le_max_left (f j) (g j))
    exact Nat.le_trans choose.2.2 (Nat.max_le.mpr ⟨le,Nat.le_trans h le⟩)
  have low : j ≤ lo ∧ lo < cut := by
    unfold lo hi
    unfold hi at right
    constructor <;> omega
  have h : f lo ≤ g lo := by
    apply Nat.le_of_not_ge
    intro wrong
    have edge := (crossing q fast C E B lo).mp wrong
    rw [Nat.mul_comm _ lo] at edge
    exact Nat.not_le_of_gt low.2 (div.2 lo edge)
  have dec : g lo ≤ g j := (falling_order q low.1).1 (Nat.le_of_lt fast)
  have le := Nat.le_trans dec (Nat.le_max_right (f j) (g j))
  exact Nat.le_trans choose.2.1 (Nat.max_le.mpr ⟨Nat.le_trans h le,le⟩)

private def riseBase (p b w u : Nat) :=
  4+2*bits w-credit p w.log2+excess p w u*(bits b/w.log2)

private def outerBase (p b w U : Nat) :=
  bits U + if 2*(4*p) ≤ w.log2*(p+1) then 0 else 2*(bits b/w.log2)

private def levelCost (p b w u U i : Nat) :=
  let left := riseBase p b w u+excess p w u*i
  let right := falling (outerBase p b w U) w.log2 (p+1) (4*p) i
  max (firstCap w u) (max left right + w.log2+4)

-- The cutoff is 2^(i*A), with A the binary height of the inner
-- side. The choice minimizes this bound over every positive i.
private def leastLevel {p : Nat} (hp : 1 ≤ p) (b w u U : Nat) :
    {i : Nat // 1 ≤ i ∧ ∀ j, 1 ≤ j → levelCost p b w u U i ≤ levelCost p b w u U j} := by
  let o := balanceLevels (riseBase p b w u) (excess p w u)
    (outerBase p b w U) w.log2 (p+1) (4*p) (by omega)
  refine ⟨o.val,o.property.1,fun j hj => Nat.max_le.mpr ⟨Nat.le_max_left _ _,?_⟩⟩
  exact Nat.le_trans (Nat.add_le_add_right (Nat.add_le_add_right (o.property.2 j hj) _) _)
    (Nat.le_max_right _ _)

private theorem creditGap {p l x t : Nat} (hp : 1 ≤ p) (h : x ≤ l+t) :
    credit p x ≤ credit p l + t := by
  have extra := Nat.mul_le_mul_left t (by omega : p+1 ≤ 4*p)
  have add : (l*(p+1)+t*(4*p))/(4*p) = credit p l+t := by
    rw [Nat.mul_comm t,Nat.add_mul_div_left _ _ (by omega : 0 < 4*p)]
    rfl
  rw [← add]
  have bound := Nat.mul_le_mul_right (p+1) h
  rw [Nat.add_mul] at bound
  exact Nat.div_le_div_right (by omega)

-- At the end of an inner level the residual work is largest.
-- Counting its height and the rate allowance at that same point
-- avoids charging for a full level at the very start of the range.
private theorem levelOuter {p w b l j h i : Nat} (hp : 1 ≤ p)
    (eq : w.log2*j+h = l) (small : h < w.log2)
    (le : j ≤ i+bits b/w.log2) (large : w.log2*i ≤ l) (U : Nat) :
    (2^(h+1))^3 * (U*(w^j*w^j)) ≤
      2^(falling (outerBase p b w U) w.log2 (p+1) (4*p) i + w.log2+3+(2*l+credit p l)) := by
  let A := w.log2
  have after : i ≤ j := by
    apply Nat.le_of_not_gt
    intro earlier
    have later := Nat.mul_le_mul_left w.log2 earlier
    rw [Nat.mul_succ] at later
    omega
  have gap : credit p (w.log2*j+w.log2) ≤ credit p l + (w.log2-h) :=
    creditGap hp (by omega)
  have budget : bits U+2*j ≤ falling (outerBase p b w U) A (p+1) (4*p) i +
      credit p (A*j+A) := by
    by_cases speed : 2*(4*p) ≤ w.log2*(p+1)
    · have order : falling (bits U) A (p+1) (4*p) j ≤ falling (bits U) A (p+1) (4*p) i :=
        (falling_order (by omega) after).1 speed
      simp only [outerBase,ite_eq_left speed,Nat.add_zero]
      exact Nat.sub_le_iff_le_add.mp order
    have mono : credit p (A*i+A) ≤ credit p (A*j+A) := Nat.div_le_div_right
      (Nat.mul_le_mul_right _ (Nat.add_le_add_right (Nat.mul_le_mul_left _ after) _))
    simp only [outerBase,ite_eq_right speed,falling]
    unfold credit at *
    omega
  have width := Nat.pow_le_pow_left (fitsBits w) j
  apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width)))
  rw [← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have expand : bits w*j = w.log2*j+j := Nat.succ_mul _ _
  unfold A at budget
  omega

-- Rounding an arbitrary cutoff down to an inner level does not
-- increase its inner budget. Even for a slow decrease of the outer
-- term, the extra levels charged below fit the old panel budget.
private theorem level_le_panel {p w z : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w) (hz : w.log2 ≤ z)
    (b u U : Nat) :
    levelCost p b w u U (leastLevel hp b w u U).val ≤ panelBits p b w u U z := by
  let A := w.log2
  let i := z/A
  let J := (z+bits b)/A
  have pos : 0 < A := (Nat.le_log2 (by omega : w ≠ 0)).mpr hw
  apply Nat.le_trans ((leastLevel hp b w u U).property.2 i ((Nat.one_le_div_iff pos).mpr hz))
  have left : i+bits b/A ≤ J := by
    have h := Nat.div_le_div_right (c := A) (Nat.add_le_add_right (Nat.mul_div_le z A) (bits b))
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ pos, Nat.add_comm] at h
    exact h
  have more : credit p z ≤ credit p (A*i+A) := by
    have h : z < (i+1)*A := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
    rw [Nat.succ_mul,Nat.mul_comm i] at h
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_of_lt h))
  have cap : credit p A ≤ A := by
    have h := creditGap (l := 0) (x := A) (t := A) hp (by omega)
    simpa [credit] using h
  have inner : riseBase p b w u+excess p w u*i ≤ innerCap p w u J := by
    have h := Nat.mul_le_mul_left (excess p w u) left
    rw [Nat.mul_add] at h
    unfold riseBase innerCap
    have width : bits w = A+1 := rfl
    unfold A at *
    omega
  have outer : falling (outerBase p b w U) A (p+1) (4*p) i ≤ outerCap p U J z := by
    unfold outerBase falling outerCap
    apply Nat.le_trans _ (Nat.sub_le_sub_left more _)
    apply Nat.sub_le_sub_right
    split
    · rw [Nat.add_zero]
      exact Nat.add_le_add_left (Nat.mul_le_mul_left 2 (Nat.le_trans (Nat.le_add_right _ _) left)) _
    rw [Nat.add_assoc, Nat.add_comm (2*(bits b/w.log2)), ← Nat.mul_add]
    exact Nat.add_le_add_left (Nat.mul_le_mul_left 2 left) _
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,Nat.le_trans (Nat.add_le_add_right
    (Nat.add_le_add_right (Nat.max_le.mpr ⟨Nat.le_trans inner (Nat.le_max_left _ _),
      Nat.le_trans outer (Nat.le_max_right _ _)⟩) _) _) (Nat.le_max_right _ _)⟩

-- Keep the slope in units of 1/(4p) until the last ceiling.
-- The final inner level ends at B mod A. All earlier levels end
-- at A-1. Only these two endpoints can maximize a rising budget.
private def fringe (A B E H : Nat) :=
  max (E*(B/A)+H*(B%A)) (E*(B/A-1)+H*(A-1))

private theorem fringe_bound {A B j h i : Nat} (small : h < A) (width : A ≤ B)
    (bound : A*j+h ≤ A*i+B) (E H : Nat) :
    E*j+H*h ≤ fringe A B E H + E*i := by
  have pos : 0 < A := by omega
  have cover := Nat.div_add_mod B A
  have le : j ≤ i+B/A := by
    have c : j ≤ (A*i+B)/A := (Nat.le_div_iff_mul_le pos).mpr
      (by rw [Nat.mul_comm]; omega)
    rw [Nat.add_comm,Nat.add_mul_div_left _ _ pos,Nat.add_comm] at c
    exact c
  unfold fringe
  by_cases top : j = i+B/A
  · subst j
    rw [Nat.mul_add] at bound
    have tail := Nat.mul_le_mul_left H (show h ≤ B%A by omega)
    rw [Nat.mul_add]
    omega
  have full := (Nat.one_le_div_iff pos).mpr width
  have lead := Nat.mul_le_mul_left E (show j ≤ i+(B/A-1) by omega)
  rw [Nat.mul_add] at lead
  have tail := Nat.mul_le_mul_left H (show h ≤ A-1 by omega)
  omega

private def wedge (C E B D i : Nat) := max (C+E*i) (B-D*i)

private def meet (C E B D : Nat) :
    {i : Nat // 1 ≤ i ∧ ∀ j, 1 ≤ j → wedge C E B D i ≤ wedge C E B D j} := by
  let o := balanceLevels C E (B+(D+2)) (D+2) 1 1 (by decide)
  have price (j : Nat) : max (C+E*j) (falling (B+(D+2)) (D+2) 1 1 j) = wedge C E B D j := by
    unfold falling wedge
    rw [Nat.div_one,Nat.mul_one,Nat.add_mul D]
    omega
  refine ⟨o.val,o.property.1,?_⟩
  intro j hj
  rw [← price,← price]
  exact o.property.2 j hj

private def overrun (p w u : Nat) :=
  let A := w.log2
  max ((4*p)*bits (growth w u)) ((4*p)*(2*A+2)) -
    ((4*p)*2*A+(p+1)*A)

private def fall (p w : Nat) := (p+1)*w.log2 - 2*(4*p)
private def intercept (p b w u U : Nat) :=
  let Q := 4*p
  let first := Q*(4+2*bits w+3)
  let reserve := if (p+1)*w.log2 < 2*Q then Q*(bits U+3) else 0
  max first reserve + fringe w.log2 (max w.log2 (bits b)) (overrun p w u) (Q-(p+1))

private def reserveIntercept (p w U : Nat) :=
  4*p*(bits U+3)+(4*p-(p+1))*(w.log2-1)

private def scaled (p b w u U i : Nat) :=
  wedge (intercept p b w u U) (overrun p w u) (reserveIntercept p w U) (fall p w) i

private def scaledBits (p b w u U i : Nat) :=
  ceilRatio (scaled p b w u U i) (4*p)

private def exactLimit (p b w u U i : Nat) :=
  max (firstCap w u) (scaledBits p b w u U i+1)

private def bestSwitch (p b w u U : Nat) :=
  meet (intercept p b w u U) (overrun p w u) (reserveIntercept p w U) (fall p w)

private theorem scaledBits_min {p : Nat} (hp : 1 ≤ p) (b w u U j : Nat) (hj : 1 ≤ j) :
    scaledBits p b w u U (bestSwitch p b w u U).val ≤ scaledBits p b w u U j := by
  have low : scaled p b w u U (bestSwitch p b w u U).val ≤ scaled p b w u U j :=
    (bestSwitch p b w u U).property.2 j hj
  have pos : 0 < 4*p := by omega
  exact (ceil_spec pos).2 _ (Nat.le_trans low (ceil_spec pos).1)

private theorem exactLimit_min {p : Nat} (hp : 1 ≤ p) (b w u U j : Nat) (hj : 1 ≤ j) :
    exactLimit p b w u U (bestSwitch p b w u U).val ≤ exactLimit p b w u U j := by
  have le := scaledBits_min hp b w u U j hj
  unfold exactLimit
  omega

-- A small input only needs enough binary levels to cover its own
-- height and the precision floor. No full inner table is required.
private def entryBits (p w : Nat) := max (2*w.log2+8) (8+4*(bits p/3))

private theorem entryPriceAt {l p w a : Nat} (room : 3^l ≤ 4^w.log2) (low : 2^l ≤ a) :
    let d := max l (bits p/3)
    let cost := 168*12^d-144*4^d
    p ≤ cost ∧ cost ≤ 2^entryBits p w*(a*a) := by
  let d := max l (bits p/3)
  have wide : 4^d ≤ 12^d := Nat.pow_le_pow_left (by decide) _
  have enough : p ≤ 4*12^d := by
    have h : bits p ≤ 2+3*d := by unfold d; omega
    apply Nat.le_trans (fitsBits p) (Nat.le_trans (Nat.pow_le_pow_right (by decide) h) ?_)
    rw [Nat.pow_add,Nat.pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) d)
  constructor
  · change p ≤ 168*12^d-144*4^d
    omega
  apply Nat.le_trans (Nat.sub_le _ _)
  rcases Nat.le_total l (bits p/3) with left | left
  · have eq : d = bits p/3 := Nat.max_eq_right left
    have charge : 168*12^d ≤ 2^(8+4*d) := by
      rw [Nat.pow_add,Nat.pow_mul]
      exact Nat.mul_le_mul (by decide) (Nat.pow_le_pow_left (by decide) _)
    have pos : 0 < a := Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) low
    exact Nat.le_trans charge (Nat.le_trans (Nat.pow_le_pow_right (by decide)
      (show 8+4*d ≤ entryBits p w by rw [eq]; exact Nat.le_max_right _ _)) (Nat.le_mul_of_pos_right _ (Nat.mul_pos pos pos)))
  have eq : d = l := Nat.max_eq_left left
  change 168*12^d ≤ _
  rw [eq]
  apply Nat.le_trans (Nat.mul_le_mul (by decide : 168 ≤ 2^8) (heightArea room))
  apply Nat.le_trans _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul low low))
  rw [← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  unfold entryBits
  omega

private theorem sharedEntryPrice {l p w a : Nat} (room : 3^l ≤ 4^w.log2) (low : 2^l ≤ a) :
    let d := max l (bits p/3)
    p ≤ openingCost d ∧ openingCost d ≤ 2^entryBits p w*(a*a) := by
  let d := max l (bits p/3)
  refine ⟨Nat.le_trans ?_ (openingBounds d).1,Nat.le_trans (openingBounds d).2 ?_⟩
  · have h : bits p ≤ 2+3*d := by unfold d; omega
    apply Nat.le_trans (fitsBits p) (Nat.le_trans (Nat.pow_le_pow_right (by decide) h) ?_)
    rw [Nat.pow_add,Nat.pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) d)
  have eq : 168*12^d-144*4^d = bill 2 12 2 24 d := by
    rw [← (contractedCost d).1,Nat.add_sub_cancel]
  rw [← eq]
  exact (entryPriceAt (p := p) room low).2

-- The compiler may open with either a full table or the contracted
-- binary tower. The residual estimate is independent of this choice.
private def lightLimit (p b w u U i : Nat) :=
  min (exactLimit p b w u U i) (max (entryBits p w) (scaledBits p b w u U i+1))

private theorem lightLimit_min {p : Nat} (hp : 1 ≤ p) (b w u U j : Nat) (hj : 1 ≤ j) :
    lightLimit p b w u U (bestSwitch p b w u U).val ≤ lightLimit p b w u U j := by
  have prev := exactLimit_min hp b w u U j hj
  have le := scaledBits_min hp b w u U j hj
  unfold lightLimit
  omega

-- Bound the total before dividing by 4p. The inner slope and the
-- residual height use the same allowance for l = A*j+h.
private theorem scaledPanel {Q P A G D E j h l : Nat}
    (eq : A*j+h = l) (slope : Q*G+D ≤ Q*2*A+P*A+E) (C : Nat) :
    Q*((h+1)*3+(C+G*j))+D*j ≤
      Q*(2*l)+l*P+Q*(C+3)+(E*j+(Q-P)*h) := by
  subst l
  have charge := Nat.mul_le_mul_right j slope
  rw [Nat.add_mul,Nat.add_mul,Nat.add_mul (Q*2*A)] at charge
  have identity : Q*((h+1)*3+(C+G*j)) =
      Q*(C+3)+Q*G*j+Q*2*h+Q*h := by
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_add Q,Nat.mul_add Q,Nat.mul_add Q,
      Nat.mul_add Q,← Nat.mul_assoc Q h,← Nat.mul_assoc Q G, Nat.mul_comm (Q*h) 3,
      Nat.mul_right_comm Q 2]
    omega
  rw [identity,Nat.mul_add 2,Nat.mul_add Q (2*(A*j)),Nat.add_mul (A*j),Nat.sub_mul,
    ← Nat.mul_assoc Q 2,← Nat.mul_assoc (Q*2) A,← Nat.mul_assoc Q 2,Nat.mul_comm (A*j),
    ← Nat.mul_assoc P A,Nat.mul_comm h P]
  omega

private theorem finishPanel {p b w u U i l L : Nat} (hp : 1 ≤ p)
    (h : 4*p*L ≤ 4*p*(2*l)+l*(p+1)+scaled p b w u U i) :
    L ≤ scaledBits p b w u U i+(2*l+credit p l) := by
  have pos : 0 < 4*p := by omega
  have fit : scaled p b w u U i ≤ scaledBits p b w u U i*(4*p) := (ceil_spec pos).1
  rw [Nat.mul_comm (scaledBits _ _ _ _ _ _)] at fit
  rw [← Nat.add_assoc,Nat.add_comm _ (credit p l),← Nat.sub_le_iff_le_add]
  apply (Nat.le_div_iff_mul_le pos).mpr
  rw [Nat.mul_comm _ (4*p),Nat.mul_sub,Nat.mul_add (4*p)]
  omega

private theorem risingPanel {p b w u U i l j h G C : Nat} (hp : 1 ≤ p)
    (eq : w.log2*j+h = l) (small : h < w.log2) (range : l ≤ w.log2*i+bits b)
    (ge : 4*p*G ≤ max (4*p*bits (growth w u)) (4*p*(2*w.log2+2)))
    (paid : 4*p*(C+3) ≤ max (4*p*(4+2*bits w+3))
      (if (p+1)*w.log2 < 2*(4*p) then 4*p*(bits U+3) else 0)) :
    (h+1)*3+(C+G*j) ≤ scaledBits p b w u U i+(2*l+credit p l) := by
  have slope : 4*p*G+0 ≤ 4*p*2*w.log2+(p+1)*w.log2+overrun p w u := by
    dsimp only [overrun]
    omega
  have step := scaledPanel eq slope C
  have cap := fringe_bound small (Nat.le_max_left _ (bits b)) (i := i)
    (Nat.le_trans (Nat.le_of_eq eq) (Nat.le_trans range (Nat.add_le_add_left (Nat.le_max_right _ _) _)))
    (overrun p w u) (4*p-(p+1))
  apply finishPanel hp
  apply Nat.le_trans _ (Nat.add_le_add_left (Nat.le_max_left _ _) (4*p*(2*l)+l*(p+1)))
  dsimp only [intercept]
  rw [Nat.zero_mul,Nat.add_zero] at step
  omega

private theorem fallingPanel {p b w u U i l j h : Nat} (hp : 1 ≤ p)
    (eq : w.log2*j+h = l) (small : h < w.log2)
    (above : w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b) :
    (h+1)*3+(bits U+(2*w.log2+2)*j) ≤ scaledBits p b w u U i+(2*l+credit p l) := by
  by_cases slow : (p+1)*w.log2 < 2*(4*p)
  · apply risingPanel hp eq small range (Nat.le_max_right _ _)
    rw [ite_eq_left slow]
    exact Nat.le_max_right _ _
  have after : i ≤ j := by
    apply Nat.le_of_not_gt
    intro lt
    have le := Nat.mul_le_mul_left w.log2 lt
    rw [Nat.mul_succ] at le
    omega
  have slope : 4*p*(2*w.log2+2)+fall p w ≤ 4*p*2*w.log2+(p+1)*w.log2+0 := by
    unfold fall
    rw [Nat.mul_add (4*p),← Nat.mul_assoc (4*p),Nat.mul_comm (4*p) 2]
    omega
  have step := scaledPanel eq slope (bits U)
  rw [Nat.zero_mul,Nat.zero_add] at step
  have tail := Nat.mul_le_mul_left (4*p-(p+1)) (by omega : h ≤ w.log2-1)
  have paid := Nat.mul_le_mul_left (fall p w) after
  apply finishPanel hp
  apply Nat.le_trans _ (Nat.add_le_add_left (Nat.le_max_right _ _) (4*p*(2*l)+l*(p+1)))
  unfold reserveIntercept
  omega
private theorem towerRate {p b t c r U e K a l d L h : Nat}
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (bound : e+1 ≤ K)
    (first : (2^(h+1))^3*(c+t*t) ≤
      2^(e+(2*l+credit p l)))
    (charge : 0 < d → (2^(h+1))^3*(U*(t*t)) ≤ 2^(e+(2*l+credit p l))) :
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^(K))^(4*p)*a^(9*p+1) := by
  let D := (2^(h+1))^3
  apply liftRate rate low
  apply Nat.le_trans _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right
    (by decide : 0 < 2) bound)))
  by_cases empty : d = 0
  · simp only [empty,bill,Nat.pow_zero,Nat.mul_one]
    rw [← Nat.pow_add 2 (e+1)]
    exact Nat.le_trans first (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega))
  have extra := charge (by omega)
  have paid := Nat.le_trans (Nat.add_le_add_left
    (Nat.le_mul_of_pos_left ((t*b^d)*(t*b^d)) positive) _) (towerCost b r t c L U enough room d)
  apply Nat.le_trans (Nat.mul_le_mul_left D paid)
  rw [← Nat.mul_assoc,Nat.mul_add]
  apply Nat.mul_le_mul_right
  have core := Nat.le_trans (Nat.mul_le_mul_left D (Nat.le_add_right c (t*t))) first
  apply Nat.le_trans (Nat.add_le_add core extra)
  rw [← Nat.two_mul, Nat.pow_add 2 e (2*l+credit p l), Nat.pow_succ 2 e]
  exact Nat.le_of_eq (by ac_rfl)

private theorem paidRate {p b w u r U e K a l d L j h : Nat}
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (bound : e+1 ≤ K)
    (first : (2^(h+1))^3*(ProgramConstruction.powerCost w w w u j+w^j*w^j) ≤
      2^(e+(2*l+credit p l)))
    (charge : 0 < d → (2^(h+1))^3*(U*(w^j*w^j)) ≤ 2^(e+(2*l+credit p l))) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^(K))^(4*p)*a^(9*p+1) := by
  exact towerRate enough room positive rate low bound first charge

private def nestedLevel (p b w u U : Nat) := (bestSwitch p b w (u+1) U).val
private def costForHeight (p b w u U i Z : Nat) :=
  max (entryBits p w) (scaledBits p b w (u+1) U i+1-credit p Z+1)

private def nestedBits (p b w u U i : Nat) :=
  costForHeight p b w u U i (binaryHeight w.log2).val

private theorem height_min {p b w u U i Z : Nat} (room : 3^Z ≤ 4^w.log2) :
    nestedBits p b w u U i ≤ costForHeight p b w u U i Z := by
  have le : credit p Z ≤ credit p (binaryHeight w.log2).val :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ ((binaryHeight w.log2).property.2 _ room))
  unfold nestedBits costForHeight
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,Nat.le_trans (Nat.succ_le_succ
    (Nat.sub_le_sub_left le _)) (Nat.le_max_right _ _)⟩

private theorem nestedRate {p b w u r U i a v d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^((binaryHeight w.log2).val+v)*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ v) (range : v ≤ w.log2*i+bits b)
    (eq : w.log2*j+h = v) (small : h < w.log2) :
    let A := (binaryHeight w.log2).val
    let t := 2^A*w^j
    let c := bill w (u+1) (2^A) (bill 2 12 2 24 (A-1)) j
    ((2^(h+1))^3*(bill b r t c d+(t*b^d)*(t*b^d)))^(4*p) ≤
      (2^nestedBits p b w u U i)^(4*p)*a^(9*p+1) := by
  let A := (binaryHeight w.log2).val
  let s := scaledBits p b w (u+1) U i
  let e := s+1-credit p A
  have creditUsed := prepaidCredit hp (binaryHeight w.log2).val v
  have give : s+1 ≤ e+credit p (binaryHeight w.log2).val := Nat.sub_le_iff_le_add.mp (Nat.le_refl _)
  have live : 0 < w.log2 := (Nat.le_log2 (by omega : w ≠ 0)).mpr hw
  have pos : 0 < A := Nat.lt_of_lt_of_le live
    ((binaryHeight w.log2).property.2 _ (Nat.pow_le_pow_left (by decide) _))
  refine towerRate enough room positive rate low
    (show e+1 ≤ nestedBits p b w u U i from Nat.le_max_right _ _) ?_ ?_
  · apply Nat.le_trans (Nat.mul_le_mul_left _ (prepaidCore hw pos (binaryHeight w.log2).property.1 (u+1) j))
    rw [← Nat.pow_mul,← Nat.pow_add]
    apply Nat.pow_le_pow_right (by decide)
    have cut : (h+1)*3+(4+2*bits w+bits (growth w (u+1))*j) ≤ s+(2*v+credit p v) :=
      risingPanel hp eq small range (Nat.le_max_left _ _) (Nat.le_max_left _ _)
    omega
  intro hd
  have width := Nat.mul_le_mul_left (2^A) (Nat.pow_le_pow_left (fitsBits w) j)
  apply Nat.le_trans (Nat.mul_le_mul_left _
    (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width)))
  rw [← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have paid : (h+1)*3+(bits U+(2*w.log2+2)*j) ≤ s+(2*v+credit p v) :=
    fallingPanel hp eq small (above hd) range
  have split : bits w*j = w.log2*j+j := Nat.succ_mul _ _
  rw [Nat.add_mul (2*w.log2),Nat.mul_assoc 2 w.log2] at paid
  omega

-- Each level consumes the part of its rank above its area growth.
-- Use the full remaining area budget of the next larger frame.
private def prefixSlope (v z : Nat) := max 1 (bits (growth v z)-2*bits v)
private def prefixDepth (w v z : Nat) := (2*w.log2-2*v.log2)/prefixSlope v z

private theorem depthRoom {w v z H : Nat} (wide : v.log2 ≤ w.log2)
    (fits : H ≤ prefixDepth w v z) :
    2*bits v+bits (growth v z)*H ≤ 2*bits v*H+2*bits w := by
  have bound : prefixSlope v z*H ≤ 2*w.log2-2*v.log2 :=
    Nat.le_trans (Nat.mul_le_mul_left _ fits) (Nat.mul_div_le _ _)
  have step : bits (growth v z) ≤ 2*bits v+prefixSlope v z := by
    unfold prefixSlope
    omega
  have le := Nat.mul_le_mul_right H step
  rw [Nat.add_mul] at le
  unfold bits at *
  omega

private theorem prefixCore {w v z H : Nat} (hw : 2 ≤ w) (hv : 2 ≤ v) (wide : v.log2 ≤ w.log2)
    (fits : H ≤ prefixDepth w v z) (u j : Nat) :
    let t := v^H
    let c := ProgramConstruction.powerCost v v v z H
    bill w u t c j+(t*w^j)*(t*w^j) ≤
      2^(2*bits v*H+1+(4+2*bits w+bits (growth w u)*j)) := by
  let t := v^H
  let c := ProgramConstruction.powerCost v v v z H
  let C := ProgramConstruction.powerCost w w w u j
  let B := 4+2*bits w+bits (growth w u)*j
  have eq : (t*w^j)*(t*w^j) = (t*t)*(w^j*w^j) := by ac_rfl
  have account := offset w u t c j
  rw [powerBill_eq] at account
  have price : bill w u t c j ≤ (t*t)*C+c*u^j :=
    Nat.le_trans (Nat.le_add_right _ _) (Nat.le_of_eq account)
  have cheap : c ≤ 2^(2*bits v*H+(4+2*bits w)) := by
    apply Nat.le_trans (Nat.le_trans (Nat.le_add_right _ _) (coreReserve hv z H))
    have room := depthRoom wide fits
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have small : c*u^j ≤ 2^(2*bits v*H+B) := by
    have up : u ≤ 2^bits (growth w u) := Nat.le_trans (Nat.le_max_left _ _) (fitsBits _)
    apply Nat.le_trans (Nat.mul_le_mul cheap (Nat.pow_le_pow_left up j))
    rw [← Nat.pow_mul,← Nat.pow_add,Nat.add_assoc]
    exact Nat.le_refl _
  have big : (t*t)*(C+w^j*w^j) ≤ 2^(2*bits v*H+B) := by
    have width := Nat.pow_le_pow_left (fitsBits v) H
    rw [← Nat.pow_mul] at width
    rw [Nat.pow_add,Nat.mul_assoc 2 (bits v) H,Nat.mul_comm 2 (bits v*H),Nat.pow_mul,Nat.pow_two]
    exact Nat.mul_le_mul (Nat.mul_le_mul width width) (coreReserve hw u j)
  dsimp only
  rw [eq]
  apply Nat.le_trans (Nat.add_le_add_right price _)
  rw [Nat.add_right_comm,← Nat.mul_add]
  apply Nat.le_trans (Nat.add_le_add big small)
  rw [← Nat.two_mul,← Nat.pow_succ',Nat.add_right_comm (2*bits v*H)]
  exact Nat.le_refl _

-- Minimize the two charges simultaneously at integer depth. The
-- first increases with the cost of short inputs. The other decreases
-- by the credit earned before the higher levels. Truncating the
-- unconstrained optimum to the affordable interval is exact.
private def cappedMeet (C E B D L : Nat) (pos : 1 ≤ L) :
    {i : Nat // 1 ≤ i ∧ i ≤ L ∧ ∀ j, 1 ≤ j → j ≤ L →
      wedge C E B D i ≤ wedge C E B D j} := by
  let m := meet C E B D
  refine ⟨min m.val L,Nat.le_min.mpr ⟨m.property.1,pos⟩,Nat.min_le_right _ _,?_⟩
  intro j hj limit
  have optimal := m.property.2 j hj
  by_cases fits : m.val ≤ L
  · rw [Nat.min_eq_left fits]
    exact optimal
  have h := Nat.le_of_not_ge fits
  rw [Nat.min_eq_right h]
  exact Nat.max_le.mpr ⟨Nat.le_trans (Nat.add_le_add_left (Nat.mul_le_mul_left E h) _)
    (Nat.le_trans (Nat.le_max_left _ _) optimal),Nat.le_trans
    (Nat.sub_le_sub_left (Nat.mul_le_mul_left D limit) _) (Nat.le_max_right _ _)⟩

private def prefixBill (p v z S H : Nat) :=
  let Q := 4*p
  wedge (Q*innerBits p v z 0) (Q*excess p v z) (Q*(S+2)) (fall p v) H

private def prefixBits (p v z S H : Nat) := ceilRatio (prefixBill p v z S H) (4*p)

private def bestDepth (p w v z S : Nat) (pos : 1 ≤ prefixDepth w v z) :
    {H : Nat // 1 ≤ H ∧ H ≤ prefixDepth w v z ∧ ∀ j, 1 ≤ j → j ≤ prefixDepth w v z →
      prefixBill p v z S H ≤ prefixBill p v z S j} :=
  cappedMeet _ _ _ _ _ pos

private theorem prefixPaid {p v : Nat} (hp : 1 ≤ p) (speed : 2*(4*p) ≤ (p+1)*v.log2)
    (z S H : Nat) :
    innerBits p v z H ≤ prefixBits p v z S H ∧
    S+2*H+1-credit p (v.log2*H)+1 ≤ prefixBits p v z S H := by
  let K := prefixBits p v z S H
  let Q := 4*p
  have pos : 0 < Q := by unfold Q; omega
  have paid : prefixBill p v z S H ≤ Q*K := by
    rw [Nat.mul_comm Q]
    exact (ceil_spec pos).1
  obtain ⟨first,last⟩ := Nat.max_le.mp paid
  have price : innerBits p v z H ≤ K := by
    apply Nat.le_of_mul_le_mul_left _ pos
    unfold innerBits at *
    rw [Nat.mul_zero,Nat.add_zero,Nat.mul_assoc (4*p) (excess p v z) H] at first
    rw [Nat.mul_add]
    exact first
  refine ⟨price,?_⟩
  have live : 1 ≤ K := Nat.le_trans (by unfold innerBits; omega) price
  have eq : fall p v*H + Q*(2*H) = v.log2*H*(p+1) := by
    unfold fall
    rw [Nat.mul_left_comm Q 2,← Nat.mul_assoc 2 Q,← Nat.add_mul,
      Nat.sub_add_cancel speed,Nat.mul_comm (v.log2*H),Nat.mul_assoc]
  change Q*(S+2)-fall p v*H ≤ Q*K at last
  have le := Nat.sub_le_iff_le_add.mp last
  have pay : S+2*H+2-K ≤ credit p (v.log2*H) := by
    apply (Nat.le_div_iff_mul_le pos).mpr
    rw [Nat.mul_comm,Nat.mul_sub,Nat.sub_le_iff_le_add,← eq,
      Nat.add_right_comm S (2*H),Nat.mul_add Q (S+2)]
    omega
  change S+2*H+1-credit p (v.log2*H)+1 ≤ K
  omega

private theorem prefixRate {p b w u r U i a v z H d l L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (hv : 2 ≤ v) (wide : v.log2 ≤ w.log2) (fits : H ≤ prefixDepth w v z)
    (speed : 2*(4*p) ≤ (p+1)*v.log2)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^(v.log2*H+l)*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := v^H*w^j
    let c := bill w (u+1) (v^H) (ProgramConstruction.powerCost v v v z H) j
    let S := scaledBits p b w (u+1) U i
    ((2^(h+1))^3*(bill b r t c d+(t*b^d)*(t*b^d)))^(4*p) ≤
      (2^prefixBits p v z S H)^(4*p)*a^(9*p+1) := by
  let S := scaledBits p b w (u+1) U i
  let e := S+2*H+1-credit p (v.log2*H)
  have creditUsed := prepaidCredit hp (v.log2*H) l
  have give : S+2*H+1 ≤ e+credit p (v.log2*H) := Nat.sub_le_iff_le_add.mp (Nat.le_refl _)
  have initial : 2*bits v*H = 2*(v.log2*H)+2*H := by
    unfold bits
    rw [Nat.mul_assoc,Nat.succ_mul v.log2 H,Nat.mul_add]
  refine towerRate enough room positive rate low (prefixPaid hp speed z S H).2 ?_ ?_
  · apply Nat.le_trans (Nat.mul_le_mul_left _ (prefixCore hw hv wide fits (u+1) j))
    rw [← Nat.pow_mul,← Nat.pow_add]
    apply Nat.pow_le_pow_right (by decide)
    have cut : (h+1)*3+(4+2*bits w+bits (growth w (u+1))*j) ≤ S+(2*l+credit p l) :=
      risingPanel hp eq small range (Nat.le_max_left _ _) (Nat.le_max_left _ _)
    omega
  intro hd
  have width := Nat.mul_le_mul (Nat.pow_le_pow_left (fitsBits v) H) (Nat.pow_le_pow_left (fitsBits w) j)
  rw [← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_add] at width
  apply Nat.le_trans (Nat.mul_le_mul_left _
    (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width)))
  rw [← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have paid : (h+1)*3+(bits U+(2*w.log2+2)*j) ≤ S+(2*l+credit p l) :=
    fallingPanel hp eq small (above hd) range
  have split : bits w*j = w.log2*j+j := Nat.succ_mul _ _
  rw [Nat.add_mul (2*w.log2),Nat.mul_assoc 2 w.log2] at paid
  rw [Nat.mul_assoc] at initial
  omega

private theorem panelRateWith {p b w u r U J I O a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (le : j ≤ J) (inside : innerCap p w u J ≤ I)
    (charge : 0 < d → (2^(h+1))^3*(U*(w^j*w^j)) ≤ 2^(O+w.log2+3+(2*l+credit p l)))
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^(max (firstCap w u) (max I O+w.log2+4)))^(4*p)*a^(9*p+1) := by
  let t := w^j
  let c := ProgramConstruction.powerCost w w w u j
  let k := max I O
  let e := k + w.log2 + 3
  let D := (2^(h+1))^3
  have first : D*(c+t*t) ≤ 2^(e+(2*l+credit p l)) :=
    Nat.le_trans (innerPanel hp hw eq small le _) (Nat.pow_le_pow_right (by decide)
      (by unfold e k; omega))
  exact paidRate enough room positive rate low (show e+1 ≤ max (firstCap w u) (k+w.log2+4)
    from Nat.le_max_right _ _) first fun hd => Nat.le_trans (charge hd)
      (Nat.pow_le_pow_right (by decide) (by unfold e k; omega))

private theorem costAtLevel {K p b w u r U i a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b)
    (budget : scaledBits p b w u U i+1 ≤ K)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^K)^(4*p)*a^(9*p+1) := by
  refine paidRate enough room positive rate low budget ?_ ?_
  · apply Nat.le_trans (Nat.mul_le_mul_left _ (coreReserve hw u j))
    rw [← Nat.pow_mul,← Nat.pow_add]
    exact Nat.pow_le_pow_right (by decide) (risingPanel hp eq small range
      (Nat.le_max_left _ _) (Nat.le_max_left _ _))
  intro hd
  have width := Nat.pow_le_pow_left (fitsBits w) j
  apply Nat.le_trans (Nat.mul_le_mul_left _
    (Nat.mul_le_mul (fitsBits U) (Nat.mul_le_mul width width)))
  rw [← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add,← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have eq' : bits w*j+bits w*j = (2*w.log2+2)*j := by
    rw [Nat.add_mul,Nat.mul_assoc]
    unfold bits
    rw [Nat.succ_mul]
    omega
  rw [eq']
  exact fallingPanel hp eq small (above hd) range

private theorem fringeRate {p b w u r U i a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^exactLimit p b w u U i)^(4*p)*a^(9*p+1) := by
  exact costAtLevel hp hw enough room positive rate low above range (Nat.le_max_right _ _) eq small

private theorem lightRate {p b w u r U i a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^lightLimit p b w u U i)^(4*p)*a^(9*p+1) := by
  unfold lightLimit
  rw [Nat.min_def]
  split
  · exact fringeRate hp hw enough room positive rate low above range eq small
  exact costAtLevel hp hw enough room positive rate low above range (Nat.le_max_right _ _) eq small

private theorem levelRate {p b w u r U i a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → w.log2*i ≤ l) (range : l ≤ w.log2*i+bits b)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^levelCost p b w u U i)^(4*p)*a^(9*p+1) := by
  have pos : 0 < w.log2 := by omega
  have le : j ≤ i+bits b/w.log2 := by
    have raw : j ≤ (w.log2*i+bits b)/w.log2 := by
      apply (Nat.le_div_iff_mul_le pos).mpr
      rw [Nat.mul_comm]
      omega
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ pos, Nat.add_comm] at raw
    exact raw
  exact panelRateWith (I := riseBase p b w u+excess p w u*i)
    (O := falling (outerBase p b w U) w.log2 (p+1) (4*p) i)
    hp hw enough room positive rate low le (by unfold innerCap riseBase; rw [Nat.mul_add]; omega)
    (fun hd => levelOuter hp eq small le (above hd) U) eq small

private theorem panelRate {p b w u r U z a l d L j h : Nat} (hp : 1 ≤ p) (hw : 2 ≤ w)
    (enough : r ≤ b*b*L) (room : 6*r+U ≤ L*U) (positive : 0 < U)
    (rate : L^(4*p) ≤ b^(p+1)) (low : 2^l*b^d ≤ a)
    (above : 0 < d → z ≤ l) (range : l ≤ z+bits b)
    (eq : w.log2*j+h = l) (small : h < w.log2) :
    let t := w^j
    let c := ProgramConstruction.powerCost w w w u j
    ((2^(h+1))^3*(bill b r t c d + (t*b^d)*(t*b^d)))^(4*p) ≤
      (2^panelBits p b w u U z)^(4*p)*a^(9*p+1) := by
  let J := (z+bits b)/w.log2
  have le : j ≤ J := by
    apply (Nat.le_div_iff_mul_le (by omega : 0 < w.log2)).mpr
    rw [Nat.mul_comm]
    omega
  exact panelRateWith (I := innerCap p w u J) (O := outerCap p U J z)
    hp hw enough room positive rate low le (Nat.le_refl _)
    (fun hd => outerPanel eq small le (above hd) U) eq small

-- Crossing of the inner and outer bit budgets. At fixed maximum
-- inner count J, the largest admissible switch height is J*log₂ w
-- minus the outer bit length and one. Price both neighbouring counts
-- with integer rounding. Correctness holds at any switch height.
private def balance (p b w u U : Nat) :=
  let A := w.log2
  let q := 4*p
  let slope := excess p w u*q + A*(p+1) - 2*q
  let top := (bits U+2*A)*q + (bits b+1)*(p+1) - (4+2*bits w+2*A+credit p A)*q
  let J := ceilRatio top slope
  let hi := J*A-(bits b+1)
  let lo := hi-A
  if boundary p b w u U lo ≤ boundary p b w u U hi then lo else hi

end Mixed

private structure Inner (s : Seed field p) where
  frame : Frame field
  wide : 2 ≤ frame.b
  floor : p ≤ frame.rank
  fits : Mixed.slots frame.b frame.rank ≤ s.b*s.b

namespace Inner

variable {s : Seed field p}

private def fee (s : Seed field p) := ceilRatio (6*(s.rank+1)) (s.L-1)
private def cut (f : Inner s) :=
  Mixed.balance p s.b f.frame.b f.frame.rank (fee s)
private def limit (f : Inner s) :=
  Mixed.boundary p s.b f.frame.b f.frame.rank (fee s) f.cut

private def panelCut (f : Inner s) :=
  Mixed.panelSwitch p s.b f.frame.b f.frame.rank (fee s)
private def panelLimit (f : Inner s) :=
  Mixed.panelBits p s.b f.frame.b f.frame.rank (fee s) f.panelCut
private def bestLimit (f : Inner s) := min f.limit f.panelLimit

private def bestLevel (f : Inner s) :=
  if hp : 1 ≤ p then (Mixed.leastLevel hp s.b f.frame.b f.frame.rank (fee s)).val else 1

private def tunedLimit (f : Inner s) :=
  Mixed.levelCost p s.b f.frame.b f.frame.rank (fee s) f.bestLevel

-- Both the old continuous cutoff and the discrete level schedule
-- are covered by the optimum, even at an exact integer crossing.
private theorem bestLevel_spec (f : Inner s) (hp : 1 ≤ p) :
    1 ≤ f.bestLevel ∧
    (∀ i, 1 ≤ i → f.tunedLimit ≤ Mixed.levelCost p s.b f.frame.b f.frame.rank (fee s) i) ∧
    (∀ z, f.frame.b.log2 ≤ z → f.tunedLimit ≤ Mixed.panelBits p s.b f.frame.b f.frame.rank (fee s) z) := by
  simp only [tunedLimit,bestLevel,dite_eq_left hp]
  let chosen := Mixed.leastLevel hp s.b f.frame.b f.frame.rank (fee s)
  exact ⟨chosen.property.1,chosen.property.2,fun _ hz => Mixed.level_le_panel hp f.wide hz _ _ _⟩

private def cap (f : Inner s) := min f.limit f.tunedLimit

private def fringeLevel (f : Inner s) :=
  (Mixed.bestSwitch p s.b f.frame.b f.frame.rank (fee s)).val

private def fringeLimit (f : Inner s) :=
  Mixed.lightLimit p s.b f.frame.b f.frame.rank (fee s) f.fringeLevel

private def baseLimit (f : Inner s) := min f.cap f.fringeLimit

private abbrev canNest (f : Inner s) :=
  Mixed.slots 2 12 ≤ f.frame.b*f.frame.b ∧
  Mixed.slots f.frame.b (f.frame.rank+1) ≤ s.b*s.b ∧ bits p ≤ f.frame.b.log2

private def heightIndex (f : Inner s) :=
  Mixed.nestedLevel p s.b f.frame.b f.frame.rank (fee s)

private def nestedLimit (f : Inner s) :=
  Mixed.nestedBits p s.b f.frame.b f.frame.rank (fee s) f.heightIndex

private def reducedLimit (f : Inner s) :=
  if f.canNest then min f.baseLimit f.nestedLimit else f.baseLimit

private theorem reducedLimit_le (f : Inner s) : f.reducedLimit ≤ f.baseLimit := by
  unfold reducedLimit
  split
  · exact Nat.min_le_left _ _
  exact Nat.le_refl _

private theorem reducedLimit_nested (f : Inner s) (hp : 1 ≤ p) (fit : f.canNest) (i Z : Nat)
    (hi : 1 ≤ i) (room : 3^Z ≤ 4^f.frame.b.log2) :
    f.reducedLimit ≤ Mixed.costForHeight p s.b f.frame.b f.frame.rank (fee s) i Z := by
  rw [reducedLimit,ite_eq_left fit]
  apply Nat.le_trans (Nat.min_le_right _ _)
  have h : Mixed.scaledBits p s.b f.frame.b (f.frame.rank+1) (fee s) f.heightIndex ≤
      Mixed.scaledBits p s.b f.frame.b (f.frame.rank+1) (fee s) i :=
    Mixed.scaledBits_min hp _ _ _ _ i hi
  apply Nat.le_trans _ (Mixed.height_min room)
  unfold nestedLimit Mixed.nestedBits Mixed.costForHeight
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,Nat.le_trans (Nat.succ_le_succ
    (Nat.sub_le_sub_right (Nat.succ_le_succ h) _)) (Nat.le_max_right _ _)⟩

private theorem fringeLevel_spec (f : Inner s) (hp : 1 ≤ p) :
    1 ≤ f.fringeLevel ∧
    ∀ i, 1 ≤ i → f.fringeLimit ≤ Mixed.exactLimit p s.b f.frame.b f.frame.rank (fee s) i :=
  ⟨(Mixed.bestSwitch p s.b f.frame.b f.frame.rank (fee s)).property.1,
    fun i hi => Nat.le_trans (Mixed.lightLimit_min hp _ _ _ _ i hi) (Nat.min_le_left _ _)⟩

private def admit (s : Seed field p) (f : Frame field) : Option (Inner s) :=
  if h : 2 ≤ f.b ∧ p ≤ f.rank ∧ Mixed.slots f.b f.rank ≤ s.b*s.b then
    some ⟨f,h.1,h.2.1,h.2.2⟩
  else none

private def choose (x y : Option (Inner s)) : Option (Inner s) :=
  match x,y with
  | none,y => y
  | x,none => x
  | some f,some g => if f.reducedLimit ≤ g.reducedLimit then some f else some g

-- Retain a minimizing frame and a comparison with every complete
-- switch level of every feasible frame offered to the compiler.
private def bestFrame (hp : 1 ≤ p) (offers : List (Option (Inner s))) :
    {w : Option (Inner s) //
      (∀ g, w = some g → some g ∈ offers) ∧
      ∀ f, some f ∈ offers → ∃ g, w = some g ∧ g.reducedLimit ≤ f.reducedLimit ∧
        (∀ i, 1 ≤ i → g.reducedLimit ≤ Mixed.exactLimit p s.b f.frame.b f.frame.rank (fee s) i) ∧
        (f.canNest → ∀ i Z, 1 ≤ i → 3^Z ≤ 4^f.frame.b.log2 →
          g.reducedLimit ≤ Mixed.costForHeight p s.b f.frame.b f.frame.rank (fee s) i Z)} := by
  match offers with
  | [] => exact ⟨none,(fun _ h => by cases h),fun _ h => by cases h⟩
  | x :: xs =>
    obtain ⟨y,present,cheaper⟩ := bestFrame hp xs
    have pair : (∀ g, choose x y = some g → some g = x ∨ some g = y) ∧
        ∀ f, some f = x ∨ some f = y →
          ∃ g, choose x y = some g ∧ g.reducedLimit ≤ f.reducedLimit := by
      cases x with
      | none =>
        refine ⟨fun g h => .inr h.symm,fun f h => ?_⟩
        rcases h with h | h
        · cases h
        exact ⟨f,h.symm,Nat.le_refl _⟩
      | some a =>
        cases y with
        | none =>
          refine ⟨fun g h => .inl h.symm,fun f h => ?_⟩
          rcases h with h | h
          · exact ⟨f,h.symm,Nat.le_refl _⟩
          cases h
        | some b =>
          simp only [choose,Option.some.injEq]
          split
          · rename_i h
            refine ⟨fun g e => .inl (Option.some.inj e).symm,?_⟩
            intro f hf
            exact ⟨a,rfl,by rcases hf with rfl | rfl <;> omega⟩
          rename_i h
          refine ⟨fun g e => .inr (Option.some.inj e).symm,?_⟩
          intro f hf
          exact ⟨b,rfl,by rcases hf with rfl | rfl <;> omega⟩
    refine ⟨choose x y,fun g h => List.mem_cons.mpr ?_,?_⟩
    · exact (pair.1 g h).imp_right (fun e => present g e.symm)
    intro f hf
    have low : ∃ g, choose x y = some g ∧ g.reducedLimit ≤ f.reducedLimit := by
      rcases List.mem_cons.mp hf with eq | tail
      · exact pair.2 f (.inl eq)
      obtain ⟨z,hz,le,_⟩ := cheaper f tail
      obtain ⟨g,hg,lt⟩ := pair.2 z (.inr hz.symm)
      exact ⟨g,hg,Nat.le_trans lt le⟩
    obtain ⟨g,hg,le⟩ := low
    exact ⟨g,hg,le,fun i hi => Nat.le_trans le (Nat.le_trans f.reducedLimit_le
      (Nat.le_trans (Nat.min_le_right _ _) ((f.fringeLevel_spec hp).2 i hi))),
      fun fit i Z hi room => Nat.le_trans le (f.reducedLimit_nested hp fit i Z hi room)⟩

-- Materializing all restricted layers at once retains all of their
-- coefficient data. Compare one candidate at a time. The returned
-- frame is exactly the same minimizer, including ties.
private def streamFrames (hp : 1 ≤ p) (offers : List (Unit → Option (Inner s))) :
    {w : Option (Inner s) // w = (bestFrame hp (offers.map (fun f => f ()))).val} := by
  match offers with
  | [] => exact ⟨none,rfl⟩
  | make :: rest =>
    let tail := streamFrames hp rest
    exact ⟨choose (make ()) tail.val,by rw [tail.property,List.map_cons]; rfl⟩

-- All earlier precision levels and a mesh of prefixes are priced
-- with their actual descended ranks. The half-step keeps the short
-- prefix available below the first full thirty-second.
private def pickFrom (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (s : Seed field p) (l : Layer field p hp (max 8 (bits p))) :
    Option (Inner s) :=
  let prior := (List.range (p-1)).reverse.map fun i _ =>
    admit s (layer field (i+1) (Nat.succ_pos i)).toFrame
  let widths := s.b.log2/64 :: (List.range 12).map (fun i => s.b.log2*(i+1)/32)
  let prefixes := widths.map fun h _ => (l.restrict (2^h)).bind (admit s)
  (streamFrames hp (prior ++ prefixes)).val

private def pick (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    Option (Inner (selected field p hp)) :=
  let l := layer field p hp
  let s := (assemble field p hp l (Nat.le_max_left _ _)).refineScale hp
  pickFrom field p hp s l

-- Retain the concrete prefix and both table embeddings alongside
-- the depth minimizer. No criterion uses a fitted field constant.
private structure Prefix (f : Inner s) where
  frame : Frame field
  wide : 2 ≤ frame.b
  floor : p ≤ frame.rank
  inside : Mixed.slots frame.b frame.rank ≤ f.frame.b*f.frame.b
  outside : Mixed.slots f.frame.b (f.frame.rank+1) ≤ s.b*s.b
  short : frame.b.log2 ≤ f.frame.b.log2
  speed : 2*(4*p) ≤ (p+1)*frame.b.log2
  room : 1 ≤ Mixed.prefixDepth f.frame.b frame.b frame.rank

private def startBits (f : Inner s) :=
  Mixed.scaledBits p s.b f.frame.b (f.frame.rank+1) (fee s) f.heightIndex

namespace Prefix
variable {f : Inner s}

private def admit (f : Inner s) (g : Frame field) : Option (Prefix f) :=
  if h : 2 ≤ g.b ∧ p ≤ g.rank ∧ Mixed.slots g.b g.rank ≤ f.frame.b*f.frame.b ∧
      Mixed.slots f.frame.b (f.frame.rank+1) ≤ s.b*s.b ∧ g.b.log2 ≤ f.frame.b.log2 ∧
      2*(4*p) ≤ (p+1)*g.b.log2 ∧ 1 ≤ Mixed.prefixDepth f.frame.b g.b g.rank then
    some ⟨g,h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2⟩
  else none

private def depth (g : Prefix f) :=
  (Mixed.bestDepth p f.frame.b g.frame.b g.frame.rank f.startBits g.room).val

private def limit (g : Prefix f) :=
  Mixed.prefixBits p g.frame.b g.frame.rank f.startBits g.depth

private theorem depth_spec (g : Prefix f) (hp : 1 ≤ p) :
    1 ≤ g.depth ∧ g.depth ≤ Mixed.prefixDepth f.frame.b g.frame.b g.frame.rank ∧
    ∀ H, 1 ≤ H → H ≤ Mixed.prefixDepth f.frame.b g.frame.b g.frame.rank →
      g.limit ≤ Mixed.prefixBits p g.frame.b g.frame.rank f.startBits H := by
  have selected := (Mixed.bestDepth p f.frame.b g.frame.b g.frame.rank f.startBits g.room).property
  refine ⟨selected.1,selected.2.1,fun H pos room => ?_⟩
  have live : 0 < 4*p := by omega
  exact (ceil_spec live).2 _ (Nat.le_trans (selected.2.2 H pos room) (ceil_spec live).1)

-- A smaller outer switch bill can only decrease the falling
-- branch. Thus depth and switch can be minimized independently
-- without discarding the optimum for their joint integer problem.
private def atSwitch (g : Prefix f) (H i : Nat) :=
  Mixed.prefixBits p g.frame.b g.frame.rank
    (Mixed.scaledBits p s.b f.frame.b (f.frame.rank+1) (fee s) i) H

private theorem joint (g : Prefix f) (hp : 1 ≤ p) (H i : Nat) (pos : 1 ≤ H)
    (room : H ≤ Mixed.prefixDepth f.frame.b g.frame.b g.frame.rank) (live : 1 ≤ i) :
    g.limit ≤ g.atSwitch H i := by
  have le : f.startBits ≤ Mixed.scaledBits p s.b f.frame.b (f.frame.rank+1) (fee s) i :=
    Mixed.scaledBits_min hp _ _ _ _ i live
  have q : 0 < 4*p := by omega
  apply Nat.le_trans ((g.depth_spec hp).2.2 H pos room)
  apply (ceil_spec q).2
  apply Nat.le_trans _ (ceil_spec q).1
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,Nat.le_trans
    (Nat.sub_le_sub_right (Nat.mul_le_mul_left _ (Nat.add_le_add_right le _)) _)
    (Nat.le_max_right _ _)⟩

-- Fold the list lazily. Only the winner and the candidate under
-- comparison need to hold a reference to their coefficient data.
private def best (hp : 1 ≤ p) (offers : List (Unit → Option (Prefix f))) :
    {w : Option (Prefix f) //
      ∀ make, make ∈ offers → ∀ g, make () = some g → ∃ a, w = some a ∧
        ∀ H i, 1 ≤ H → H ≤ Mixed.prefixDepth f.frame.b g.frame.b g.frame.rank → 1 ≤ i →
          a.limit ≤ g.atSwitch H i} := by
  match offers with
  | [] => exact ⟨none,fun _ h => by cases h⟩
  | make :: rest =>
    let tail := best hp rest
    let lower := fun (u v : Option (Prefix f)) =>
      match u,v with
      | none,y => y
      | x,none => x
      | some a,some b => if a.limit ≤ b.limit then some a else some b
    have cheaper (u v : Option (Prefix f)) (g : Prefix f) (h : u = some g ∨ v = some g) :
        ∃ a, lower u v = some a ∧ a.limit ≤ g.limit := by
      cases u <;> cases v <;> simp only [lower,Option.some.injEq,reduceCtorEq,false_or,or_false] at *
      · subst g; exact ⟨_,rfl,Nat.le_refl _⟩
      · subst g; exact ⟨_,rfl,Nat.le_refl _⟩
      split <;> exact ⟨_,rfl,by rcases h with rfl | rfl <;> omega⟩
    refine ⟨lower (make ()) tail.val,fun x hx g hg => ?_⟩
    rcases List.mem_cons.mp hx with rfl | h
    · obtain ⟨a,ha,le⟩ := cheaper _ tail.val g (.inl hg)
      exact ⟨a,ha,fun H i pos room hi => Nat.le_trans le (g.joint hp H i pos room hi)⟩
    obtain ⟨b,hb,pay⟩ := tail.property x h g hg
    obtain ⟨a,ha,le⟩ := cheaper (make ()) _ b (.inr hb)
    exact ⟨a,ha,fun H i pos room hi => Nat.le_trans le (pay H i pos room hi)⟩

end Prefix

private def prepare (f : Inner s) : Option (Prefix f) :=
  if hp : 1 ≤ p then
    let l := layer field p hp
    let prior := (List.range (p-1)).reverse.map fun i _ =>
      Prefix.admit f (layer field (i+1) (Nat.succ_pos i)).toFrame
    let parts := [5,6,7,8,9,10,12,16,24,32].map fun k _ =>
      (l.restrict (2^(f.frame.b.log2/k))).bind (Prefix.admit f)
    (Prefix.best hp (prior ++ parts)).val
  else none

private def deepLimit (f : Inner s) :=
  match f.prepare with
  | none => f.reducedLimit
  | some g => min f.reducedLimit g.limit

private theorem cube_eq (f : Inner s) (j d : Nat) :
    let q := Cube.stack s f.frame j d f.fits
    q.side = f.frame.b^j*s.b^d ∧ q.count = Mixed.bill s.b (s.rank+1) (f.frame.b^j)
      (ProgramConstruction.powerCost f.frame.b f.frame.b f.frame.b f.frame.rank j) d := by
  simp only [Cube.stack,Mixed.summary_eq,powerBill_eq,and_self]

private theorem roomFor (s : Seed field p) : 6*(s.rank+1)+fee s ≤ s.L * fee s := by
  have growth := s.growth
  have paid : 6*(s.rank+1) ≤ fee s * (s.L-1) := (ceil_spec (by omega : 0 < s.L-1)).1
  rw [Nat.mul_comm (fee s),Nat.sub_mul,Nat.one_mul] at paid
  have h := Nat.le_mul_of_pos_left (fee s) (by omega : 0 < s.L)
  omega

open Mixed in
private def schedule (f : Inner s) (hp : 1 ≤ p) (a : Nat) (ha : 0 < a) :
    {x : Bid field p a // x.cube.count^(4*p) ≤ (2^f.limit)^(4*p)*a^(9*p+1)} := by
  let b := s.b
  let w := f.frame.b
  let z := f.cut
  let hb := s.basis.two
  let d := outer b z a hb
  let l := height b z a hb
  let j := stages w l
  let q := Cube.stack s f.frame j d f.fits
  obtain ⟨low,high,above,range⟩ := windowBits b z a hb ha
  obtain ⟨side,cost⟩ := f.cube_eq j d
  have wide := f.wide
  have cover : a ≤ q.side := by
    rw [side]
    apply Nat.le_trans (Nat.le_of_lt high)
    apply Nat.mul_le_mul_right
    apply Nat.le_trans (Nat.pow_le_pow_right (by decide) (stageBounds wide l).1)
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (Nat.log2_self_le (by omega)) _
  have floor : p ≤ q.count := by
    rw [cost]
    exact Nat.le_trans f.floor (Nat.le_trans (power_floor (by omega) (Nat.succ_pos _))
      (bill_floor (Nat.succ_pos _) _ _))
  refine ⟨⟨q,cover,fun _ => floor⟩,?_⟩
  have room := roomFor s
  dsimp only
  rw [cost]
  exact mixedRate hp wide s.paid room s.rate low above range

end Inner

-- The least integer C for one specified price. Take the ceiling of
-- the quotient before the root, so no fractional side bits are lost.
private def exactFactor (p a cost : Nat) :=
  (leastWidth (4*p-1) (ceilRatio (cost^(4*p)) (a^(9*p+1)))).val

private theorem exactFactor_spec {a cost : Nat} (hp : 1 ≤ p) (pos : 0 < a) :
    cost^(4*p) ≤ (exactFactor p a cost)^(4*p)*a^(9*p+1) ∧
    ∀ C, cost^(4*p) ≤ C^(4*p)*a^(9*p+1) → exactFactor p a cost ≤ C := by
  let y := ceilRatio (cost^(4*p)) (a^(9*p+1))
  let x := leastWidth (4*p-1) y
  have ix : 4*p-1+1 = 4*p := by omega
  have ceil := ceil_spec (v := cost^(4*p)) (Nat.pow_pos pos : 0 < a^(9*p+1))
  constructor
  · exact Nat.le_trans ceil.1 (Nat.mul_le_mul_right _
      (Nat.le_trans x.property.1 (Nat.le_of_eq (congrArg (fun i : Nat => x.val^i) ix))))
  intro C h
  apply Nat.le_of_not_gt
  intro small
  have below := x.property.2 C small
  rw [ix] at below
  exact Nat.not_le_of_lt below (ceil.2 _ h)

private def gridQuote (s : Seed field p) (a m k n d : Nat) :=
  min (min (4 * Basis.allowance (s.cap a d) s.L s.unitCost a d)
    (s.activeCharge a m k n d)) (s.adjacent m k n d) - m*n

-- The single-layer price is exact. Above the seed, use the least
-- of the three construction budgets and remove the output reserve.
private def quotedPrice (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) :=
  let a := max m (max k n)
  letI := fitsDecision field p hp a
  if h : a ≤ (layer field p hp).b then faceCost field p hp m k n h
  else
    let s := selected field p hp
    s.gridQuote a m k n (depth s.b s.basis.two a)

private def directPlan (field : _root_.Application.Field F) (m k n p : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (hp : 1 ≤ p) :
    MatrixMultiplicationProgram field m k n :=
  let a := max m (max k n)
  have left : m ≤ a := Nat.le_max_left _ _
  have right : max k n ≤ a := Nat.le_max_right _ _
  have mid := Nat.le_trans (Nat.le_max_left _ _) right
  have col := Nat.le_trans (Nat.le_max_right _ _) right
  letI := fitsDecision field p hp a
  if h : a ≤ (layer field p hp).b then
    (terminal field p hp m k n hm hk hn
      (Nat.le_trans left h) (Nat.le_trans mid h) (Nat.le_trans col h)).val.plan
  else
    (bestPlan field p hp a m k n (Nat.lt_of_not_ge h) left mid col hm hk hn).plan

private theorem bothCaps {u v c q w : Nat} (x : c ≤ u^q * w) (y : c ≤ v^q * w) :
    c ≤ (min u v)^q * w := by
  rcases Nat.le_total u v with h | h
  · rw [Nat.min_eq_left h]; exact x
  rw [Nat.min_eq_right h]; exact y

private theorem quoteBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (directPlan field m k n p hm hk hn hp)
    let C := envelope field p hp m k n
    let q := quotedPrice field p hp m k n
    c.1 + c.2 ≤ q ∧ q ^ (4*p) ≤ C ^ (4*p) * max m (max k n) ^ (9*p+1) ∧
      C ≤ envelopeFactor field p hp := by
  let s := selected field p hp
  let a := max m (max k n)
  have left : m ≤ a := Nat.le_max_left _ _
  have right : max k n ≤ a := Nat.le_max_right _ _
  have mid := Nat.le_trans (Nat.le_max_left _ _) right
  have col := Nat.le_trans (Nat.le_max_right _ _) right
  have pos := Nat.lt_of_lt_of_le hm left
  by_cases h : max m (max k n) ≤ (selected field p hp).b
  · have fits : max m (max k n) ≤ (layer field p hp).b := h
    simp only [directPlan, envelope, quotedPrice, dite_eq_left fits]
    have priceEq := facePrice field p hp m k n hm hk hn (Nat.le_trans left h)
      (Nat.le_trans mid h) (Nat.le_trans col h)
    dsimp only at priceEq
    rw [priceEq]
    let w := allowanceScale p hp a (faceScale p a.log2)
    have width : 0 < w := Nat.lt_of_lt_of_le
      (Nat.pow_pos (by decide : 0 < 2)) (Nat.le_max_left (faceScale p a.log2) _)
    have ratio := ceil_spec (v := faceCost field p hp m k n h)
      (Nat.mul_pos (Nat.mul_pos pos pos) width)
    refine ⟨Nat.le_refl _,areaRate hp (faceScale_rate pos) ratio.1, Nat.le_trans ?_ (Nat.le_max_left _ _)⟩
    by_cases short : a ≤ 2^shortBits s.b
    · have rank := (clipped field p hp a h).property.2.2.2 short
      have bound := Nat.le_trans (Nat.le_add_right _ _)
        (faceBoundAt field p hp a h m k n hm left mid col rank)
      exact Nat.le_trans (ratio.2 (7*(s.b*s.b)+2) (Nat.le_trans bound
        (Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_right _ width)))) (Nat.le_max_left _ _)
    have log := (Nat.le_log2 (Nat.ne_of_gt pos)).2 (Nat.le_of_not_ge short)
    have floor : faceScale p (shortBits s.b) ≤ w :=
      Nat.le_trans (Nat.pow_le_pow_right (by decide)
        (Nat.div_le_div_right (Nat.mul_le_mul_right (p+1) log))) (Nat.le_max_left _ _)
    have budget := (ceil_spec (v := 7*s.rank+2)
      (by exact Nat.pow_pos (by decide) : 0 < faceScale p (shortBits s.b))).1
    have cap := Nat.le_trans budget (Nat.mul_le_mul_left _ floor)
    have bound := Nat.le_trans (Nat.le_add_right _ _)
      (faceBound field p hp a h m k n hm left mid col)
    apply Nat.le_trans _ (Nat.le_max_right _ _)
    apply ratio.2
    rw [Nat.mul_comm (a*a), ← Nat.mul_assoc]
    exact Nat.le_trans bound (Nat.mul_le_mul_right _ cap)
  · have fits : ¬max m (max k n) ≤ (layer field p hp).b := h
    simp only [directPlan, envelope, quotedPrice, dite_eq_right fits]
    let d := depth s.b s.basis.two a
    let q := bestPlan field p hp a m k n (Nat.lt_of_not_ge h) left mid col hm hk hn
    have w := window s.b s.basis.two a pos
    have chargeBound := q.bound
    unfold charge at chargeBound
    have bound : s.gridQuote a m k n d ≤ min (min
        (4 * Basis.allowance (s.cap a d) s.L s.unitCost a d) (s.activeCharge a m k n d))
        (s.adjacent m k n d) := Nat.sub_le _ _
    have old := Nat.le_trans bound (Nat.min_le_left _ _)
    have grid := Nat.le_trans old (Nat.min_le_left _ _)
    have active := Nat.le_trans old (Nat.min_le_right _ _)
    have adjacent := Nat.le_trans bound (Nat.min_le_right _ _)
    refine ⟨Nat.le_sub_of_add_le chargeBound,?_,Nat.le_trans (Nat.min_le_left _ _) (Nat.le_max_right _ _)⟩
    apply bothCaps
    · apply bothCaps
      · apply bothCaps
        · exact Nat.le_trans (Nat.pow_le_pow_left grid _) (s.gridBound hp w.1 w.2)
        have room := s.activeCharge_le a m k n d left mid col
        exact Nat.le_trans (Nat.pow_le_pow_left (Nat.le_trans active room) _)
          (s.panelBound hp (selectedGrowth field p hp) w.1 w.2)
      have hd : 0 < d := by
        have hi : a < s.b^d*s.b := w.2
        change ¬a ≤ s.b at h
        by_cases e : d = 0
        · rw [e,Nat.pow_zero,Nat.one_mul] at hi; omega
        omega
      exact Nat.le_trans (Nat.pow_le_pow_left adjacent _) (s.pairedBound hp hd w.1 left mid col)
    exact Nat.le_trans (Nat.pow_le_pow_left active _) (s.activeBound hp w.1)

-- Cover one axis with equal panels and at most one nonempty
-- remainder. Count the panels exactly, retaining the shared binary
-- construction for a long run of identical programs.
private def pieces (b n : Nat) := n/b + (if n%b = 0 then 0 else 1)

private def line (b : Nat) (hb : 0 < b) (T : Nat → Nat → Type)
    (make : ∀ i, i ≤ b → T i 1)
    (join : ∀ i j x y, T i x → T j y → T (i+j) (x+y))
    (n : Nat) (hn : 0 < n) : T n (pieces b n) := by
  by_cases small : n < b
  · rw [pieces,Nat.div_eq_of_lt small,Nat.mod_eq_of_lt small,ite_eq_right (by omega : n ≠ 0)]
    exact make n (Nat.le_of_lt small)
  let full := Budget.copies (fun i => T (b*i) i) (by simpa using make b (Nat.le_refl _))
    (fun i j x y => by rw [Nat.mul_add]; exact join _ _ _ _ x y)
    (n/b) ((Nat.one_le_div_iff hb).mpr (by omega))
  have split := Nat.div_add_mod n b
  unfold pieces
  by_cases fit : n%b = 0
  · rw [ite_eq_left fit,Nat.add_zero]
    exact cast (congrArg (fun i => T i (n/b)) (show b*(n/b) = n by omega)) full
  rw [ite_eq_right fit]
  let tail := make (n%b) (Nat.le_of_lt (Nat.mod_lt _ hb))
  exact cast (congrArg (fun i => T i (n/b+1)) split) (join _ _ _ _ full tail)

private def exactCharge (field : _root_.Application.Field F) (m k n c : Nat) :=
  {z : MatrixMultiplicationProgram field m k n // (price z).1+(price z).2 = c}

private def Cube.sliceCost (q : Cube field) (m n : Nat) :=
  pieces q.side m * (pieces q.side n * q.count)

private def Cube.slice (q : Cube field) (hb : 0 < q.side) (m k n : Nat)
    (hm : 0 < m) (hn : 0 < n) (h : k ≤ q.side) :
    exactCharge field m k n (q.sliceCost m n) := by
  refine line q.side hb (fun i x =>
    exactCharge field i k n (x*(pieces q.side n*q.count))) ?_ ?_ m hm
  · intro i hi
    rw [Nat.one_mul]
    refine line q.side hb (fun j y => exactCharge field i k j (y*q.count)) ?_ ?_ n hn
    · intro j hj
      rw [Nat.one_mul]
      exact q.crop (Nat.max_le.mpr ⟨hi,Nat.max_le.mpr ⟨h,hj⟩⟩)
    intro i j x y a b
    refine ⟨.columns a.val b.val,?_⟩
    have u := a.property
    have v := b.property
    simp only [price,plus,Nat.add_mul]
    omega
  intro i j x y a b
  refine ⟨.rows a.val b.val,?_⟩
  have u := a.property
  have v := b.property
  simp only [price,plus,Nat.add_mul]
  omega

-- Each inner cut adds one matrix. Reserving one final output
-- makes the charge additive, and the last reserve is recovered.
private def Cube.tiledCost (q : Cube field) (m k n : Nat) :=
  pieces q.side k * (q.sliceCost m n + m*n) - m*n

private def Cube.tiled (q : Cube field) (hb : 0 < q.side) (m k n : Nat)
    (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) :
    exactCharge field m k n (q.tiledCost m k n) := by
  let T := fun i x => {z : MatrixMultiplicationProgram field m i n //
    charge z = x * (q.sliceCost m n + m*n)}
  let code := q.make ()
  let block : Cube field := ⟨q.side,q.count,fun _ => code⟩
  suffices z : T k (pieces q.side k) by
    refine ⟨z.val,?_⟩
    have total := z.property
    unfold Cube.tiledCost
    unfold charge at total
    omega
  refine line q.side hb T ?_ ?_ k hk
  · intro i hi
    let a := block.slice hb m i n hm hn hi
    refine ⟨a.val,?_⟩
    rw [Nat.one_mul,charge,a.property]
  intro i j x y a b
  refine ⟨.inner a.val b.val,?_⟩
  have u := a.property
  have v := b.property
  simp only [price,plus,charge,Nat.add_mul] at u v ⊢
  omega

private theorem pieces_pos {b n : Nat} (hn : 0 < n) : 0 < pieces b n := by
  unfold pieces
  split
  · have h := Nat.div_add_mod n b
    by_cases full : n/b = 0
    · rw [full,Nat.mul_zero] at h
      omega
    exact Nat.pos_of_ne_zero full
  exact Nat.succ_pos _

private theorem pieces_le {b n D : Nat} (hb : 0 < b) (fit : n ≤ D*b) : pieces b n ≤ D := by
  have h := Nat.div_add_mod n b
  unfold pieces
  split
  · have bound : n/b ≤ D*b/b := Nat.div_le_div_right fit
    rw [Nat.mul_div_cancel _ hb] at bound
    exact bound
  apply Nat.le_of_not_gt
  intro bad
  have high := Nat.mul_le_mul_left b (show D ≤ n/b by omega)
  rw [Nat.mul_comm D] at fit
  omega

private theorem Cube.tiled_floor (q : Cube field)
    (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) : q.count ≤ q.tiledCost m k n := by
  apply Nat.le_sub_of_add_le
  apply Nat.le_trans _ (Nat.le_mul_of_pos_left _ (pieces_pos hk))
  apply Nat.add_le_add_right
  exact Nat.le_trans (Nat.le_mul_of_pos_left _ (pieces_pos hn))
    (Nat.le_mul_of_pos_left _ (pieces_pos hm))

private theorem Cube.tiled_le (q : Cube field) (hb : 0 < q.side) {D : Nat}
    (covers : max m (max k n) ≤ D*q.side) :
    q.tiledCost m k n ≤ D^3*(q.count+q.side*q.side) := by
  obtain ⟨a,bc⟩ := Nat.max_le.mp covers
  obtain ⟨b,c⟩ := Nat.max_le.mp bc
  unfold Cube.tiledCost Cube.sliceCost
  apply Nat.le_trans (Nat.sub_le _ _)
  apply Nat.le_trans (Nat.mul_le_mul (pieces_le hb b)
    (Nat.add_le_add (Nat.mul_le_mul (pieces_le hb a)
      (Nat.mul_le_mul_right _ (pieces_le hb c))) (Nat.mul_le_mul a c)))
  rw [Nat.mul_add,Nat.mul_add (D^3),Nat.pow_succ,Nat.pow_two]
  exact Nat.le_of_eq (by ac_rfl)

-- Reuse the largest aligned interior at the next level. Cutting
-- off the three disjoint remainders at this level gives at most
-- three additional rectangles per bit of the shortest dimension.
private structure PanelPlan (field : _root_.Application.Field F) (m k n : Nat) where
  count : Nat
  build : Unit → exactCharge field m k n count

namespace PanelPlan

private def rows {i : Nat} (x : PanelPlan field m k n) (y : PanelPlan field i k n) :
    PanelPlan field (m+i) k n := by
  refine ⟨x.count+y.count,fun _ => ?_⟩
  let a := x.build ()
  let b := y.build ()
  refine ⟨.rows a.val b.val,?_⟩
  have u := a.property
  have v := b.property
  simp only [price,plus]
  omega

private def columns {i : Nat} (x : PanelPlan field m k n) (y : PanelPlan field m k i) :
    PanelPlan field m k (n+i) := by
  refine ⟨x.count+y.count,fun _ => ?_⟩
  let a := x.build ()
  let b := y.build ()
  refine ⟨.columns a.val b.val,?_⟩
  have u := a.property
  have v := b.property
  simp only [price,plus]
  omega

private def inner {i : Nat} (x : PanelPlan field m k n) (y : PanelPlan field m i n) :
    PanelPlan field m (k+i) n := by
  refine ⟨x.count+y.count+m*n,fun _ => ?_⟩
  let a := x.build ()
  let b := y.build ()
  refine ⟨.inner a.val b.val,?_⟩
  have u := a.property
  have v := b.property
  simp only [price,plus]
  omega

private def append (T : Nat → Type) {a b : Nat} (le : a ≤ b) (head : T a)
    (join : ∀ i j, T i → T j → T (i+j)) (tail : ∀ i, 0 < i → T i) : T b := by
  by_cases fit : a = b
  · exact fit ▸ head
  exact cast (congrArg T (Nat.add_sub_of_le le))
    (join a (b-a) head (tail _ (by omega)))

private def block (field : _root_.Application.Field F) (j : Nat) :
    {q : Cube field // 0 < q.side} := by
  let f := CyclePower.binaryFrame field 0
  let reduced := Cube.recursive f.val j
  let q := reduced.val
  let code := Thunk.mk q.make
  refine ⟨⟨q.side,q.count,fun _ => code.get⟩,?_⟩
  change 0 < reduced.val.side
  rw [reduced.property.1,f.property]
  exact Nat.pow_pos (by decide)

private def region (q : {x : Cube field // 0 < x.side}) (m k n : Nat)
    (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) : PanelPlan field m k n :=
  ⟨q.val.tiledCost m k n,fun _ => q.val.tiled q.property m k n hm hk hn⟩

private def aligned (field : _root_.Application.Field F) (fuel j m k n : Nat)
    (hm : 0 < m) (hk : 0 < k) (hn : 0 < n) : PanelPlan field m k n :=
  match fuel with
  | 0 => region (block field j) m k n hm hk hn
  | left+1 => by
    let b := 2^(j+1)
    let r := b*(m/b)
    let s := b*(k/b)
    let t := b*(n/b)
    let q := Thunk.mk fun _ => block field j
    by_cases fits : 0 < r ∧ 0 < s ∧ 0 < t
    · obtain ⟨hr,hs,ht⟩ := fits
      let core := aligned field left (j+1) r s t hr hs ht
      let strip := append (fun i => PanelPlan field r s i) (Nat.mul_div_le n b) core
        (fun _ _ => columns) (fun i hi => region q.get r s i hr hs hi)
      let slab := append (fun i => PanelPlan field r i n) (Nat.mul_div_le k b) strip
        (fun _ _ => inner) (fun i hi => region q.get r i n hr hi hn)
      exact append (fun i => PanelPlan field i k n) (Nat.mul_div_le m b) slab
        (fun _ _ => rows) (fun i hi => region q.get i k n hi hk hn)
    exact region q.get m k n hm hk hn

end PanelPlan

-- A price comparison needs no coefficient tables. Only the chosen
-- code is instantiated. The lower bound at large precision is kept
-- with the quote for the minimum-over-precisions theorem.
private structure Choice (field : _root_.Application.Field F) (p m k n : Nat) where
  count : Nat
  make : 1 ≤ m → 1 ≤ k → 1 ≤ n →
    {q : MatrixMultiplicationProgram field m k n //
      (price q).1+(price q).2 ≤ count ∧
      (∀ hp : 1 ≤ p, max m (max k n) ≤ (selected field p hp).b →
        (price q).1+(price q).2 = count) ∧
      (max m (max k n) ≤ p → p ≤ (price q).1+(price q).2)}

private def Choice.take (x : Choice field p m k n) (y : Bid field p (max m (max k n))) :
    {q : Choice field p m k n // q.count ≤ x.count ∧ q.count ≤ y.cube.count} := by
  by_cases good : x.count ≤ y.cube.count
  · exact ⟨x,Nat.le_refl _,good⟩
  refine ⟨⟨y.cube.count,fun _ _ _ => ?_⟩,Nat.le_of_not_ge good,Nat.le_refl _⟩
  let t := y.cube.crop y.covers
  exact ⟨t.val,Nat.le_of_eq t.property,fun _ _ => t.property,fun h => Nat.le_trans (y.floor h) (Nat.le_of_eq t.property.symm)⟩

-- Quote the full geometry before emitting the chosen panels.
private def Choice.panels (x : Choice field p m k n) :
    {v : Choice field p m k n // v.count ≤ x.count} := by
  by_cases pos : 0 < m ∧ 0 < k ∧ 0 < n
  case neg => exact ⟨x,Nat.le_refl _⟩
  let j := (min m (min k n)).log2
  let q := PanelPlan.aligned field (j-1) 1 m k n pos.1 pos.2.1 pos.2.2
  by_cases good : q.count < x.count ∧ (max m (max k n) ≤ p → p ≤ q.count)
  · refine ⟨⟨q.count,fun _ _ _ => ?_⟩,Nat.le_of_lt good.1⟩
    let t := q.build ()
    exact ⟨t.val,Nat.le_of_eq t.property,fun _ _ => t.property,fun h =>
      Nat.le_trans (good.2 h) (Nat.le_of_eq t.property.symm)⟩
  exact ⟨x,Nat.le_refl _⟩

private def directChoice (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) : Choice field p m k n := by
  refine ⟨quotedPrice field p hp m k n,fun hm hk hn =>
    ⟨directPlan field m k n p hm hk hn hp,(quoteBound field p hp m k n hm hk hn).1,?_⟩⟩
  constructor
  · intro _ fit
    have fits : max m (max k n) ≤ (layer field p hp).b := fit
    obtain ⟨a,bc⟩ := Nat.max_le.mp fit
    obtain ⟨b,c⟩ := Nat.max_le.mp bc
    simp only [directPlan,quotedPrice,dite_eq_left fits]
    exact facePrice field p hp m k n hm hk hn a b c
  intro h
  have fits : max m (max k n) ≤ (layer field p hp).b :=
    Nat.le_trans h (selectedPrecisionFits field p hp)
  obtain ⟨a,bc⟩ := Nat.max_le.mp fits
  obtain ⟨b,c⟩ := Nat.max_le.mp bc
  simp only [directPlan, dite_eq_left fits]
  exact (terminal field p hp m k n hm hk hn a b c).property

-- Compare expanded cyclic rows with a recursive application of the
-- same convolution. An exact operation count decides whether to use it.
private def reuse (field : _root_.Application.Field F) (p a : Nat)
    (f : Frame field) (j : Nat) : Option (Bid field p a) :=
  let q := (Cube.recursive f j).val
  if h : a ≤ q.side ∧ (a ≤ p → p ≤ q.count) then some ⟨q,h.1,h.2⟩ else none

private def reuseAt (field : _root_.Application.Field F) (p a : Nat) :
    Option (Bid field p a) := Id.run do
  let k := bits (a-1)
  let first := (CyclePower.binaryFrame field 0).val
  let mut best := reuse field p a first k
  -- A larger repeated prefix can save both interpolation and descent.
  for j in [2,3,4] do
    let t := leastWidth (j-1) a
    if let some f := geometryFrame field t.val 0 then
      if let some bid := reuse field p a f.val j then
        best := some (match best with | none => bid | some x => x.best bid)
  return best

private def compactChoice (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) :
    {x : Choice field p m k n // x.count ≤ quotedPrice field p hp m k n} := by
  let x := (directChoice field p hp m k n).panels
  match reuseAt field p (max m (max k n)) with
  | none => exact x
  | some y => exact ⟨(x.val.take y).val,Nat.le_trans (x.val.take y).property.1 x.property⟩

private def Choice.byPanels (x : Choice field p m k n) (q : Cube field) (pos : 0 < q.side)
    (floor : p ≤ q.count) :
    {v : Choice field p m k n // v.count ≤ x.count ∧ v.count ≤ q.tiledCost m k n} := by
  by_cases keep : x.count ≤ q.tiledCost m k n
  · exact ⟨x,Nat.le_refl _,keep⟩
  refine ⟨⟨q.tiledCost m k n,fun hm hk hn => ?_⟩,Nat.le_of_not_ge keep,Nat.le_refl _⟩
  let t := q.tiled pos m k n hm hk hn
  exact ⟨t.val,Nat.le_of_eq t.property,fun _ _ => t.property,fun _ => Nat.le_trans floor
    (Nat.le_trans (q.tiled_floor hm hk hn) (Nat.le_of_eq t.property.symm))⟩

namespace Inner
variable {s : Seed field p}

open Mixed in
private def binaryEntry (f : Inner s) (x : Choice field p m k n) (K l : Nat)
    (ha : 0 < max m (max k n)) (room : 3^l ≤ 4^f.frame.b.log2) (keep : entryBits p f.frame.b ≤ K)
    (left : 2^l ≤ max m (max k n)) (right : max m (max k n) ≤ 2^(l+1)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^K)^(4*p)*max m (max k n)^(9*p+1)} := by
  let a := max m (max k n)
  let w := f.frame.b
  let j := max l (bits p/3)
  let q := Cube.sharedPower field j
  have cover : a ≤ q.val.side := by
    rw [q.property.1]
    exact Nat.le_trans right (Nat.pow_le_pow_right (by decide)
      (Nat.succ_le_succ (Nat.le_max_left _ _)))
  have bounds : p ≤ q.val.count ∧ q.val.count ≤ 2^entryBits p w*(a*a) :=
    by rw [Cube.sharedCount]; exact sharedEntryPrice room left
  let chosen := x.take ⟨q.val,cover,fun _ => bounds.1⟩
  refine ⟨chosen.val,chosen.property.1,?_⟩
  apply Nat.le_trans (Nat.pow_le_pow_left (Nat.le_trans chosen.property.2 bounds.2) _)
  rw [Nat.mul_pow,← Nat.pow_two,← Nat.pow_mul a]
  exact Nat.mul_le_mul (Nat.pow_le_pow_left (Nat.pow_le_pow_right (by decide : 0 < 2) keep) _)
    (Nat.pow_le_pow_right ha (by omega))

open Mixed in
private def smallEntry (f : Inner s) (x : Choice field p m k n) (K l : Nat)
    (ha : 0 < max m (max k n)) (tiny : l < f.frame.b.log2) (keep : entryBits p f.frame.b ≤ K)
    (left : 2^l ≤ max m (max k n)) (right : max m (max k n) ≤ 2^(l+1)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^K)^(4*p)*max m (max k n)^(9*p+1)} := by
  exact f.binaryEntry x K l ha (Nat.le_trans (Nat.pow_le_pow_left (by decide : 3 ≤ 4) _)
    (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt tiny))) keep left right

open Mixed in
private def withEntry (f : Inner s) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) (z K : Nat)
    (step : f.frame.b.log2 ≤ z)
    (start : firstCap f.frame.b f.frame.rank ≤ K ∨ entryBits p f.frame.b ≤ K)
    (rate : ∀ (a l d j h : Nat), 2^l*s.b^d ≤ a → (0 < d → z ≤ l) → l ≤ z+bits s.b →
      f.frame.b.log2*j+h = l → h < f.frame.b.log2 →
      let t := f.frame.b^j
      let c := ProgramConstruction.powerCost f.frame.b f.frame.b f.frame.b f.frame.rank j
      ((2^(h+1))^3*(bill s.b (s.rank+1) t c d+(t*s.b^d)*(t*s.b^d)))^(4*p) ≤
        (2^K)^(4*p)*a^(9*p+1)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^K)^(4*p)*max m (max k n)^(9*p+1)} := by
  let a := max m (max k n)
  let b := s.b
  let w := f.frame.b
  let u := f.frame.rank
  let A := w.log2
  let hb := s.basis.two
  let d := outer b z a hb
  let l := height b z a hb
  obtain ⟨low,high,above,range⟩ := windowBits b z a hb ha
  have wide : 2 ≤ w := f.wide
  have base : 2^A ≤ w := Nat.log2_self_le (by omega)
  by_cases tiny : l < A
  · have empty : d = 0 := by
      exact Nat.eq_zero_of_not_pos (fun hd => Nat.not_le_of_gt tiny (Nat.le_trans step (above hd)))
    by_cases use : firstCap w u ≤ K
    case neg =>
      have keep : entryBits p w ≤ K := start.resolve_left use
      have left : 2^l ≤ a := by
        have h : 2^l*b^d ≤ a := low
        rwa [empty,Nat.pow_zero,Nat.mul_one] at h
      have right : a ≤ 2^(l+1) := by
        have h : a < 2^(l+1)*b^d := high
        rw [empty,Nat.pow_zero,Nat.mul_one] at h
        exact Nat.le_of_lt h
      exact f.smallEntry x K l ha tiny keep left right
    have fits : a ≤ w := by
      have h : a < 2^(l+1)*b^d := high
      rw [empty,Nat.pow_zero,Nat.mul_one] at h
      exact Nat.le_trans (Nat.le_of_lt h) (Nat.le_trans (Nat.pow_le_pow_right (by decide) tiny) base)
    let q := Cube.stack s f.frame 1 0 f.fits
    obtain ⟨side,cost⟩ := f.cube_eq 1 0
    rw [Nat.pow_one,Nat.pow_zero,Nat.mul_one] at side
    rw [bill] at cost
    have floor : p ≤ q.count := by
      rw [cost]
      exact Nat.le_trans f.floor (power_floor (by omega : 0 < w) (by decide))
    let chosen := x.take ⟨q,Nat.le_trans fits (Nat.le_of_eq side.symm),fun _ => floor⟩
    have h : q.count ≤ 2^K := by
      rw [cost]
      have reserve := coreReserve wide u 1
      rw [Nat.mul_one] at reserve
      exact Nat.le_trans (Nat.le_trans (Nat.le_add_right _ _) reserve)
        (Nat.pow_le_pow_right (by decide) use)
    exact ⟨chosen.val,chosen.property.1,Nat.le_trans
      (Nat.pow_le_pow_left (Nat.le_trans chosen.property.2 h) _) (Nat.le_mul_of_pos_right _ (Nat.pow_pos ha))⟩
  have apos : 0 < A := (Nat.le_log2 (by omega : w ≠ 0)).mpr wide
  let j := l/A
  let h := l%A
  have eq : w.log2*j+h = l := Nat.div_add_mod l A
  have small : h < w.log2 := Nat.mod_lt l apos
  have hj : 1 ≤ j := (Nat.one_le_div_iff apos).mpr (Nat.le_of_not_gt tiny)
  let q := Cube.stack s f.frame j d f.fits
  obtain ⟨side,cost⟩ := f.cube_eq j d
  have pos : 0 < q.side := by
    rw [side]
    exact Nat.mul_pos (Nat.pow_pos (by omega : 0 < w)) (Nat.pow_pos (by omega : 0 < b))
  have floor : p ≤ q.count := by
    rw [cost]
    exact Nat.le_trans f.floor (Nat.le_trans (power_floor (by omega : 0 < w) hj)
      (bill_floor (Nat.succ_pos _) _ _))
  have cover : a ≤ 2^(h+1)*q.side := by
    rw [side,← Nat.mul_assoc]
    apply Nat.le_trans (Nat.le_of_lt high)
    apply Nat.mul_le_mul_right
    apply Nat.le_trans _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left base j))
    rw [← Nat.pow_mul,← Nat.pow_add,show h+1+A*j = l+1 by unfold A; omega]
    exact Nat.le_refl _
  let chosen := x.byPanels q pos floor
  refine ⟨chosen.val,chosen.property.1,?_⟩
  have covered := Nat.le_trans chosen.property.2 (q.tiled_le pos cover)
  rw [side,cost] at covered
  exact Nat.le_trans (Nat.pow_le_pow_left covered _) (rate a l d j h low above range eq small)

open Mixed in
private def panelPlanAt (f : Inner s) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) (z K : Nat)
    (step : f.frame.b.log2 ≤ z) (start : firstCap f.frame.b f.frame.rank ≤ K)
    (rate : ∀ (a l d j h : Nat), 2^l*s.b^d ≤ a → (0 < d → z ≤ l) → l ≤ z+bits s.b →
      f.frame.b.log2*j+h = l → h < f.frame.b.log2 →
      let t := f.frame.b^j
      let c := ProgramConstruction.powerCost f.frame.b f.frame.b f.frame.b f.frame.rank j
      ((2^(h+1))^3*(bill s.b (s.rank+1) t c d+(t*s.b^d)*(t*s.b^d)))^(4*p) ≤
        (2^K)^(4*p)*a^(9*p+1)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^K)^(4*p)*max m (max k n)^(9*p+1)} := by
  exact f.withEntry x ha z K step (.inl start) rate

private theorem fee_pos (s : Seed field p) : 0 < fee s :=
  Nat.pos_of_mul_pos_left
    (Nat.lt_of_lt_of_le (by omega : 0 < 6*(s.rank+1)+fee s) (roomFor s))

open Mixed in
private def panelPlan (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.panelLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  exact f.panelPlanAt x ha f.panelCut f.panelLimit (panelSwitch_ge _ _ _ _ _) (Nat.le_max_left _ _)
    (fun _ _ _ _ _ => panelRate hp f.wide s.paid (roomFor s) (fee_pos s) s.rate)

open Mixed in
private def tunedPlan (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.tunedLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  exact f.panelPlanAt x ha (f.frame.b.log2*f.bestLevel) f.tunedLimit
    (Nat.le_mul_of_pos_right _ (f.bestLevel_spec hp).1) (Nat.le_max_left _ _)
    (fun _ _ _ _ _ => levelRate hp f.wide s.paid (roomFor s) (fee_pos s) s.rate)

private def comparePlans (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.bestLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let full := f.schedule hp _ ha
  let padded := x.take full.val
  let winner := f.panelPlan hp padded.val ha
  refine ⟨winner.val,Nat.le_trans winner.property.1 padded.property.1,?_⟩
  rcases Nat.le_total f.limit f.panelLimit with h | h
  · rw [bestLimit,Nat.min_eq_left h]
    exact Nat.le_trans (Nat.pow_le_pow_left
      (Nat.le_trans winner.property.1 padded.property.2) _) full.property
  rw [bestLimit,Nat.min_eq_right h]
  exact winner.property.2

private def winner (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.cap)^(4*p)*max m (max k n)^(9*p+1)} := by
  let old := f.comparePlans hp x ha
  let tuned := f.tunedPlan hp old.val ha
  refine ⟨tuned.val,Nat.le_trans tuned.property.1 old.property.1,?_⟩
  rcases Nat.le_total f.limit f.tunedLimit with h | h
  · have dom : f.tunedLimit ≤ f.panelLimit :=
      (f.bestLevel_spec hp).2.2 f.panelCut (Mixed.panelSwitch_ge _ _ _ _ _)
    have same : f.cap = f.bestLimit := by
      rw [cap,bestLimit,Nat.min_eq_left h,Nat.min_eq_left (Nat.le_trans h dom)]
    rw [same]
    exact Nat.le_trans (Nat.pow_le_pow_left tuned.property.1 _) old.property.2
  rw [cap,Nat.min_eq_right h]
  exact tuned.property.2

open Mixed in
private def bestBasic (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.baseLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let prev := f.winner hp x ha
  by_cases keep : f.cap ≤ f.fringeLimit
  · rw [baseLimit,Nat.min_eq_left keep]
    exact prev
  have spec := f.fringeLevel_spec hp
  have start : firstCap f.frame.b f.frame.rank ≤ f.fringeLimit ∨ entryBits p f.frame.b ≤ f.fringeLimit := by
    unfold fringeLimit lightLimit exactLimit
    rcases Nat.le_total (firstCap f.frame.b f.frame.rank) (entryBits p f.frame.b) with h | h
    · left; omega
    right; omega
  let win := f.withEntry prev.val ha (f.frame.b.log2*f.fringeLevel) f.fringeLimit
    (Nat.le_mul_of_pos_right _ spec.1) start
    (fun _ _ _ _ _ => lightRate hp f.wide s.paid (roomFor s) (fee_pos s) s.rate)
  rw [baseLimit,Nat.min_eq_right (Nat.le_of_not_ge keep)]
  exact ⟨win.val,Nat.le_trans win.property.1 prev.property.1,win.property.2⟩

open Mixed in
private def nestedPlan (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) (fit : f.canNest) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.nestedLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let a := max m (max k n)
  let b := s.b
  let w := f.frame.b
  let A := w.log2
  let i := f.heightIndex
  let Z := (binaryHeight A).val
  let z := Z+A*i
  let hb := s.basis.two
  let d := outer b z a hb
  let l := height b z a hb
  obtain ⟨low,high,above,range⟩ := windowBits b z a hb ha
  have wide : 2 ≤ w := f.wide
  have pos : 0 < A := (Nat.le_log2 (by omega : w ≠ 0)).mpr wide
  have short : A ≤ Z := (binaryHeight A).property.2 _ (Nat.pow_le_pow_left (by decide) _)
  have liveZ := Nat.lt_of_lt_of_le pos short
  by_cases tiny : l < Z
  · have empty : d = 0 := Nat.eq_zero_of_not_pos fun hd => Nat.not_le_of_gt tiny
      (Nat.le_trans (Nat.le_add_right _ _) (above hd))
    have left : 2^l*b^d ≤ a := low
    have right : a < 2^(l+1)*b^d := high
    rw [empty,Nat.pow_zero,Nat.mul_one] at left right
    exact f.binaryEntry x f.nestedLimit l ha (Nat.le_trans
      (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt tiny)) (binaryHeight A).property.1)
      (Nat.le_max_left _ _) left (Nat.le_of_lt right)
  let v := l-Z
  let j := v/A
  let h := v%A
  have len : Z+v = l := Nat.add_sub_of_le (Nat.le_of_not_gt tiny)
  have eq : A*j+h = v := Nat.div_add_mod v A
  have small : h < A := Nat.mod_lt _ pos
  let q := Cube.sharedNest s f.frame Z j d liveZ fit.1 fit.2.1
  have base : 2^A ≤ w := Nat.log2_self_le (by omega)
  have live : 0 < q.val.side := by
    rw [q.property.1]
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by omega : 0 < w)))
      (Nat.pow_pos (by omega : 0 < b))
  have floor : p ≤ q.val.count := by
    rw [q.property.2]
    apply Nat.le_trans _ (bill_floor (Nat.succ_pos _) _ _)
    apply Nat.le_trans _ (bill_floor (Nat.succ_pos _) _ _)
    have power : p ≤ 2^Z := Nat.le_trans (fitsBits p) (Nat.pow_le_pow_right (by decide) (Nat.le_trans fit.2.2 short))
    have lower : 2^Z ≤ 2*12^(Z-1) := by
      have h := Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left (by decide : 2 ≤ 12) (Z-1))
      rwa [← Nat.pow_succ',show (Z-1).succ = Z by omega] at h
    exact Nat.le_trans power (Nat.le_trans lower (Nat.le_trans
      (Nat.mul_le_mul_right _ (by decide : 2 ≤ 4)) (openingBounds (Z-1)).1))
  have cover : a ≤ 2^(h+1)*q.val.side := by
    rw [q.property.1,← Nat.mul_assoc]
    apply Nat.le_trans (Nat.le_of_lt high)
    apply Nat.mul_le_mul_right
    apply Nat.le_trans _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left base j)))
    rw [← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add]
    apply Nat.pow_le_pow_right (by decide)
    change l+1 ≤ h+1+(Z+A*j)
    omega
  let win := x.byPanels q.val live floor
  refine ⟨win.val,win.property.1,?_⟩
  have used := Nat.le_trans win.property.2 (q.val.tiled_le live cover)
  rw [q.property.1,q.property.2] at used
  have low' : 2^(Z+v)*b^d ≤ a := by rw [len]; exact low
  have above' : 0 < d → A*i ≤ v := fun hd => Nat.le_of_add_le_add_left
    (Nat.le_trans (above hd) (Nat.le_of_eq len.symm))
  have range' : v ≤ A*i+bits b := by
    have h' : l ≤ Z+A*i+bits b := range
    omega
  have saved := charge_mono (charge_mono (openingBounds (Z-1)).2 w (f.frame.rank+1)
    (2^Z) j) b (s.rank+1) (2^Z*w^j) d
  have kept := Nat.le_trans used (Nat.mul_le_mul_left _ (Nat.add_le_add_right saved _))
  exact Nat.le_trans (Nat.pow_le_pow_left kept _) (nestedRate hp f.wide s.paid
    (roomFor s) (fee_pos s) s.rate low' above' range' eq small)

open Mixed in
private def Prefix.shortPlan {f : Inner s} (g : Prefix f) (hp : 1 ≤ p) (x : Choice field p m k n)
    (l : Nat) (tiny : l < g.frame.b.log2*g.depth)
    (left : 2^l ≤ max m (max k n)) (right : max m (max k n) ≤ 2^(l+1)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^g.limit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let v := g.frame.b
  let j := stages v l
  let q := Cube.power g.frame j
  have wide : 2 ≤ v := g.wide
  have pos : 0 < v.log2 := (Nat.le_log2 (by omega : v ≠ 0)).mpr wide
  have fits : stages v l ≤ g.depth := (Nat.div_lt_iff_lt_mul pos).mpr
    (Nat.lt_of_lt_of_eq tiny (Nat.mul_comm _ _))
  have cover : max m (max k n) ≤ q.side := by
    apply Nat.le_trans right
    apply Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) (stageBounds wide l).1)
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (Nat.log2_self_le (by omega : v ≠ 0)) _
  have price : q.count = ProgramConstruction.powerCost v v v g.frame.rank j := by
    change (powerBill v g.frame.rank j).1 = _
    rw [powerBill_eq]
  have floor : p ≤ q.count := by
    rw [price]
    exact Nat.le_trans g.floor (power_floor (by omega) (Nat.succ_pos _))
  let chosen := x.take ⟨q,cover,fun _ => floor⟩
  refine ⟨chosen.val,chosen.property.1,?_⟩
  have low := Nat.le_trans chosen.property.2 (Nat.le_of_eq price)
  have pay : chosen.val.count ≤ 2^(g.limit+(2*l+credit p l)) :=
    Nat.le_trans (Nat.le_trans low (coreBits hp wide fits)) (Nat.pow_le_pow_right (by decide)
      (Nat.add_le_add_right (prefixPaid hp g.speed g.frame.rank f.startBits g.depth).1 _))
  have bound : 2^l*1^0 ≤ max m (max k n) := by rwa [Nat.pow_zero,Nat.mul_one]
  apply liftRate (L := 1) (by simp) bound
  rw [Nat.pow_zero,Nat.mul_one,← Nat.pow_add]
  exact pay

open Mixed in
private def Prefix.plan {f : Inner s} (g : Prefix f) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^g.limit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let a := max m (max k n)
  let b := s.b
  let w := f.frame.b
  let A := w.log2
  let i := f.heightIndex
  let Z := g.frame.b.log2*g.depth
  let z := Z+A*i
  let hb := s.basis.two
  let d := outer b z a hb
  let l := height b z a hb
  obtain ⟨low,high,above,range⟩ := windowBits b z a hb ha
  have wide : 2 ≤ w := f.wide
  have pos : 0 < A := (Nat.le_log2 (by omega : w ≠ 0)).mpr wide
  by_cases tiny : l < Z
  · have empty : d = 0 := Nat.eq_zero_of_not_pos fun hd => Nat.not_le_of_gt tiny
      (Nat.le_trans (Nat.le_add_right _ _) (above hd))
    have left : 2^l*b^d ≤ a := low
    have right : a < 2^(l+1)*b^d := high
    rw [empty,Nat.pow_zero,Nat.mul_one] at left right
    exact g.shortPlan hp x l tiny left (Nat.le_of_lt right)
  let v := l-Z
  let j := v/A
  let h := v%A
  have len : Z+v = l := Nat.add_sub_of_le (Nat.le_of_not_gt tiny)
  have eq : A*j+h = v := Nat.div_add_mod v A
  have small : h < A := Nat.mod_lt _ pos
  let q := Cube.prefixPower s f.frame g.frame g.depth j d g.inside g.outside
  have base : 2^A ≤ w := Nat.log2_self_le (by omega)
  have gwide := g.wide
  have first : 2^Z ≤ g.frame.b^g.depth := by
    unfold Z
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (Nat.log2_self_le (by omega)) _
  have live : 0 < q.val.side := by
    rw [q.property.1]
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by omega : 0 < g.frame.b)) (Nat.pow_pos (by omega : 0 < w)))
      (Nat.pow_pos (by omega : 0 < b))
  have floor : p ≤ q.val.count := by
    rw [q.property.2]
    apply Nat.le_trans _ (bill_floor (Nat.succ_pos _) _ _)
    apply Nat.le_trans _ (bill_floor (Nat.succ_pos _) _ _)
    exact Nat.le_trans g.floor (power_floor (by omega) (g.depth_spec hp).1)
  have cover : a ≤ 2^(h+1)*q.val.side := by
    rw [q.property.1,← Nat.mul_assoc]
    apply Nat.le_trans (Nat.le_of_lt high)
    apply Nat.mul_le_mul_right
    apply Nat.le_trans _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul first (Nat.pow_le_pow_left base j)))
    rw [← Nat.pow_mul,← Nat.pow_add,← Nat.pow_add]
    apply Nat.pow_le_pow_right (by decide)
    change l+1 ≤ h+1+(Z+A*j)
    omega
  let win := x.byPanels q.val live floor
  refine ⟨win.val,win.property.1,?_⟩
  have used := Nat.le_trans win.property.2 (q.val.tiled_le live cover)
  rw [q.property.1,q.property.2] at used
  have low' : 2^(Z+v)*b^d ≤ a := by rw [len]; exact low
  have above' : 0 < d → A*i ≤ v := fun hd => Nat.le_of_add_le_add_left
    (Nat.le_trans (above hd) (Nat.le_of_eq len.symm))
  have range' : v ≤ A*i+bits b := by
    have h' : l ≤ Z+A*i+bits b := range
    omega
  exact Nat.le_trans (Nat.pow_le_pow_left used _) (prefixRate hp f.wide g.wide g.short
    (g.depth_spec hp).2.1 g.speed s.paid (roomFor s) (fee_pos s) s.rate low' above' range' eq small)

private def bestPanels (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.reducedLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let prev := f.bestBasic hp x ha
  by_cases fit : f.canNest
  case neg => rw [reducedLimit,ite_eq_right fit]; exact prev
  rw [reducedLimit,ite_eq_left fit]
  by_cases h : f.baseLimit ≤ f.nestedLimit
  · rw [Nat.min_eq_left h]; exact prev
  let win := f.nestedPlan hp prev.val ha fit
  rw [Nat.min_eq_right (Nat.le_of_not_ge h)]
  exact ⟨win.val,Nat.le_trans win.property.1 prev.property.1,win.property.2⟩

private def bestDeep (f : Inner s) (hp : 1 ≤ p) (x : Choice field p m k n)
    (ha : 0 < max m (max k n)) :
    {v : Choice field p m k n // v.count ≤ x.count ∧
      v.count^(4*p) ≤ (2^f.deepLimit)^(4*p)*max m (max k n)^(9*p+1)} := by
  let prev := f.bestPanels hp x ha
  unfold deepLimit
  cases h : f.prepare with
  | none => exact prev
  | some g =>
    dsimp only
    by_cases good : f.reducedLimit ≤ g.limit
    · rw [Nat.min_eq_left good]; exact prev
    let win := g.plan hp prev.val ha
    rw [Nat.min_eq_right (Nat.le_of_not_ge good)]
    exact ⟨win.val,Nat.le_trans win.property.1 prev.property.1,win.property.2⟩

end Inner

-- The fixed threshold lets cheap known sizes skip construction of a
-- potentially enormous outer radix. Its full cost is included here.
private def combined {s : Seed field p} (cap : Nat) (next : Unit → Option (Inner s)) :=
  match next () with
  | none => cap
  | some f => min cap (max (2^128) (2^f.deepLimit))

-- The outer seed is computational data even in the index of Inner.
-- Delay that index too, so a small quote needs no global seed.
private def selectAt (seed : Thunk (Seed field p)) (hp : 1 ≤ p) (x : Choice field p m k n)
    (cap : Nat) (next : Unit → Option (Inner seed.get))
    (base : 1 ≤ m → 1 ≤ k → 1 ≤ n → x.count^(4*p) ≤ cap^(4*p)*max m (max k n)^(9*p+1)) :
    {v : Choice field p m k n // 1 ≤ m → 1 ≤ k → 1 ≤ n →
      v.count^(4*p) ≤ (combined cap next)^(4*p)*max m (max k n)^(9*p+1)} := by
  let a := max m (max k n)
  by_cases cheap : x.count ≤ 2^128
  · refine ⟨x,fun hm hk hn => ?_⟩
    unfold combined
    split
    · exact base hm hk hn
    apply bothCaps (base hm hk hn)
    have pos : 0 < a := Nat.lt_of_lt_of_le hm (Nat.le_max_left _ _)
    exact Nat.le_trans (Nat.pow_le_pow_left (Nat.le_trans cheap (Nat.le_max_left _ _)) _)
      (Nat.le_mul_of_pos_right _ (Nat.pow_pos pos))
  by_cases pos : 0 < a
  case neg => exact ⟨x,fun hm _ _ => False.elim (pos (Nat.lt_of_lt_of_le hm (Nat.le_max_left _ _)))⟩
  cases h : next () with
  | none =>
    refine ⟨x,?_⟩
    rw [combined,h]
    exact base
  | some f =>
    let winner := f.bestDeep hp x pos
    refine ⟨winner.val,fun hm hk hn => ?_⟩
    rw [combined,h]
    apply bothCaps
    · exact Nat.le_trans (Nat.pow_le_pow_left winner.property.1 _) (base hm hk hn)
    exact Nat.le_trans winner.property.2 (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (Nat.le_max_right _ _) _))

def uniformFactor (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :=
  combined (envelopeFactor field p hp) (fun _ => Inner.pick field p hp)

private theorem combined_le {s : Seed field p} (cap : Nat) (next : Unit → Option (Inner s)) :
    combined cap next ≤ cap := by
  unfold combined
  split
  · exact Nat.le_refl _
  exact Nat.min_le_left _ _

private theorem uniform_le (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    uniformFactor field p hp ≤ envelopeFactor field p hp :=
  combined_le (envelopeFactor field p hp) (fun _ => Inner.pick field p hp)

private def selectQuoted (seed : Thunk (Seed field p)) (hp : 1 ≤ p) (cap quote C : Nat)
    (next : Unit → Option (Inner seed.get))
    (x : {v : Choice field p m k n // v.count ≤ quote})
    (base : 1 ≤ m → 1 ≤ k → 1 ≤ n →
      quote^(4*p) ≤ C^(4*p)*max m (max k n)^(9*p+1) ∧ C ≤ cap) :
    {v : Choice field p m k n // 1 ≤ m → 1 ≤ k → 1 ≤ n →
      v.count^(4*p) ≤ (combined cap next)^(4*p)*max m (max k n)^(9*p+1)} :=
  selectAt seed hp x.val cap next fun hm hk hn =>
    let bound := base hm hk hn
    Nat.le_trans (Nat.pow_le_pow_left x.property _) (Nat.le_trans bound.1
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left bound.2 _)))

private def selectedPlan (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) :
    {x : Choice field p m k n // 1 ≤ m → 1 ≤ k → 1 ≤ n →
      x.count^(4*p) ≤ (uniformFactor field p hp)^(4*p)*max m (max k n)^(9*p+1)} :=
  selectQuoted (Thunk.mk fun _ => selected field p hp) hp (envelopeFactor field p hp)
    (quotedPrice field p hp m k n) (envelope field p hp m k n)
    (fun _ => Inner.pick field p hp) (compactChoice field p hp m k n)
    (fun hm hk hn => (quoteBound field p hp m k n hm hk hn).2)

-- The integer charge is useful independently of the rounded factor.
-- It can be read without materializing the arithmetic circuit.
public def quotedOperations (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) := (selectedPlan field p hp m k n).val.count

def rectangleFactor (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) :=
  exactFactor p (max m (max k n)) (quotedOperations field p hp m k n)

def compile (field : _root_.Application.Field F) (m k n p : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (hp : 1 ≤ p) :
    MatrixMultiplicationProgram field m k n :=
  ((selectedPlan field p hp m k n).val.make hm hk hn).val

public theorem quotedOperations_spec (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (compile field m k n p hm hk hn hp)
    let T := quotedOperations field p hp m k n
    c.1 + c.2 ≤ T ∧ (max m (max k n) ≤ (selected field p hp).b → c.1 + c.2 = T) := by
  let program := (selectedPlan field p hp m k n).val.make hm hk hn
  exact ⟨program.property.1,program.property.2.1 hp⟩

theorem rectangleGuarantee (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (compile field m k n p hm hk hn hp)
    let C := rectangleFactor field p hp m k n
    ((c.1 + c.2) ^ (4*p) ≤ C ^ (4*p) * max m (max k n) ^ (9*p+1) ∧
      C ≤ uniformFactor field p hp) ∧
    (max m (max k n) ≤ (selected field p hp).b → ∀ D : Nat,
      (c.1 + c.2) ^ (4*p) ≤ D ^ (4*p) * max m (max k n) ^ (9*p+1) → C ≤ D) := by
  let result := selectedPlan field p hp m k n
  have program := quotedOperations_spec field p hp m k n hm hk hn
  have paid := exactFactor_spec (cost := quotedOperations field p hp m k n) hp
    (Nat.lt_of_lt_of_le hm (Nat.le_max_left m (max k n)))
  refine ⟨⟨Nat.le_trans (Nat.pow_le_pow_left program.1 _) paid.1,
    paid.2 _ (result.property hm hk hn)⟩,?_⟩
  intro fit D h
  exact paid.2 D (Nat.le_trans
    (Nat.pow_le_pow_left (Nat.le_of_eq (program.2 fit).symm) _) h)

theorem rectangleBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (compile field m k n p hm hk hn hp)
    let C := rectangleFactor field p hp m k n
    (c.1 + c.2) ^ (4*p) ≤ C ^ (4*p) * max m (max k n) ^ (9*p+1) ∧
      C ≤ uniformFactor field p hp :=
  (rectangleGuarantee field p hp m k n hm hk hn).1

theorem uniformBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (compile field m k n p hm hk hn hp)
    (c.1 + c.2) ^ (4*p) ≤ (uniformFactor field p hp) ^ (4*p) * max m (max k n) ^ (9*p+1) := by
  have bound := rectangleBound field p hp m k n hm hk hn
  exact Nat.le_trans bound.1 (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left bound.2 _))

-- Hold the side and the rank fixed. Compare with the former reserve
-- and the smaller of the two former unit budgets, before taking powers.
private theorem gridSavings (s : Seed field p) (hp : 1 ≤ p)
    (wide : 2^16 ≤ s.b) (area : s.b*s.b ≤ s.rank)
    (scale : s.L = boundaryScale s.b s.rank p) :
    let previous := 4 * ceilRatio (4*s.b) (4+s.rank/(s.b*s.b)) *
      min (7*s.rank+2) (8*(s.b*s.b)+1)
    5 * max (7*s.rank+2) s.gridFactor ≤ previous ∧ previous ≤ s.factor := by
  let a := s.b*s.b
  have big := s.large
  have bp : 0 < s.b := by omega
  have ap : 256 ≤ a := Nat.le_trans big (Nat.le_mul_of_pos_right _ bp)
  have log : 16 ≤ s.b.log2 := (Nat.le_log2 (Nat.ne_of_gt bp)).2 wide
  have growth : 16 ≤ s.L := by
    rw [scale]
    refine Nat.le_trans (m := 2^((s.b.log2*(p+1))/(4*p))) ?_ (Nat.le_max_right _ _)
    change 2^4 ≤ _
    exact Nat.pow_le_pow_right (by decide) ((Nat.le_div_iff_mul_le (by omega)).2
      (Nat.le_trans (by omega : 4*(4*p) ≤ 16*(p+1)) (Nat.mul_le_mul_right _ log)))
  have sq : s.L*s.L ≤ s.b := by
    apply (Nat.pow_le_pow_iff_left (by omega : 2*p ≠ 0)).mp
    rw [← Nat.pow_two, ← Nat.pow_mul, show 2*(2*p) = 4*p by omega]
    exact Nat.le_trans s.rate (Nat.pow_le_pow_right bp (by omega))
  have quotient : 5*s.rank/a ≤ s.L := by rw [scale]; exact Nat.le_max_left _ _
  have price : 5*s.rank < a*s.L + a := by
    have h := (Nat.div_lt_iff_lt_mul (by omega : 0 < a)).mp (Nat.lt_succ_of_le quotient)
    rwa [Nat.succ_mul s.L, Nat.mul_comm s.L] at h
  have split {x y z : Nat} (hx : 5*x ≤ z) (hy : 5*y ≤ z) : 5*max x y ≤ z := by
    rcases Nat.le_total x y with h | h
    · rwa [Nat.max_eq_right h]
    · rwa [Nat.max_eq_left h]
  have units : 5*s.unitCost ≤ 7*a := by
    have la := Nat.mul_le_mul_left a growth
    have al := Nat.mul_le_mul_right s.L ap
    have gap := Nat.mul_le_mul_right s.L growth
    have face := Nat.mul_le_mul_left a (Nat.le_trans gap sq)
    have ab := Nat.mul_le_mul_right s.b ap
    rw [Nat.mul_comm a 16] at la
    rw [Nat.mul_left_comm a 16] at face
    unfold unitCost
    apply split
    · apply Nat.le_of_mul_le_mul_right _ bp
      rw [Nat.mul_assoc, Nat.mul_assoc 7]
      unfold ceilRatio
      have h := Nat.div_mul_le_self (7*s.rank+2+s.b-1) s.b
      omega
    have pos : 0 < s.L-1 := by omega
    by_cases small : ceilRatio (6*s.rank) (s.L-1) ≤ 1
    · rw [Nat.max_eq_left small]; omega
    rw [Nat.max_eq_right (Nat.le_of_not_ge small)]
    have h := Nat.div_mul_le_self (6*s.rank+(s.L-1)-1) (s.L-1)
    apply Nat.le_of_mul_le_mul_right _ pos
    rw [Nat.mul_assoc, Nat.add_mul, Nat.one_mul, Nat.mul_assoc 7,
      Nat.mul_sub a, Nat.mul_one]
    unfold ceilRatio
    omega
  have reserve : 4*s.L ≤ s.reserve :=
    Nat.le_of_mul_le_mul_right (by
      rw [Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left 4 sq) s.reserve_spec.1) (by omega : 0 < s.L)
  have paid : 5 * max (7*s.rank+2) s.gridFactor ≤ 4*s.reserve*(7*a) := by
    apply split
    · have h := Nat.mul_le_mul_left a reserve
      rw [Nat.mul_left_comm a 4] at h
      rw [Nat.mul_assoc, Nat.mul_left_comm s.reserve 7, Nat.mul_comm s.reserve a]
      omega
    unfold gridFactor
    rw [Nat.mul_left_comm]
    exact Nat.mul_le_mul_left _ units
  have lower : 4+s.rank/a ≤ s.L := by
    apply Nat.le_trans _ quotient
    rw [Nat.le_div_iff_mul_le (by omega : 0 < a), Nat.add_mul]
    have := Nat.div_mul_le_self s.rank a
    omega
  have old := ceil_spec (v := 4*s.b) (w := 4+s.rank/a)
    (Nat.lt_of_lt_of_le (by decide : 0 < 4) (Nat.le_add_right _ _))
  have smaller := (ceil_spec (v := 4*s.b) (w := s.L) (by omega)).2 _
    (Nat.le_trans old.1 (Nat.mul_le_mul_left _ lower))
  have room : 4*s.b ≤ s.b*(4+s.rank/a) := by
    rw [Nat.mul_comm 4]
    exact Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
  have budget : 7*a ≤ min (7*s.rank+2) (8*a+1) := by omega
  exact ⟨Nat.le_trans paid (Nat.mul_le_mul (Nat.mul_le_mul_left 4 smaller) budget),
    Nat.mul_le_mul (Nat.mul_le_mul_left 4 (old.2 s.b room)) (Nat.min_le_left _ _)⟩

-- This is a comparison before raising the coefficient to 4p. A
-- larger admissible L reduces both the number of reserved blocks and
-- the cost per block, including the rounded replenishment term.
private theorem scaleSavings (s : Seed field p) (hp : 1 ≤ p) :
    let t := s.refineScale hp
    max (7*t.rank+2) (min t.gridFactor t.panelFactor) ≤
      max (7*s.rank+2) (min s.gridFactor s.panelFactor) := by
  let t := s.refineScale hp
  have order : s.L ≤ t.L := Nat.le_max_left _ _
  have growth := s.growth
  have smaller (a : Nat) {x y : Nat} (pos : 0 < x) (le : x ≤ y) :
      ceilRatio a y ≤ ceilRatio a x :=
    (ceil_spec (Nat.lt_of_lt_of_le pos le)).2 _
      (Nat.le_trans (ceil_spec pos).1 (Nat.mul_le_mul_left _ le))
  have unit : t.unitCost ≤ s.unitCost := by
    have h := smaller (6*s.rank) (by omega : 0 < s.L-1) (Nat.sub_le_sub_right order 1)
    unfold unitCost
    change max (ceilRatio (7*s.rank+2) s.b) (max 1 (ceilRatio (6*s.rank) (t.L-1))+1) ≤ _
    omega
  have grid : t.gridFactor ≤ s.gridFactor :=
    Nat.mul_le_mul (Nat.mul_le_mul_left 4 (smaller (4*s.b) (by omega) order)) unit
  have panels : t.panelFactor ≤ s.panelFactor :=
    Nat.mul_le_mul (smaller (25*s.b) (by omega) (Nat.mul_le_mul_left 8 order)) unit
  change max (7*s.rank+2) (min t.gridFactor t.panelFactor) ≤ _
  omega

theorem compiledBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := price (compile field m k n p hm hk hn hp)
    (c.1 + c.2) ^ (4*p) ≤ (selected field p hp).factor ^ (4*p) * max m (max k n) ^ (9*p+1) := by
  let s := assemble field p hp (layer field p hp) (Nat.le_max_left _ _)
  have wide : 2^16 ≤ s.b :=
    Nat.le_trans (by decide : 2^16 ≤ 2^128) (available field p hp 16).property
  have area := areaLower field s.b s.rank s.data (Nat.lt_of_lt_of_le (by decide) s.large)
  have saving := s.gridSavings hp wide area rfl
  have gain := assembledGrowth field p hp
  have five : 5 * uniformFactor field p hp ≤ s.gridFactor := by
    have earlier := s.scaleSavings hp
    have cheaper : uniformFactor field p hp ≤ max (7*s.rank+2) (min s.gridFactor s.panelFactor) :=
      Nat.le_trans (uniform_le field p hp) (Nat.le_trans (Nat.max_le.mpr ⟨Nat.le_trans ((selected field p hp).faceFactor_le area)
        (Nat.le_max_left _ _),Nat.le_trans (Nat.min_le_left _ _) (Nat.le_max_right _ _)⟩) earlier)
    apply Nat.le_trans (Nat.mul_le_mul_left 5 cheaper)
    rcases Nat.le_total (min s.gridFactor s.panelFactor) (7*s.rank+2) with h | h
    · rw [Nat.max_eq_left h]; exact (s.panelFaces hp gain area).2
    rw [Nat.max_eq_right h]
    apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
    unfold panelFactor gridFactor
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (s.panelBounds hp gain).2.2
  have le : 25 * uniformFactor field p hp ≤ s.factor := by
    change 5 * 5 * uniformFactor field p hp ≤ s.factor
    rw [Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left 5 (Nat.le_trans five (Nat.le_max_right _ _)))
      (Nat.le_trans saving.1 saving.2)
  exact Nat.le_trans (uniformBound field p hp m k n hm hk hn)
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left
      (Nat.le_trans (Nat.le_mul_of_pos_left _ (by decide : 0 < 25)) le) _))

-- Comparison concerns the actual selected certificate, not a hypothetical
-- rank search. The old certificate occurs only in the erased proof.
private theorem strictlyImprovesPublishedFactor
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    (selected field p hp).factor < (published field p hp).factor := by
  let a := selected field p hp
  let b := published field p hp
  have improves : (a.b < b.b ∧ a.rank ≤ b.rank) ∨ a.rank < b.b :=
    (layer field p hp).improves
  obtain ⟨hb, hr⟩ : a.b < b.b ∧ a.rank ≤ b.rank := by
    rcases improves with h | h
    · exact h
    · exact ⟨Nat.lt_of_le_of_lt a.rankLower h, Nat.le_trans (Nat.le_of_lt h) b.rankLower⟩
  have hh : 7*a.rank+2 ≤ 7*b.rank+2 := by omega
  unfold factor
  exact Nat.lt_of_lt_of_le
    (Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_left hb (by decide : 0 < 4))
      (by omega : 0 < 7*a.rank+2))
    (Nat.mul_le_mul_left _ hh)

theorem originalBound (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let cert := @rdpc.MatrixMultiplicationExponent.Application.squareCompiledRankCertificate F
      (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)
    let b := FiniteData.pow cert.1 (FiniteData.mul 8 p)
    let multiplier := Nat.succ (ProgramConstruction.squareIntegerBudgetConstant b cert.2.1
      (FiniteData.mul 4 p) (FiniteData.add (FiniteData.mul 9 p) 1))
    let c := price (compile field m k n p hm hk hn hp)
    (c.1 + c.2) ^ (4*p) ≤ multiplier^(4*p) * max m (max k n) ^ (9*p+1) := by
  let s := selected field p hp
  let old := published field p hp
  refine Nat.le_trans (compiledBound field p hp m k n hm hk hn)
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left ?_ _))
  apply Nat.le_trans (Nat.le_of_lt (strictlyImprovesPublishedFactor field p hp))
  change old.factor ≤ Nat.succ (FiniteData.mul
    (FiniteData.pow (old.overhead+1) (FiniteData.mul 4 p))
    (FiniteData.pow old.b (FiniteData.add (FiniteData.mul 9 p) 1)))
  simp only [bookMul_eq, bookPow_eq, bookAdd_eq]
  exact old.dominated hp

-- Work in fourth powers, so the output is exact even when the
-- fourth root of the size is irrational. A denominator d requests
-- the least numerator on the 1/d grid, including d=1.
public def numerator (T a d : Nat) : Nat :=
  (leastWidth 3 (ceilRatio ((T*d)^4) (a^9))).val

public theorem numerator_iff (T a d b : Nat) (ha : 0 < a) :
    numerator T a d ≤ b ↔ (T*d)^4 ≤ b^4*a^9 := by
  let y := ceilRatio ((T*d)^4) (a^9)
  let x := leastWidth 3 y
  have paid := ceil_spec (v := (T*d)^4) (Nat.pow_pos ha : 0 < a^9)
  constructor
  · intro h
    have width : y ≤ b^4 := Nat.le_trans x.property.1 (Nat.pow_le_pow_left h _)
    exact Nat.le_trans paid.1 (Nat.mul_le_mul_right _ width)
  intro h
  exact Nat.le_of_not_gt (fun e => Nat.not_le_of_lt (x.property.2 b e) (paid.2 (b^4) h))

-- A quote is exact through the selected seed width. For a larger
-- input the general grid may leave slack, so use its actual charge.
private def actual (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (p : Nat) (hp : 1 ≤ p) :=
  letI := fitsDecision field p hp (max m (max k n))
  if max m (max k n) ≤ (layer field p hp).b then quotedOperations field p hp m k n
  else
    let c := price (compile field m k n p hm hk hn hp)
    c.1+c.2

private theorem actual_eq (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (p : Nat) (hp : 1 ≤ p) :
    let c := price (compile field m k n p hm hk hn hp)
    actual field m k n hm hk hn p hp = c.1+c.2 := by
  unfold actual
  dsimp only
  split
  · rename_i h
    exact ((quotedOperations_spec field p hp m k n hm hk hn).2 h).symm
  rfl

-- Precision i+1 is excluded as soon as both the maximum dimension
-- and the best observed count are at most i+1. This also excludes
-- every subsequent precision, including ties.
private structure Record (g : Nat → Nat) where
  index : Nat
  value : Nat
  correct : value = g index

private def searchPrices (g : Nat → Nat) (a : Nat)
    (floor : ∀ i, a ≤ i+1 → i+1 ≤ g i)
    (fuel i : Nat) (w : Record g) (seen : ∀ j, j < i → w.value ≤ g j)
    (room : max a w.value ≤ i+1+fuel) :
    {v : Record g // ∀ j, v.value ≤ g j} :=
  if done : max a w.value ≤ i+1 then
    ⟨w,fun j => by
      by_cases early : j < i
      · exact seen j early
      exact Nat.le_trans (by omega : w.value ≤ j+1) (floor j (by omega))⟩
  else
    match fuel with
    | 0 => False.elim (done room)
    | left+1 => by
      let c := g i
      let v : Record g := if c < w.value then ⟨i,c,rfl⟩ else w
      have keep : v.value ≤ w.value ∧ v.value ≤ g i := by
        unfold v c
        split
        · rename_i less
          exact ⟨Nat.le_of_lt less,Nat.le_refl _⟩
        rename_i stop
        exact ⟨Nat.le_refl _,Nat.le_of_not_gt stop⟩
      refine searchPrices g a floor left (i+1) v ?_ (by omega)
      intro j hj
      by_cases h : j = i
      · exact h.symm ▸ keep.2
      exact Nat.le_trans keep.1 (seen j (by omega))

-- Keep the precision and count as data. The same choice supplies
-- the program and the factor at exactly nine fourths.
public structure MinimumCost (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) where
  precision : Nat
  positive : 1 ≤ precision
  operations : Nat
  measured :
    let c := price (compile field m k n precision hm hk hn positive)
    operations = c.1+c.2
  least : ∀ (p : Nat) (hp : 1 ≤ p),
    let c := price (compile field m k n p hm hk hn hp)
    operations ≤ c.1+c.2

namespace Screening

-- All precision requests through r see the same two candidates
-- for the direct face. Above r the precision floor itself suffices.
private def faceFloor (field : _root_.Application.Field F) (a : Nat) :
    Option {r : Nat // ∀ p (hp : 1 ≤ p) (h : a ≤ (selected field p hp).b),
      r ≤ (fitted field p hp a h).val.rank} := by
  let q := (CyclePower.search (max 2 a) (Nat.le_max_left _ _) 0).val
  let f := CyclePower.frame field q.x q.k q.positive
  by_cases eq : f.val.rank = q.price
  case neg => exact none
  by_cases bitsFit : bits q.price ≤ 256
  case neg => exact none
  let other := intervalFrame field a (some q.price)
  let r := match other with
    | none => q.price
    | some y => min q.price y.val.rank
  refine some ⟨r,?_⟩
  intro p hp h
  by_cases high : r ≤ p
  · exact Nat.le_trans high (fitted field p hp a h).property.2.1
  have bound : r ≤ q.price := by
    unfold r other
    cases intervalFrame field a (some q.price)
    · exact Nat.le_refl _
    exact Nat.min_le_left _ _
  have fit : ¬ q.price < p := by omega
  have offer : ∃ y, geometryFrame field a p = some y ∧ r ≤ y.val.rank ∧
      y.val.rank ≤ q.price := by
    have exactRank : ¬ f.val.rank ≠ q.price := fun hn => hn eq
    simp only [geometryFrame,Id.run]
    rw [ite_eq_right fit,ite_eq_right exactRank]
    cases choice : intervalFrame field a (some q.price) with
    | none =>
      refine ⟨_,rfl,?_,?_⟩
      · exact Nat.le_trans bound (Nat.le_of_eq eq.symm)
      exact Nat.le_of_eq eq
    | some y =>
      have le : r ≤ y.val.rank := by
        unfold r other
        rw [choice]
        exact Nat.min_le_right _ _
      by_cases good : p ≤ y.val.rank ∧ y.val.rank ≤ q.price
      · exact ⟨y,by dsimp only; rw [ite_eq_left good]; rfl,le,good.2⟩
      dsimp only
      rw [ite_eq_right good]
      exact ⟨_,rfl,Nat.le_trans bound (Nat.le_of_eq eq.symm),Nat.le_of_eq eq⟩
  obtain ⟨y,found,lo,hi⟩ := offer
  have len : bits y.val.rank ≤ 256 := by
    by_cases zero : y.val.rank = 0
    · rw [zero]; decide
    apply Nat.le_trans _ bitsFit
    exact Nat.succ_le_succ ((Nat.le_log2 (by omega : q.price ≠ 0)).mpr
      (Nat.le_trans (Nat.log2_self_le zero) hi))
  have ok : bits y.val.rank ≤ (available field p hp ((bits y.val.rank+1)/2)).val +
      (available field p hp ((bits y.val.rank+1)/2)).val ∧ p ≤ y.val.rank := by
    have short : (bits y.val.rank+1)/2 ≤ 128 := by omega
    refine ⟨?_, Nat.le_trans (Nat.le_of_lt (Nat.lt_of_not_ge high)) lo⟩
    simp only [available,ite_eq_left short]
    exact len
  rcases y with ⟨y,cover⟩
  simp only [fitted,clipped,found,dite_eq_left ok]
  exact lo

private theorem faceLower (field : _root_.Application.Field F)
    (a : Nat) (bit : a ≤ 2^128) (p : Nat) (hp : 1 ≤ p) : a ≤ (selected field p hp).b :=
  Nat.le_trans bit (Nat.le_trans (Nat.pow_le_pow_right (by decide) (offer field p hp).base)
    ((offer field p hp).make ()).property)

private theorem directLower (field : _root_.Application.Field F) (m k n : Nat)
    (h : max m (max k n) ≤ 2^128) (p : Nat) (hp : 1 ≤ p)
    (r : Nat) (lower : ∀ i (hi : 1 ≤ i) (h : max m (max k n) ≤ (selected field i hi).b),
      r ≤ (fitted field i hi (max m (max k n)) h).val.rank) :
    r+2*r*(m*n+m*k+n*k) ≤ (directChoice field p hp m k n).count := by
  have fit : max m (max k n) ≤ (layer field p hp).b :=
    faceLower field _ h p hp
  have le := lower p hp fit
  simp only [directChoice,quotedPrice,dite_eq_left fit,faceCost]
  exact Nat.add_le_add le (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ le))

private def nextBid (field : _root_.Application.Field F) (p a : Nat)
    (x : Option (Bid field p a)) (j : Nat) : Option (Bid field p a) := Id.run do
  let mut best := x
  let t := leastWidth (j-1) a
  if let some f := geometryFrame field t.val 0 then
    if let some bid := reuse field p a f.val j then
      best := some (match best with | none => bid | some y => y.best bid)
  return best

private def yieldBid (field : _root_.Application.Field F) (p a j : Nat)
    (x : Option (Bid field p a)) : Id (ForInStep (Option (Bid field p a))) := do
  let mut best := x
  let t := leastWidth (j-1) a
  if let some f := geometryFrame field t.val 0 then
    if let some bid := reuse field p a f.val j then
      best := some (match best with | none => bid | some y => y.best bid)
  return .yield best

private theorem yield_eq (field : _root_.Application.Field F) (p a : Nat) :
    yieldBid field p a = fun j x => pure (.yield (nextBid field p a x j)) := by
  funext j x
  simp only [yieldBid,nextBid,Id.run]
  cases geometryFrame field (leastWidth (j-1) a).val 0 with
  | none => rfl
  | some f =>
    dsimp only
    cases reuse field p a f.val j <;> cases x <;> rfl

private theorem steps (field : _root_.Application.Field F) (p a : Nat) :
    let start := reuse field p a (CyclePower.binaryFrame field 0).val (bits (a-1))
    let step := nextBid field p a
    reuseAt field p a = step (step (step start 2) 3) 4 := by
  let start := reuse field p a (CyclePower.binaryFrame field 0).val (bits (a-1))
  change Id.run (do
    let y ← forIn [2,3,4] start (yieldBid field p a)
    pure y) = _
  rw [yield_eq]
  rfl

private def InBand (T : Nat) {a : Nat} (x : Option (Bid field p a)) :=
  ∃ y, x = some y ∧ T ≤ y.cube.count ∧ y.cube.count ≤ 2^128

-- Each bid is checked once without a precision floor. Raising the
-- floor can only discard it, and the first bid remains available
-- for every precision still capable of improving the record.
private def safeStep (field : _root_.Application.Field F) (a j T : Nat) :
    Option (PLift (∀ p (x : Option (Bid field p a)), InBand T x →
      InBand T (nextBid field p a x j))) := by
  by_cases room : (match geometryFrame field (leastWidth (j-1) a).val 0 with
      | none => T
      | some f => (Cube.recursive f.val j).val.count) < T
  · exact none
  refine some ⟨?_⟩
  intro p x h
  obtain ⟨y,rfl,lo,hi⟩ := h
  simp only [nextBid,Id.run]
  cases trial : geometryFrame field (leastWidth (j-1) a).val 0 with
  | none => exact ⟨y,rfl,lo,hi⟩
  | some f =>
    rw [trial] at room
    have paid : T ≤ (Cube.recursive f.val j).val.count := Nat.le_of_not_gt room
    dsimp only
    cases used : reuse field p a f.val j with
    | none => exact ⟨y,rfl,lo,hi⟩
    | some z =>
      have other : T ≤ z.cube.count := by
        simp only [reuse] at used
        split at used
        · cases used; exact paid
        cases used
      refine ⟨y.best z,rfl,?_⟩
      unfold Bid.best
      split
      · exact ⟨lo,hi⟩
      exact ⟨other,by omega⟩

private def bidBand (field : _root_.Application.Field F) (a T : Nat) :
    Option (PLift (∀ p, (a ≤ p → p ≤ T) → InBand T (reuseAt field p a))) := do
  let f := (CyclePower.binaryFrame field 0).val
  let k := bits (a-1)
  let c := (Cube.recursive f k).val
  if h : a ≤ c.side ∧ T ≤ c.count ∧ c.count ≤ 2^128 then
    let u ← safeStep field a 2 T
    let v ← safeStep field a 3 T
    let w ← safeStep field a 4 T
    return ⟨by
      intro p bounded
      rw [steps]
      apply w.down
      apply v.down
      apply u.down
      have allow : a ≤ c.side ∧ (a ≤ p → p ≤ c.count) :=
        ⟨h.1,fun le => Nat.le_trans (bounded le) h.2.1⟩
      refine ⟨⟨c,allow.1,allow.2⟩,?_,h.2⟩
      simp only [reuse]
      rw [dite_eq_left allow]
      ⟩
  none

private theorem compactBand (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (p : Nat) (hp : 1 ≤ p) (T : Nat)
    (direct : T ≤ (directChoice field p hp m k n).count)
    (panel : T ≤ (PanelPlan.aligned field ((min m (min k n)).log2-1) 1 m k n hm hk hn).count)
    (bids : InBand T (reuseAt field p (max m (max k n)))) :
    let c := (compactChoice field p hp m k n).val.count
    T ≤ c ∧ c ≤ 2^128 := by
  let x := directChoice field p hp m k n
  have px : T ≤ x.panels.val.count := by
    have pos : 0 < m ∧ 0 < k ∧ 0 < n := ⟨hm,hk,hn⟩
    simp only [Choice.panels,dite_eq_left pos]
    split
    · exact panel
    exact direct
  obtain ⟨b,got,lo,hi⟩ := bids
  simp only [compactChoice,got]
  refine ⟨?_,Nat.le_trans (x.panels.val.take b).property.2 hi⟩
  unfold Choice.take
  split
  · exact px
  exact lo

private theorem cheap_eq (seed : Thunk (Seed field p)) (hp : 1 ≤ p)
    (x : Choice field p m k n) (cap : Nat) (next : Unit → Option (Inner seed.get))
    (base : 1 ≤ m → 1 ≤ k → 1 ≤ n → x.count^(4*p) ≤ cap^(4*p)*max m (max k n)^(9*p+1))
    (small : x.count ≤ 2^128) :
    (selectAt seed hp x cap next base).val = x := by
  simp only [selectAt,dite_eq_left small]

private theorem compact_eq (field : _root_.Application.Field F) (m k n : Nat)
    (p : Nat) (hp : 1 ≤ p)
    (small : (compactChoice field p hp m k n).val.count ≤ 2^128) :
    quotedOperations field p hp m k n = (compactChoice field p hp m k n).val.count := by
  unfold quotedOperations selectedPlan selectQuoted
  erw [cheap_eq _ _ _ _ _ _ small]

private def optimalAtOne (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (T : Nat) :
    Option (PLift (∀ p (hp : 1 ≤ p), T ≤ actual field m k n hm hk hn p hp)) := do
  let a := max m (max k n)
  if h : a ≤ 2^128 then
    let r ← faceFloor field a
    let dy := PanelPlan.aligned field ((min m (min k n)).log2-1) 1 m k n hm hk hn
    if bounds : T ≤ r.val+2*r.val*(m*n+m*k+n*k) ∧ T ≤ dy.count then
      let bids ← bidBand field a T
      return ⟨by
        intro p hp
        by_cases room : a ≤ p → p ≤ T
        · have band := compactBand field m k n hm hk hn p hp T (Nat.le_trans bounds.1
            (directLower field m k n h p hp r.val r.property)) bounds.2 (bids.down p room)
          have fits : max m (max k n) ≤ (layer field p hp).b := faceLower field a h p hp
          simp only [actual,ite_eq_left fits,compact_eq field m k n p hp band.2]
          exact band.1
        have big : a ≤ p := Nat.le_of_not_gt fun z => room (fun d => False.elim (Nat.not_le_of_gt z d))
        rw [actual_eq]
        exact Nat.le_trans (Nat.le_of_not_ge fun e => room (fun _ => e))
          (((selectedPlan field p hp m k n).val.make hm hk hn).property.2.2 big)⟩
  none

end Screening

private def chooseRecord (cost : (p : Nat) → 1 ≤ p → Nat) (a : Nat)
    (floor : ∀ i, a ≤ i+1 → i+1 ≤ cost (i+1) (Nat.succ_pos _))
    (fast : Option (PLift (∀ p hp, cost 1 (Nat.le_refl _) ≤ cost p hp))) :
    let g := fun i => cost (i+1) (Nat.succ_pos _)
    {v : Record g // ∀ j, v.value ≤ g j} := by
  let g := fun i => cost (i+1) (Nat.succ_pos _)
  let start : Record g := ⟨0,g 0,rfl⟩
  cases fast with
  | some h => exact ⟨start,fun i => h.down (i+1) (Nat.succ_pos _)⟩
  | none =>
    exact searchPrices g a floor (max a start.value) 1 start
      (fun j hj => by rw [Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hj)]; exact Nat.le_refl _)
      (Nat.le_add_left _ _)

private def optimize (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) : MinimumCost field m k n hm hk hn := by
  let a := max m (max k n)
  let g := fun i => actual field m k n hm hk hn (i+1) (Nat.succ_pos _)
  have floor : ∀ i, a ≤ i+1 → i+1 ≤ g i := by
    intro i h
    unfold g
    rw [actual_eq]
    exact ((selectedPlan field (i+1) (Nat.succ_pos _) m k n).val.make hm hk hn).property.2.2 h
  let win := chooseRecord (actual field m k n hm hk hn) a floor
    (Screening.optimalAtOne field m k n hm hk hn (actual field m k n hm hk hn 1 (Nat.le_refl _)))
  refine ⟨win.val.index+1,Nat.succ_pos _,win.val.value,
    Eq.trans win.val.correct (actual_eq field m k n hm hk hn _ _),?_⟩
  intro p hp
  cases p with
  | zero => omega
  | succ i => exact Nat.le_trans (win.property i) (Nat.le_of_eq (actual_eq field m k n hm hk hn _ hp))

end Seed
end Cuts

private def foldCoefficients {F α : Type} {field : _root_.Application.Field F}
    (step : α → ArithmeticPrograms.CoefficientUse F → α) :
    {m k n : Nat} → MatrixMultiplicationProgram field m k n → α → α
  | _, _, _, .leaf p, acc => step acc (Atomic.coefficients p)
  | _, _, _, .empty _, acc => acc
  | _, _, _, .rows x y, acc => foldCoefficients step y (foldCoefficients step x acc)
  | _, _, _, .columns x y, acc => foldCoefficients step y (foldCoefficients step x acc)
  | _, _, _, .inner x y, acc => foldCoefficients step y (foldCoefficients step x acc)

public def programOperationCounts {F : Type} {m k n : Nat} {field : _root_.Application.Field F}
    (program : MatrixMultiplicationProgram field m k n) : ArithmeticPrograms.OperationCounts F :=
  let price := Cuts.price program
  ⟨price.1, price.2,
    ⟨field.1, field.2.1, Thunk.mk fun _ => foldCoefficients (fun x c => x + c.positions) program 0,
     Thunk.mk fun _ => foldCoefficients (fun x c => x + c.loads) program 0,
     fun insert => foldCoefficients (fun acc c => c.collect insert acc) program⟩⟩

public def programEvalMatrixWithFieldCalls {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    Vector (Vector F n) m × (Nat × Nat) :=
  let run := Cuts.eval add mul program (Cuts.view A) (Cuts.view B)
  (Cuts.pack run.1, run.2)

public def programEvalMatrixWithCounts {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    Vector (Vector F n) m × (Nat × Nat) :=
  programEvalMatrixWithFieldCalls field program (fun x y => (field.2.2.1 x y, (1,0)))
    (fun x y => (field.2.2.2.2.1 x y, (0,1))) A B

public def programEvalMatrix {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) : Vector (Vector F n) m :=
  (programEvalMatrixWithCounts field program A B).1

public theorem programEvalMatrixWithFieldCalls_eq {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (add_eq : ∀ x y, add x y =
      (ScalarAlgebra.add F (_root_.Application.toBookField field).1 x y, (1, 0)))
    (mul_eq : ∀ x y, mul x y =
      (ScalarAlgebra.mul F (_root_.Application.toBookField field).1 x y, (0, 1)))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    programEvalMatrixWithFieldCalls field program add mul A B =
      programEvalMatrixWithCounts field program A B := by
  have ha := funext fun x => funext (add_eq x)
  have hm := funext fun x => funext (mul_eq x)
  rw [ha, hm]
  rfl

public theorem programEvalMatrixCountsExactly {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let actual := (programEvalMatrixWithCounts field program A B).2
    let expected := programOperationCounts program
    actual.1 = expected.1 ∧ actual.2 = expected.2 := by
  have h := Cuts.measured program
    (fun x y => (field.2.2.1 x y, (1,0))) (fun x y => (field.2.2.2.2.1 x y, (0,1)))
    (fun _ _ => rfl) (fun _ _ => rfl) (Cuts.view A) (Cuts.view B)
  exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

public theorem programFieldCallCountsExactly {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (add mul : F → F → F × (Nat × Nat))
    (add_eq : ∀ x y, add x y =
      (ScalarAlgebra.add F (_root_.Application.toBookField field).1 x y, (1, 0)))
    (mul_eq : ∀ x y, mul x y =
      (ScalarAlgebra.mul F (_root_.Application.toBookField field).1 x y, (0, 1)))
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let actual := (programEvalMatrixWithFieldCalls field program add mul A B).2
    let expected := programOperationCounts program
    actual.1 = expected.1 ∧ actual.2 = expected.2 := by
  rw [programEvalMatrixWithFieldCalls_eq field program add mul add_eq mul_eq A B]
  exact programEvalMatrixCountsExactly field program A B

public theorem _root_.Application.countedMultiplicationPreservesElements {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((programEvalMatrix field program A B).get i).get j =
        ((programEvalMatrixWithFieldCalls field program add mul A B).1.get i).get j := by
  exact fun _ _ => rfl

public def _root_.Application.compileRectangular {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
    (precision : Nat) (hp : 1 ≤ precision) : MatrixMultiplicationProgram field m k n :=
  Cuts.Seed.compile field m k n precision hm hk hn hp

public def compileSquareOperation (F : Type) (field : _root_.Application.Field F)
    (precision : Nat) (positivePrecision : 1 ≤ precision)
    (n : Nat) (positiveSize : 1 ≤ n) : MatrixMultiplicationProgram field n n n :=
  _root_.Application.compileRectangular field positiveSize positiveSize positiveSize precision positivePrecision

public def _root_.Application.compileSquare (F : Type) (field : _root_.Application.Field F)
    (precision : Nat) (hk : 1 ≤ precision) (n : Nat) (hn : 1 ≤ n) :
    MatrixMultiplicationProgram field n n n :=
  compileSquareOperation F field precision hk n hn

public def uniformMultiplier {F : Type} (field : _root_.Application.Field F)
    (p : Nat) (hp : 1 ≤ p) : Nat :=
  Cuts.Seed.uniformFactor field p hp

public theorem uniformPriceBound {F : Type} (field : _root_.Application.Field F)
    (p : Nat) (hp : 1 ≤ p) (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
    (c.1 + c.2) ^ (4*p) ≤ (uniformMultiplier field p hp) ^ (4*p) * max m (max k n) ^ (9*p+1) :=
  Cuts.Seed.uniformBound field p hp m k n hm hk hn

public theorem compiledPriceBound {F : Type} (field : _root_.Application.Field F)
    (p : Nat) (hp : 1 ≤ p) (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let cert := @rdpc.MatrixMultiplicationExponent.Application.squareCompiledRankCertificate F
      (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)
    let b := FiniteData.pow cert.1 (FiniteData.mul 8 p)
    let multiplier := Nat.succ (ProgramConstruction.squareIntegerBudgetConstant b cert.2.1
      (FiniteData.mul 4 p) (FiniteData.add (FiniteData.mul 9 p) 1))
    let c := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
    (c.1 + c.2) ^ (4*p) ≤ multiplier^(4*p) * max m (max k n) ^ (9*p+1) :=
  Cuts.Seed.originalBound field p hp m k n hm hk hn

namespace NineFourths
variable {F : Type}

-- The chosen precision and exact cost are shared by all denominator
-- requests and by program emission.
public def select (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :=
  Cuts.Seed.optimize field m k n hm hk hn

public def program (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :=
  let w := select field m k n hm hk hn
  _root_.Application.compileRectangular field hm hk hn w.precision w.positive

public def coefficient (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (d : Nat := 1) :=
  Cuts.Seed.numerator (select field m k n hm hk hn).operations (max m (max k n)) d

-- The exact fourth power of the minimum coefficient is T^4/a^9.
-- The inequality for b/d is decidable by a single integer comparison.
-- Both directions quantify over the original compiler at every precision.
public theorem coefficient_iff (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (d b : Nat) :
    coefficient field m k n hm hk hn d ≤ b ↔
      ∃ p : Nat, ∃ hp : 1 ≤ p,
        let c := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
        ((c.1+c.2)*d)^4 ≤ b^4*max m (max k n)^9 := by
  let w := select field m k n hm hk hn
  rw [coefficient,Cuts.Seed.numerator_iff _ _ _ _ (Nat.lt_of_lt_of_le hm (Nat.le_max_left _ _))]
  constructor
  · intro pay
    exact ⟨w.precision,w.positive,Nat.le_trans (Nat.pow_le_pow_left
      (Nat.mul_le_mul_right d (Nat.le_of_eq w.measured.symm)) 4) pay⟩
  rintro ⟨p,hp,pay⟩
  exact Nat.le_trans (Nat.pow_le_pow_left (Nat.mul_le_mul_right d (w.least p hp)) 4) pay

public theorem minimumCoefficient (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) (d : Nat) :
    let C := coefficient field m k n hm hk hn d
    let c := programOperationCounts (program field m k n hm hk hn)
    ((c.1+c.2)*d)^4 ≤ C^4*max m (max k n)^9 ∧
      ∀ (p : Nat) (hp : 1 ≤ p) (b : Nat),
        let t := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
        ((t.1+t.2)*d)^4 ≤ b^4*max m (max k n)^9 → C ≤ b := by
  let w := select field m k n hm hk hn
  let C := coefficient field m k n hm hk hn d
  have spec := coefficient_iff field m k n hm hk hn d
  refine ⟨?_,fun p hp b pay => (spec b).mpr ⟨p,hp,pay⟩⟩
  obtain ⟨p,hp,pay⟩ := (spec C).mp (Nat.le_refl _)
  have best := Nat.le_trans (Nat.le_of_eq w.measured.symm) (w.least p hp)
  exact Nat.le_trans (Nat.pow_le_pow_left (Nat.mul_le_mul_right d best) 4) pay

-- One executable witness minimizes the arithmetic price and every
-- endpoint grid simultaneously. It satisfies the original rate
-- budget for every precision chosen for comparison.
public theorem optimalProgram (field : _root_.Application.Field F) (m k n : Nat)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := programOperationCounts (program field m k n hm hk hn)
    (∀ p (hp : 1 ≤ p),
      let t := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
      c.1+c.2 ≤ t.1+t.2) ∧
    (∀ p (hp : 1 ≤ p), (c.1+c.2)^(4*p) ≤
      (uniformMultiplier field p hp)^(4*p)*max m (max k n)^(9*p+1)) ∧
    (∀ d b, ((c.1+c.2)*d)^4 ≤ b^4*max m (max k n)^9 ↔
      coefficient field m k n hm hk hn d ≤ b) := by
  let w := select field m k n hm hk hn
  have cheapest (p : Nat) (hp : 1 ≤ p) :=
    Nat.le_trans (Nat.le_of_eq w.measured.symm) (w.least p hp)
  refine ⟨cheapest,fun p hp => Nat.le_trans (Nat.pow_le_pow_left (cheapest p hp) _)
    (uniformPriceBound field p hp m k n hm hk hn),?_⟩
  intro d b
  have tight := minimumCoefficient field m k n hm hk hn d
  exact ⟨tight.2 w.precision w.positive b,fun h =>
    Nat.le_trans tight.1 (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left h _))⟩

end NineFourths

public theorem rectangularMinimumPrice {F : Type} (field : _root_.Application.Field F)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    ∃ p : Nat, ∃ hp : 1 ≤ p, ∀ (q : Nat) (hq : 1 ≤ q),
      let best := programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
      let other := programOperationCounts (_root_.Application.compileRectangular field hm hk hn q hq)
      best.1 + best.2 ≤ other.1 + other.2 :=
  let w := NineFourths.select field m k n hm hk hn
  ⟨w.precision,w.positive,(NineFourths.optimalProgram field m k n hm hk hn).1⟩

public theorem programEvalMatrixEntries {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F) (program : MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k)
    (sound : ∀ {m k n} (algorithm : MatrixFormats.MatrixAlgorithm F m k n),
      @MatrixFormats.FormalCorrect F (ScalarAlgebra.fieldRing F (_root_.Application.toBookField field))
        m k n algorithm →
      ∀ (left : FiniteData.Array (FiniteData.Array F k) m)
        (right : FiniteData.Array (FiniteData.Array F n) k)
        (row : FiniteData.Fin m) (column : FiniteData.Fin n),
        (@Rectangular.evaluateRectangularProgram F (_root_.Application.toBookField field)
          m k n left right algorithm) row column =
          ScalarAlgebra.sum F (_root_.Application.toBookField field).1 k
            (fun inner => ScalarAlgebra.mul F (_root_.Application.toBookField field).1
              (left row inner) (right inner column))) :
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((programEvalMatrix field program A B).get i).get j =
        (List.ofFn (fun l : _root_.Fin k =>
          ScalarAlgebra.mul F (_root_.Application.toBookField field).1 ((A.get i).get l) ((B.get l).get j))).foldl
            (ScalarAlgebra.add F (_root_.Application.toBookField field).1) (ScalarAlgebra.zero F (_root_.Application.toBookField field).1) := by
  intro i j
  unfold programEvalMatrix programEvalMatrixWithCounts programEvalMatrixWithFieldCalls
  refine (Cuts.unpack _ i j).trans (Cuts.values program (Cuts.view A) (Cuts.view B) ?_ i j)
  intro u v w block x y row col
  have h := Atomic.programEvalMatrixEntries field block (Cuts.pack x) (Cuts.pack y) sound row col
  change _ = (List.ofFn fun l : Fin v =>
    field.2.2.2.2.1 (Cuts.view (Cuts.pack x) row l) (Cuts.view (Cuts.pack y) l col)).foldl
      field.2.2.1 field.1 at h
  simp only [Cuts.unpack] at h
  exact h

end rdpc.MatrixMultiplicationExponent.Application.ArrayProducts
