import Grundloven

open Grundloven

private def clauseRef (entry : Section) (item : Rule) : String :=
  if item.subsection == 0 then s!"§ {entry.number}" else s!"§ {entry.number}({item.subsection})"

private def kindName : Kind → String
  | .duty => "duty"
  | .prohibition => "restriction"
  | .competence => "power"
  | .right => "right"
  | .legalEffect => "legal effect"
  | .declaration => "declaration"
  | .objective => "objective"

private def findingName : Finding → String
  | .inapplicable => "inapplicable"
  | .supported => "supported"
  | .contradicted => "contradicted"
  | .undetermined => "undetermined"

private def parseFacts (entry : Section) (content : String) : IO Facts := do
  let allowed := (entry.rules.flatMap Rule.keys).eraseDups
  let content := if content.startsWith (String.singleton (Char.ofNat 0xfeff)) then content.drop 1 else content
  let mut entries : List (String × Truth) := []
  let mut lineNumber := 0
  for raw in content.splitOn "\n" do
    lineNumber := lineNumber + 1
    let line := raw.trim
    if line.isEmpty || line.startsWith "#" then
      continue
    let (key, value) ←
      match line.splitOn " = " with
      | [key, "true"] => pure (key, Truth.yes)
      | [key, "false"] => pure (key, Truth.no)
      | _ => throw (IO.userError s!"Line {lineNumber} must use 'fact = true' or 'fact = false'.")
    if !allowed.contains key then
      throw (IO.userError s!"Line {lineNumber} names a fact absent from section {entry.number}: {key}")
    if entries.any (fun entry => entry.1 == key) then
      throw (IO.userError s!"Line {lineNumber} repeats an earlier fact: {key}")
    entries := (key, value) :: entries
  return supplied entries

private def requireSection (sections : List Section) (arg : String) : IO Section :=
  match arg.toNat?.bind (fun number => sections.find? (fun entry => entry.number == number)) with
  | some entry => pure entry
  | none => throw (IO.userError s!"Expected a section number from 1 to {sections.length}.")

def main (args : List String) : IO UInt32 := do
  let (sections, commands) :=
    match args with
    | "succession" :: commands => (successionAct, commands)
    | commands => (constitution, commands)
  match commands with
  | ["list"] =>
    IO.println s!"{sections.length} sections, {(sections.flatMap Section.rules).length} rules"
    for entry in sections do
      IO.println s!"§ {entry.number}  {entry.title}"
  | ["section", number] =>
    let entry ← requireSection sections number
    IO.println s!"§ {entry.number}  {entry.title}"
    for item in entry.rules do
      IO.println s!"{clauseRef entry item} [{kindName item.kind}] {item.label}"
      for key in item.keys do
        IO.println s!"  {key}"
  | ["check", number, path] =>
    let entry ← requireSection sections number
    let facts ← parseFacts entry (← IO.FS.readFile path)
    for item in entry.rules do
      IO.println s!"{clauseRef entry item} [{findingName (item.check facts)}] {item.label}"
  | _ =>
    IO.eprintln "Usage: lake env lean --run Main.lean [succession] (list | section NUMBER | check NUMBER FILE)"
    return 2
  return 0
