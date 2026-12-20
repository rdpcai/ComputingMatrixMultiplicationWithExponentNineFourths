# Computing matrix multiplication with exponent nine fourths

Jon Chesterfield [research@rdpc.ai](<mailto:research@rdpc.ai>)

2026-12-20 · [Version v1.0](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/tree/v1.0>) · [GitHub](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths>) · [ORCID 0000-0002-8546-2014](<https://orcid.org/0000-0002-8546-2014>)

[DOI 10.5281/zenodo.25433780](<https://doi.org/10.5281/zenodo.25433780>)

[PDF](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/ComputingMatrixMultiplicationWithExponentNineFourths.pdf>) · [HTML](<https://rdpcai.github.io/ComputingMatrixMultiplicationWithExponentNineFourths/>) · [Lean source](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/rdpc/Paper.lean>) · [Proof](<#checking-the-proofs>)

## Abstract

This paper is distributed in Lean, HTML, PDF and Markdown. The content is the same in each form.

Given a field $F$ and a positive integer precision $p$, we compute a numerical multiplier $c$ independent of matrix size. For positive dimensions $m,k,n$ we compile the product of an $m\times k$ matrix and a $k\times n$ matrix over $F$ and compute the exact counts of field additions and multiplications. Let $s=\max(m,k,n)$. Their sum is at most $cs^{\frac{9}{4}+\frac{1}{4p}}$.

As $p$ increases, the exponent in the bound approaches $\frac{9}{4}$, the square matrix multiplication exponent established by OpenAI [\[2\]](<https://github.com/openai/math/blob/main/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/paper.pdf>). Deriving the minimal multiplier and establishing the lower bound constructively is left for future work.

## Conclusions

This closes several questions the author had about the original paper:

- The $\frac{9}{4}$ upper bound on the square matrix multiplication exponent holds constructively. [Square bound](<#square-products-as-a-specialisation>)
- The addition count has the same bound as the multiplication count. [Bounds](<#operation-bounds-for-rectangular-products>)
- The cost model can be 'count the operations' and reach the same bound. [Counts](<#counting-field-operations>) [Bound](<#operation-bounds-for-rectangular-products>)
- The bound holds with the standard definitions of matrices and fields. [Matrices](<#matrices>) [Fields](<#scalar-field>)
- For each rectangle there exists a $p$ that minimises the total number of arithmetic operations. [Minimum](<#operation-bounds-for-rectangular-products>)
- The multiplier computed in this version of the work is larger than one would wish for practical purposes. [Multiplier](<#operation-bounds-for-rectangular-products>)
- The result is concise enough to derive without mathlib. [Imports](<#import-the-implementation-library>)

The counts cover one execution of the program. Compilation depends on the field and the dimensions and precedes the choice of matrix entries.

OpenAI does not count the cost of constructing the program for a given matrix shape and neither do we. 

The code in this paper is [rdpc/Paper.lean](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/rdpc/Paper.lean>). Clone the repository [\[1\]](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths>) and install Elan. Run ` lake build ` or ` lake comparator --paranoid ` from the repository root. The pinned Lean reports only ` propext ` and ` Quot.sound ` required by this formalization.

## Scalar field

The results are with respect to matrices over a scalar field. To avoid pulling in mathlib, defining a field here.

```lean
def Field (F : Type) :=
  Σ' zero : F,
  Σ' one : F,
  Σ' add : F → F → F,
  Σ' neg : F → F,
  Σ' mul : F → F → F,
  let isUnit := fun x => ∃ y : F, mul y x = one
  Σ' inverse : (x : F) → isUnit x → F,
    ((∀ x y z, add (add x y) z = add x (add y z)) ∧
     (∀ x y, add x y = add y x) ∧
     (∀ x, add zero x = x) ∧
     (∀ x, add (neg x) x = zero) ∧
     (∀ x y z, mul (mul x y) z = mul x (mul y z)) ∧
     (∀ x y, mul x y = mul y x) ∧
     (∀ x, mul one x = x) ∧
     (∀ x y z, mul x (add y z) = add (mul x y) (mul x z))) ∧
    (one ≠ zero) ∧
    (∀ x, ¬ isUnit x → x = zero) ∧
    (∀ (x : F) (h : isUnit x), mul (inverse x h) x = one)
```

## Matrices

A matrix is a vector of rows. Not representing this as functions.

```lean
structure Matrix (F : Type) (rows columns : Nat) where
  elements : Vector (Vector F columns) rows

instance {F : Type} {rows columns : Nat} :
    GetElem (Matrix F rows columns) (Fin rows × Fin columns) F (fun _ _ => True) where
  getElem matrix index _ :=
    let (row, column) := index
    (matrix.elements.get row).get column

def dot {F : Type} {m k n : Nat} (field : Field F)
    (A : Matrix F m k) (B : Matrix F k n) (i : Fin m) (j : Fin n) : F :=
  let ⟨zero, _, add, _, mul, _, _⟩ := field
  let terms := List.ofFn (fun l : Fin k => mul A[(i, l)] B[(l, j)])
  terms.foldl add zero
```

## Import the implementation library.

The Lean paper version needs these imports at the start.

```lean
import rdpc.MatrixMultiplicationExponent.Application.ArrayProducts
import rdpc.MatrixMultiplicationExponent.Application.CountedProducts
open rdpc.MatrixMultiplicationExponent
```

## Compile a multiplication

The sequence of operations and its coefficients are compiled once for a specific field, before the matrix elements are supplied. The resulting program knows how many operations it applies.

```lean
abbrev MatrixMultiplicationProgram {F : Type} (field : Field F) (m k n : Nat) :=
  Application.ArrayProducts.MatrixMultiplicationProgram field m k n

structure OperationCounts where
  additions : Nat
  multiplications : Nat

def programOperationCounts {F : Type} {m k n : Nat} {field : Field F}
    (program : MatrixMultiplicationProgram field m k n) : OperationCounts :=
  let counts := Application.ArrayProducts.programOperationCounts program
  { additions := counts.1, multiplications := counts.2 }

def compileRectangular {F : Type} {m k n : Nat} (field : Field F)
    (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
    (precision : Nat) (hp : 1 ≤ precision) : MatrixMultiplicationProgram field m k n :=
  Application.compileRectangular field hm hk hn precision hp
```

## Matrix multiplication

Applying the compiled program computes a matrix of the right shape with the right elements.

```lean
def multiply {F : Type} {m k n : Nat} (field : Field F)
    (program : MatrixMultiplicationProgram field m k n)
    (A : Matrix F m k) (B : Matrix F k n) :
    {result : Matrix F m n // ∀ (i : Fin m) (j : Fin n),
      result[(i, j)] = dot field A B i j} :=
  let result : Matrix F m n :=
    ⟨Application.ArrayProducts.programEvalMatrix field program A.elements B.elements⟩
  ⟨result,
    Application.programEvalMatrixIsMultiplication field program A.elements B.elements⟩
```

## Counting field operations

Multiply with an augmented field that counts the add, mul operations. The result preserves the elements and the counts match the program.

```lean
structure CountingField (F : Type) where
  field : Field F

def CountingField.add {F : Type} (counting : CountingField F) (x y : F) :
    F × (Nat × Nat) :=
  let ⟨_, _, add, _, _, _, _⟩ := counting.field
  (add x y, (1, 0))

def CountingField.mul {F : Type} (counting : CountingField F) (x y : F) :
    F × (Nat × Nat) :=
  let ⟨_, _, _, _, mul, _, _⟩ := counting.field
  (mul x y, (0, 1))

def multiplyWithCounts {F : Type} {m k n : Nat} (counting : CountingField F)
    (program : MatrixMultiplicationProgram counting.field m k n)
    (A : Matrix F m k) (B : Matrix F k n) :
    {run : Matrix F m n × OperationCounts //
      run.2.additions = (programOperationCounts program).additions ∧
      run.2.multiplications = (programOperationCounts program).multiplications} :=
  let run := Application.ArrayProducts.programEvalMatrixWithFieldCalls
    counting.field program counting.add counting.mul A.elements B.elements
  ⟨(⟨run.1⟩, ⟨run.2.1, run.2.2⟩),
    Application.ArrayProducts.programFieldCallCountsExactly
      counting.field program counting.add counting.mul (fun _ _ => rfl) (fun _ _ => rfl)
      A.elements B.elements⟩

theorem multiplyWithCountsPreservesElements {F : Type} {m k n : Nat} (field : Field F)
    (program : MatrixMultiplicationProgram field m k n)
    (A : Matrix F m k) (B : Matrix F k n) :
    let plain := (multiply field program A B).val
    let counted := (multiplyWithCounts ⟨field⟩ program A B).val.1
    ∀ (i : Fin m) (j : Fin n), plain[(i, j)] = counted[(i, j)] :=
  Application.countedMultiplicationPreservesElements field program A.elements B.elements
```

## Operation bounds for rectangular products

At precision $p$, the exponent is $\frac{9}{4}+\frac{1}{4p}$. We compute a sufficient constant independent of the matrix dimensions.

```lean
def CountsWithinExponent (actual expected : OperationCounts)
    (p size multiplier : Nat) : Prop :=
  actual.additions = expected.additions ∧
  actual.multiplications = expected.multiplications ∧
  actual.additions ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1) ∧
  actual.multiplications ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1)

theorem rectangularOperationCountsWithinExponent {F : Type} (field : Field F)
    (p : Nat) (hp : 1 ≤ p) :
  let multiplier := Application.rectangularExponentMultiplier field p hp
  0 < multiplier ∧
    ∀ (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
      (A : Matrix F m k) (B : Matrix F k n),
      let program := compileRectangular field hm hk hn p hp
      let run := multiplyWithCounts ⟨field⟩ program A B
      CountsWithinExponent run.val.2 (programOperationCounts program)
        p (max m (max k n)) multiplier :=
  Application.rectangularOperationCountsMeetExponent field p hp Matrix.elements

theorem rectangularTotalArithmeticMeetsExponent {F : Type} (field : Field F)
    (p : Nat) (hp : 1 ≤ p) :
    let multiplier := Application.rectangularExponentMultiplier field p hp
    0 < multiplier ∧
      ∀ (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
        (A : Matrix F m k) (B : Matrix F k n),
        let program := compileRectangular field hm hk hn p hp
        let counts := (multiplyWithCounts ⟨field⟩ program A B).val.2
        (counts.additions + counts.multiplications) ^ (4 * p) ≤
          multiplier * max m (max k n) ^ (9 * p + 1) :=
  Application.rectangularTotalArithmeticWithinComputedBound field p hp Matrix.elements

theorem rectangularTotalMinimumExists {F : Type} (field : Field F)
    (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    ∃ p : Nat, ∃ hp : 1 ≤ p, ∀ (q : Nat) (hq : 1 ≤ q),
      let best := programOperationCounts (compileRectangular field hm hk hn p hp)
      let other := programOperationCounts (compileRectangular field hm hk hn q hq)
      best.additions + best.multiplications ≤ other.additions + other.multiplications :=
  Application.ArrayProducts.rectangularMinimumPrice field m k n hm hk hn
```

## Square products as a specialisation

Setting all three dimensions to $n$ gives the square bound with the same program and multiplier.

```lean
def compileSquare {F : Type} (field : Field F)
    (precision : Nat) (hk : 1 ≤ precision) (n : Nat) (hn : 1 ≤ n) :
    MatrixMultiplicationProgram field n n n :=
  compileRectangular field hn hn hn precision hk

theorem squareOperationCountsWithinExponent {F : Type} (field : Field F)
    (p : Nat) (hp : 1 ≤ p) :
  let multiplier := Application.squareExponentMultiplier field p hp
  0 < multiplier ∧
    ∀ (n : Nat) (hn : 1 ≤ n) (A B : Matrix F n n),
      let program := compileSquare field p hp n hn
      let run := multiplyWithCounts ⟨field⟩ program A B
      CountsWithinExponent run.val.2 (programOperationCounts program) p n multiplier :=
  Application.squareOperationCountsMeetExponent field p hp Matrix.elements

theorem squareTotalArithmeticMeetsExponent {F : Type} (field : Field F)
    (p : Nat) (hp : 1 ≤ p) :
    let multiplier := Application.squareExponentMultiplier field p hp
    0 < multiplier ∧
      ∀ (n : Nat) (hn : 1 ≤ n) (A B : Matrix F n n),
        let program := compileSquare field p hp n hn
        let counts := (multiplyWithCounts ⟨field⟩ program A B).val.2
        (counts.additions + counts.multiplications) ^ (4 * p) ≤
          multiplier * n ^ (9 * p + 1) :=
  Application.squareTotalArithmeticWithinComputedBound field p hp Matrix.elements
```

## Checking the proofs

Run ` lake build ` in the git repo with the pinned Lean toolchain. Lean prints the axioms of each paper theorem in [Results.lean](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/Results.lean>). [Audit.lean](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/Audit.lean>) checks every declaration in the paper modules, including private helpers and compiler proofs. It permits only ` propext ` and ` Quot.sound `. A dependency on ` Classical.choice ` or an admitted proof fails the build.

On Linux with bubblewrap and user namespaces, the following command also works directly from a fresh clone.

` lake comparator --paranoid `

Lake enforces [comparator.json](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths/blob/v1.0/comparator.json>) on the named theorems and definitions and replays their dependencies through the bundled kernels. There is no separate specification involved. 

## References

1. [Lean source for Computing matrix multiplication with exponent nine fourths. GitHub.](<https://github.com/rdpcai/ComputingMatrixMultiplicationWithExponentNineFourths>)
2. [OpenAI (2026). The matrix multiplication exponent is nine fourths.](<https://github.com/openai/math/blob/main/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/paper.pdf>)
