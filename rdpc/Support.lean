import Init

universe u v w
-- Prefer ordinary sums of data. A proposition on either side needs PSum.
class XMLPrimitives.SumClass (A : Sort u) (B : Sort v) where
  ty : Sort (max 1 u v)
  left : A → ty
  right : B → ty

instance (priority := low) (A : Sort u) (B : Sort v) : XMLPrimitives.SumClass A B :=
  ⟨PSum A B, PSum.inl, PSum.inr⟩
instance (A : Type u) (B : Type v) : XMLPrimitives.SumClass A B :=
  ⟨Sum A B, Sum.inl, Sum.inr⟩

macro "xmlCoproduct%" a:term:max b:term:max : term =>
  `((@XMLPrimitives.SumClass.ty $a $b inferInstance))

macro "xmlSumInl%" a:term:max b:term:max x:term:max : term =>
  `((@XMLPrimitives.SumClass.left $a $b inferInstance $x))

macro "xmlSumInr%" a:term:max b:term:max x:term:max : term =>
  `((@XMLPrimitives.SumClass.right $a $b inferInstance $x))

-- Dispatch on the scrutinee before elaborating either branch.
def Sum.xmlElim {A : Type u} {B : Type v} {C : Sort w}
    (x : Sum A B) (left : A → C) (right : B → C) : C :=
  Sum.casesOn (motive := fun _ => C) x left right
def PSum.xmlElim {A : Sort u} {B : Sort v} {C : Sort w}
    (x : PSum A B) (left : A → C) (right : B → C) : C :=
  PSum.casesOn (motive := fun _ => C) x left right

macro "xmlSumElim%" l:term:max r:term:max x:term:max : term =>
  `((($x).xmlElim $l $r))
macro "xmlSumRec%" m:term:max x:term:max l:term:max r:term:max : term =>
  `((($x).casesOn (motive := $m) $l $r))

def XMLPrimitives.ifThenElse {A : Sort u} (b : Bool) (t e : A) : A :=
  match b with | false => e | true => t

def XMLPrimitives.runBool {motive : Bool → Sort u}
    (f : motive false) (t : motive true) (b : Bool) : motive b :=
  match b with | false => f | true => t

@[csimp] theorem XMLPrimitives.compileBool : @Bool.rec = @XMLPrimitives.runBool := by
  funext motive f t b
  cases b <;> rfl
