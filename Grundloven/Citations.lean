import Grundloven.Bilingual

namespace Grundloven

def Enactment.display (act : Enactment) (language : Language) : String :=
  match act with
  | .constitution => language.text "Constitutional Act" "Grundloven"
  | .succession => language.text "Act of Succession" "Tronfølgeloven"
  | .successionAmendment => language.text "2009 amendment to the Act of Succession" "Ændringsloven til tronfølgeloven fra 2009"

def Rule.citation (item : Rule) (act : Enactment) (number : Nat) : Citation :=
  item.sourceOverride.getD ⟨act, number, item.subsection⟩

def Citation.clause (cite : Citation) (language : Language) : String :=
  if cite.subsection == 0 then s!"§ {cite.number}"
  else language.text s!"§ {cite.number}({cite.subsection})" s!"§ {cite.number}, stk. {cite.subsection}"

def Citation.display (cite : Citation) (language : Language) : String :=
  s!"{cite.enactment.display language} {cite.clause language}"

private def chapterEnds : List (Nat × Nat) :=
  [(1, 4), (2, 11), (3, 27), (4, 34), (5, 58), (6, 65), (7, 70), (8, 85), (9, 87), (10, 88), (11, 89)]

def Citation.url (cite : Citation) : String :=
  match cite.enactment with
  | .constitution =>
    let chapter := ((chapterEnds.find? (fun (_, last) => cite.number ≤ last)).map Prod.fst).getD 11
    s!"https://www.ft.dk/da/dokumenter/bestil-publikationer/publikationer/grundloven/danmarks-riges-grundlov/kapitel-{chapter}/paragraf-{cite.number}"
  | .succession => "https://www.retsinformation.dk/eli/lta/2009/847/pdf#page=1"
  | .successionAmendment => "https://www.retsinformation.dk/eli/lta/2009/528/pdf#page=1"

end Grundloven
