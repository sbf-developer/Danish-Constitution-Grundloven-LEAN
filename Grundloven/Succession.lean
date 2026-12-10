import Grundloven.Model

namespace Grundloven

/-- 1953 Act of Succession, consolidated after the 2009 amendment. -/
def successionAct : List Section := [
  ⟨1, "Dynastic scope", [
    whenAll 0 .prohibition "The successor descends from King Christian X and Queen Alexandrine" "fact.successor-descends-from-king-christian-x-and-queen-alexandrine"
      ["fact.successor-inherits-the-throne-under-the-act-of-succession"] ]⟩,
  ⟨2, "Children and their descendants", [
    rule 1 .legalEffect "The eldest eligible child takes priority"
      ((any ["fact.sovereign-died", "fact.sovereign-abdicated"]).conj
        (.fact "fact.eligible-child-is-next-after-accounting-for-any-represented-senior-branch"))
      (.fact "fact.throne-passes-to-that-child-regardless-of-sex"),
    rule 2 .legalEffect "Eligible descendants represent a deceased child in lineal order"
      ((any ["fact.sovereign-died", "fact.sovereign-abdicated"]).conj
        (all ["fact.sovereigns-child-has-died", "fact.deceased-child-left-eligible-descendants"]))
      (.fact "fact.deceased-childs-descendants-take-that-childs-place-by-lineal-and-seniority-order") ]⟩,
  ⟨3, "Siblings and their descendants", [
    rule 0 .legalEffect "Sibling lines follow eligible descendants of the sovereign"
      ((any ["fact.sovereign-died", "fact.sovereign-abdicated"]).conj
        (all ["fact.sovereign-has-no-eligible-descendants", "fact.eligible-sibling-or-descendant-of-a-deceased-sibling-exists"]))
      (.fact "fact.succession-follows-the-sibling-lines-with-section-2-applying-correspondingly") ]⟩,
  ⟨4, "Other collateral lines", [
    rule 0 .legalEffect "Nearest remaining eligible collateral line"
      ((any ["fact.sovereign-died", "fact.sovereign-abdicated"]).conj
        (all ["fact.there-is-no-eligible-successor-under-sections-2-and-3", "fact.eligible-collateral-line-within-the-dynasty-exists"]))
      (.fact "fact.succession-passes-to-the-nearest-remaining-collateral-line-in-lineal-and-seniority-order") ]⟩,
  ⟨5, "Marriage and eligibility", [
    whenAll 1 .prohibition "The person was born in lawful marriage" "fact.person-was-born-in-lawful-marriage" ["fact.person-is-eligible-to-inherit-the-throne"],
    whenAll 2 .prohibition "The Folketing consented to the sovereign's marriage" "fact.folketing-consented-to-the-sovereigns-marriage" ["fact.reigning-sovereign-married"],
    rule 3 .legalEffect "Loss of succession rights after an unapproved marriage"
      ((Expr.fact "fact.person-with-succession-rights-married").conj
        (.neg (.fact "fact.sovereign-consented-to-the-marriage-in-the-council-of-state")))
      (all ["fact.person-loses-succession-rights", "fact.children-born-of-that-marriage-lose-succession-rights",
        "fact.descendants-of-children-born-of-that-marriage-lose-succession-rights"]) ]⟩,
  ⟨6, "Abdication", [
    whenAll 0 .legalEffect "Sections 2 to 5 apply correspondingly" "fact.sections-2-to-5-apply-correspondingly" ["fact.sovereign-abdicated"] ]⟩,
  ⟨7, "Commencement", [
    stated 0 .legalEffect "The Act of Succession entered into force with the 1953 Constitutional Act" "fact.act-of-succession-entered-into-force-with-the-1953-constitutional-act",
    { (stated 0 .legalEffect "The 2009 amendment entered into force the day after promulgation in Lovtidende"
        "fact.2009-amendment-entered-into-force-the-day-after-promulgation-in-lovtidende")
      with sourceOverride := some ⟨.successionAmendment, 2, 0⟩ } ]⟩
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
