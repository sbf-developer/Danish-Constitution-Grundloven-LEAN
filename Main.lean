import Grundloven

open Grundloven

private def clauseRef (language : Language) (cite : Citation) : String :=
  if cite.enactment == .successionAmendment then cite.display language else cite.clause language

private def kindName (language : Language) : Kind → String
  | .duty => language.text "duty" "pligt"
  | .prohibition => language.text "restriction" "begrænsning"
  | .competence => language.text "power" "kompetence"
  | .right => language.text "right" "ret"
  | .legalEffect => language.text "legal effect" "retsvirkning"
  | .declaration => language.text "declaration" "konstatering"
  | .objective => language.text "objective" "målsætning"

private def findingName (language : Language) : Finding → String
  | .inapplicable => language.text "inapplicable" "finder ikke anvendelse"
  | .supported => language.text "supported" "underbygget"
  | .contradicted => language.text "contradicted" "modsagt"
  | .undetermined => language.text "undetermined" "uafklaret"

private def caseError (language : Language) (entry : Section) : CaseError → String
  | .badLine line => language.text
    s!"Line {line} must use 'fact = true' or 'fact = false'."
    s!"Linje {line} skal bruge 'faktum = sand' eller 'faktum = falsk'."
  | .unknownFact line name => language.text
    s!"Line {line} names a fact absent from section {entry.number}: {name}"
    s!"Linje {line} angiver et faktum, der ikke findes i § {entry.number}: {name}"
  | .duplicateFact line id => language.text
    s!"Line {line} repeats an earlier fact: {id}"
    s!"Linje {line} gentager et tidligere faktum: {id}"

private def requireSection (language : Language) (sections : List Section) (arg : String) : IO Section :=
  match arg.toNat?.bind (fun number => sections.find? (fun entry => entry.number == number)) with
  | some entry => pure entry
  | none => throw (IO.userError (language.text
      s!"Expected a section number from 1 to {sections.length}."
      s!"Angiv et paragrafnummer fra 1 til {sections.length}."))

private def usage (language : Language) : IO UInt32 := do
  let intro := language.text "Usage" "Brug"
  IO.eprintln s!"{intro}: lake env lean --run Main.lean [en|da] [succession] (list | section NUMBER | check NUMBER FILE)"
  return 2

def main (args : List String) : IO UInt32 := do
  let (language, args) :=
    match args with
    | "da" :: rest => (Language.da, rest)
    | "en" :: rest => (Language.en, rest)
    | rest => (Language.en, rest)
  let (act, sections, commands) :=
    match args with
    | "succession" :: commands => (Enactment.succession, successionAct, commands)
    | commands => (Enactment.constitution, constitution, commands)
  match commands with
  | ["list"] =>
    let count := (sections.flatMap Section.rules).length
    IO.println (language.text s!"{sections.length} sections, {count} rules" s!"{sections.length} paragraffer, {count} regler")
    for entry in sections do
      IO.println s!"§ {entry.number}  {displayWording language entry.title}"
  | ["section", number] =>
    let entry ← requireSection language sections number
    let vocabulary := factWordings entry
    IO.println s!"§ {entry.number}  {displayWording language entry.title}"
    for item in entry.rules do
      let cite := item.citation act entry.number
      IO.println s!"{clauseRef language cite} [{kindName language item.kind}] {displayWording language item.label}"
      IO.println s!"  {language.text "Source" "Kilde"} · {cite.display language} · {cite.url}"
      for id in item.keys do
        if let some wording := vocabulary.find? (fun row => row.factId == some id) then
          IO.println s!"  {id}  {wording.display language}"
  | ["check", number, path] =>
    let entry ← requireSection language sections number
    let facts ← match parseCase entry (← IO.FS.readFile path) with
      | .ok entries => pure (supplied entries)
      | .error problem => throw (IO.userError (caseError language entry problem))
    for item in entry.rules do
      let cite := item.citation act entry.number
      IO.println s!"{clauseRef language cite} [{findingName language (item.check facts)}] {displayWording language item.label}"
  | _ => return ← usage language
  return 0
