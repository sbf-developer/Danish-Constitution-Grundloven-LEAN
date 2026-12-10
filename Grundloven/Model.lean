import Init

namespace Grundloven

inductive Truth where
  | yes | no | unknown
  deriving Repr, DecidableEq

def Truth.neg : Truth → Truth
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

def Truth.conj : Truth → Truth → Truth
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def Truth.disj (left right : Truth) : Truth :=
  (left.neg.conj right.neg).neg

inductive Expr where
  | always
  | never
  | fact (key : String)
  | neg (term : Expr)
  | conj (left right : Expr)
  | disj (left right : Expr)
  deriving Repr

abbrev Facts := String → Truth

def supplied (pairs : List (String × Truth)) : Facts :=
  fun key => ((pairs.find? (fun item => item.1 == key)).map Prod.snd).getD .unknown

def Expr.eval (facts : Facts) : Expr → Truth
  | .always => .yes
  | .never => .no
  | .fact key => facts key
  | .neg term => (term.eval facts).neg
  | .conj left right => (left.eval facts).conj (right.eval facts)
  | .disj left right => (left.eval facts).disj (right.eval facts)

def Expr.keys : Expr → List String
  | .always | .never => []
  | .fact key => [key]
  | .neg term => term.keys
  | .conj left right | .disj left right => left.keys ++ right.keys

def all (facts : List String) : Expr :=
  (facts.map Expr.fact).foldr Expr.conj .always

def any (facts : List String) : Expr :=
  (facts.map Expr.fact).foldr Expr.disj .never

inductive Kind where
  | duty | prohibition | competence | right | legalEffect | declaration | objective
  deriving Repr, DecidableEq

inductive Enactment where
  | constitution | succession | successionAmendment
  deriving Repr, DecidableEq

structure Citation where
  enactment : Enactment
  number : Nat
  subsection : Nat
  deriving Repr, DecidableEq

structure Rule where
  subsection : Nat
  kind : Kind
  label : String
  applicability : Expr
  conclusion : Expr
  sourceOverride : Option Citation := none
  deriving Repr

def rule (subsection : Nat) (kind : Kind) (label : String)
    (applicability conclusion : Expr) : Rule :=
  ⟨subsection, kind, label, applicability, conclusion, none⟩

def stated (subsection : Nat) (kind : Kind) (label factId : String) : Rule :=
  rule subsection kind label .always (.fact factId)

def whenAll (subsection : Nat) (kind : Kind) (label factId : String)
    (conditions : List String) : Rule :=
  rule subsection kind label (all conditions) (.fact factId)

inductive Finding where
  | inapplicable | supported | contradicted | undetermined
  deriving Repr, DecidableEq

/-- A finding concerns the assertion in the rule. Its kind determines how to read it. -/
def Rule.check (item : Rule) (facts : Facts) : Finding :=
  match item.applicability.eval facts, item.conclusion.eval facts with
  | .no, _ => .inapplicable
  | .yes, .yes => .supported
  | .yes, .no => .contradicted
  | _, _ => .undetermined

def Rule.keys (item : Rule) : List String :=
  (item.applicability.keys ++ item.conclusion.keys).eraseDups

structure Section where
  number : Nat
  title : String
  rules : List Rule
  deriving Repr

end Grundloven
