import Grundloven.Model

namespace Grundloven

/-- 1953 Act of Succession, consolidated after the 2009 amendment. -/
def successionAct : List Section := [
  ⟨1, "Dynastic scope", [
    whenAll 0 .prohibition "The successor descends from King Christian X and Queen Alexandrine"
      ["The successor inherits the throne under the Act of Succession"] ]⟩,
  ⟨2, "Children and their descendants", [
    rule 1 .legalEffect "The eldest eligible child takes priority"
      ((any ["The sovereign died", "The sovereign abdicated"]).conj
        (.fact "An eligible child is next after accounting for any represented senior branch"))
      (.fact "The throne passes to that child regardless of sex"),
    rule 2 .legalEffect "Eligible descendants represent a deceased child in lineal order"
      ((any ["The sovereign died", "The sovereign abdicated"]).conj
        (all ["The sovereign's child has died", "The deceased child left eligible descendants"]))
      (.fact "The deceased child's descendants take that child's place by lineal and seniority order") ]⟩,
  ⟨3, "Siblings and their descendants", [
    rule 0 .legalEffect "Sibling lines follow eligible descendants of the sovereign"
      ((any ["The sovereign died", "The sovereign abdicated"]).conj
        (all ["The sovereign has no eligible descendants", "An eligible sibling or descendant of a deceased sibling exists"]))
      (.fact "Succession follows the sibling lines with section 2 applying correspondingly") ]⟩,
  ⟨4, "Other collateral lines", [
    rule 0 .legalEffect "Nearest remaining eligible collateral line"
      ((any ["The sovereign died", "The sovereign abdicated"]).conj
        (all ["There is no eligible successor under sections 2 and 3", "An eligible collateral line within the dynasty exists"]))
      (.fact "Succession passes to the nearest remaining collateral line in lineal and seniority order") ]⟩,
  ⟨5, "Marriage and eligibility", [
    whenAll 1 .prohibition "The person was born in lawful marriage" ["The person is eligible to inherit the throne"],
    whenAll 2 .prohibition "The Folketing consented to the sovereign's marriage" ["The reigning sovereign married"],
    rule 3 .legalEffect "Loss of succession rights after an unapproved marriage"
      ((Expr.fact "A person with succession rights married").conj
        (.neg (.fact "The sovereign consented to the marriage in the Council of State")))
      (all ["The person loses succession rights", "Children born of that marriage lose succession rights",
        "Descendants of children born of that marriage lose succession rights"]) ]⟩,
  ⟨6, "Abdication", [
    whenAll 0 .legalEffect "Sections 2 to 5 apply correspondingly" ["The sovereign abdicated"] ]⟩,
  ⟨7, "Commencement", [
    stated 0 .legalEffect "The Act of Succession entered into force with the 1953 Constitutional Act",
    stated 0 .legalEffect "The 2009 amendment entered into force the day after promulgation in Lovtidende" ]⟩
]

def findSuccessionSection (number : Nat) : Option Section :=
  successionAct.find? (fun entry => entry.number == number)

/-- Within the applicable family line, paths use increasing sibling ranks at
    each generation. A deceased person is absent from the eligible candidates,
    but that person's branch retains its original rank. -/
def linealPrecedes : List Nat → List Nat → Bool
  | [], [] => false
  | [], _ :: _ => true
  | _ :: _, [] => false
  | left :: leftTail, right :: rightTail =>
    if left = right then linealPrecedes leftTail rightTail else decide (left < right)

end Grundloven
