import Grundloven.Model
import Grundloven.Wordings

namespace Grundloven

inductive Language where
  | en | da
  deriving Repr, DecidableEq

def Language.text (language : Language) (english danish : String) : String :=
  match language with
  | .en => english
  | .da => danish

structure Wording where
  factId : Option String
  english : String
  danish : String
  deriving Repr

def Wording.display (wording : Wording) (language : Language) : String :=
  language.text wording.english wording.danish

def wordingRows : List String :=
  (wordingTable.splitOn "\n").filter (fun row => !row.trim.isEmpty)

def wordings : List Wording :=
  wordingRows.filterMap fun row =>
    match row.splitOn "\t" with
    | [id, english, danish] => some ⟨if id == "-" then none else some id, english, danish⟩
    | _ => none

def findWording (english : String) : Option Wording :=
  wordings.find? (fun row => row.english == english)

def displayWording (language : Language) (english : String) : String :=
  ((findWording english).map (fun wording => wording.display language)).getD english

def factWordings (entry : Section) : List Wording :=
  let ids := (entry.rules.flatMap Rule.keys).eraseDups
  wordings.filter (fun row => row.factId.any ids.contains)

def Wording.matchesFact (wording : Wording) (name : String) : Bool :=
  wording.factId == some name || wording.english == name || wording.danish == name

inductive CaseError where
  | badLine (line : Nat)
  | unknownFact (line : Nat) (name : String)
  | duplicateFact (line : Nat) (id : String)
  deriving Repr, DecidableEq

private def parseTruth (value : String) : Option Truth :=
  match value.trim with
  | "true" | "sand" => some .yes
  | "false" | "falsk" => some .no
  | _ => none

def Truth.caseValue (value : Truth) (language : Language) : Option String :=
  match value with
  | .yes => some (language.text "true" "sand")
  | .no => some (language.text "false" "falsk")
  | .unknown => none

/-- All three names for a fact resolve to its permanent ID before evaluation.
    Omitted facts are left unknown by `supplied`. -/
def parseCase (entry : Section) (content : String) : Except CaseError (List (String × Truth)) := do
  let allowed := factWordings entry
  let content := if content.startsWith (String.singleton (Char.ofNat 0xfeff)) then content.drop 1 else content
  let mut entries : List (String × Truth) := []
  let mut lineNumber := 0
  for raw in content.splitOn "\n" do
    lineNumber := lineNumber + 1
    let line := raw.trim
    if line.isEmpty || line.startsWith "#" then
      continue
    let (name, value) ←
      match line.splitOn "=" with
      | [name, value] =>
        match parseTruth value with
        | some truth => pure (name.trim, truth)
        | none => throw (.badLine lineNumber)
      | _ => throw (.badLine lineNumber)
    let id ←
      match (allowed.find? (fun row => row.matchesFact name)).bind Wording.factId with
      | some id => pure id
      | none => throw (.unknownFact lineNumber name)
    if entries.any (fun pair => pair.1 == id) then
      throw (.duplicateFact lineNumber id)
    entries := (id, value) :: entries
  return entries.reverse

end Grundloven
