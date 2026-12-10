import Grundloven

open Grundloven

set_option maxHeartbeats 800000 in
example : (constitution.map Section.number) = (List.range 89).map (· + 1) := by decide

/-- Subsection counts independently transcribed from the numbered Danish text.
    An unnumbered section is represented by 0. -/
private def numberedSubsections : List (Nat × Nat) := [
  (10, 2), (15, 2), (17, 2), (19, 3), (20, 2), (27, 3), (29, 2), (30, 2),
  (31, 5), (32, 7), (35, 2), (36, 2), (38, 2), (41, 4), (42, 8), (44, 2),
  (45, 2), (46, 2), (47, 3), (59, 4), (60, 2), (63, 2), (65, 2), (71, 7),
  (73, 3), (75, 2), (78, 5)
]

private def expectedSubsections (entry : Section) : List Nat :=
  match numberedSubsections.find? (fun row => row.1 == entry.number) with
  | none => [0]
  | some (_, count) => (List.range count).map (· + 1)

set_option maxHeartbeats 800000 in
example : constitution.all (fun entry =>
    (entry.rules.map Rule.subsection).eraseDups == expectedSubsections entry) = true := by decide

set_option maxHeartbeats 800000 in
set_option maxRecDepth 4096 in
example : constitution.all (fun entry =>
    !entry.title.isEmpty &&
    (entry.rules.map Rule.label).eraseDups.length == entry.rules.length &&
    entry.rules.all (fun item => !item.label.isEmpty && item.keys.all (fun key => !key.isEmpty))) = true := by decide

private def result (sectionNumber ruleIndex : Nat) (facts : List (String × Truth)) : Option Finding := do
  let entry ← findSection sectionNumber
  let item ← entry.rules[ruleIndex]?
  return item.check (supplied facts)

-- Three-valued evidence and both paths of the section 72 warrant rule.
example : result 72 1 [] = some .undetermined := by decide
example : result 72 1 [
    ("fact.authorities-searched-a-home", .no), ("fact.authorities-seized-or-examined-letters-or-other-papers", .no),
    ("fact.authorities-breached-secrecy-of-post-telegraph-or-telephone-communications", .no)
  ] = some .inapplicable := by decide
example : result 72 1 [
    ("fact.authorities-searched-a-home", .yes), ("fact.judicial-warrant-authorizes-the-intrusion", .yes)
  ] = some .supported := by decide
example : result 72 1 [
    ("fact.authorities-searched-a-home", .yes), ("fact.judicial-warrant-authorizes-the-intrusion", .no),
    ("fact.specific-statutory-exception-authorizes-the-intrusion", .yes)
  ] = some .supported := by decide
example : result 72 1 [
    ("fact.authorities-searched-a-home", .yes), ("fact.judicial-warrant-authorizes-the-intrusion", .no),
    ("fact.specific-statutory-exception-authorizes-the-intrusion", .no)
  ] = some .contradicted := by decide

-- Section 73 needs three independent conditions.
example : result 73 1 [
    ("fact.owner-compelled-to-surrender-property", .yes), ("fact.statute-authorizes-expropriation", .yes),
    ("fact.full-compensation-provided", .yes)
  ] = some .undetermined := by decide
example : result 73 1 [
    ("fact.owner-compelled-to-surrender-property", .yes), ("fact.statute-authorizes-expropriation", .yes),
    ("fact.public-interest-requires-expropriation", .yes), ("fact.full-compensation-provided", .no)
  ] = some .contradicted := by decide

-- Confidence vote and caretaker continuity are distinct.
example : result 15 1 [
    ("fact.folketing-expressed-no-confidence-in-the-prime-minister", .yes),
    ("fact.prime-minister-requested-the-ministrys-dismissal", .no), ("fact.general-election-was-called", .yes)
  ] = some .supported := by decide
example : result 15 2 [
    ("fact.ministry-lost-a-confidence-vote", .yes), ("fact.new-ministry-has-been-appointed", .no),
    ("fact.outgoing-ministry-continues-in-a-caretaker-capacity", .yes)
  ] = some .supported := by decide

-- Section 71(3) does not assume the Greenland derogation.
example : result 71 3 [
    ("fact.person-was-arrested", .yes), ("fact.arrested-person-was-brought-before-a-judge-within-24-hours", .no)
  ] = some .undetermined := by decide
example : result 71 3 [
    ("fact.person-was-arrested", .yes), ("fact.valid-greenland-statutory-derogation-covers-the-requirement", .yes)
  ] = some .inapplicable := by decide
example : result 71 3 [
    ("fact.person-was-arrested", .yes), ("fact.valid-greenland-statutory-derogation-covers-the-requirement", .no),
    ("fact.arrested-person-was-brought-before-a-judge-within-24-hours", .no)
  ] = some .contradicted := by decide

-- Claimed voting entitlement also requires all the section 29(1) qualifications.
example : result 29 1 [
    ("fact.person-is-entitled-to-vote-in-folketing-elections", .yes),
    ("fact.person-has-reached-the-applicable-voting-age", .yes),
    ("fact.person-has-danish-nationality", .no)
  ] = some .contradicted := by decide

-- Membership, consent thresholds, and section 50 quorum.
example : lawfulComposition 179 2 2 = true := by decide
example : lawfulComposition 180 2 2 = false := by decide
example : lawfulComposition 4 1 3 = false := by decide
example : oneThird 179 59 = false := by decide
example : oneThird 179 60 = true := by decide
example : twoFifths 179 71 = false := by decide
example : twoFifths 179 72 = true := by decide
example : fiveSixths 179 149 = false := by decide
example : fiveSixths 179 150 = true := by decide
example : hasQuorum 178 89 = false := by decide
example : hasQuorum 179 90 = true := by decide
example : hasQuorum 179 180 = false := by decide

-- Section 20 parliamentary and referendum routes.
example : section20Route 179 150 true false = .parliamentary := by decide
example : section20Route 179 149 true true = .referendum := by decide
example : section20Route 179 149 true false = .insufficient := by decide
example : section20Route 179 49 false true = .insufficient := by decide
example : section20Route 179 180 true true = .insufficient := by decide

-- Sections 22, 41, 42 and 73. Direct tax distinguishes the section 41 and 42 lists.
example : section22AssentWindow 30 = true := by decide
example : section22AssentWindow 31 = false := by decide
example : canDelayThirdReading .directTax false = true := by decide
example : canDelayThirdReading .indirectTax false = false := by decide
example : canDelayThirdReading .ordinary true = false := by decide
example : subjectToOrdinaryReferendum .directTax true = false := by decide
example : subjectToOrdinaryReferendum .section19Decision false = false := by decide
example : subjectToOrdinaryReferendum .section19Decision true = true := by decide
example : subjectToOrdinaryReferendum .constitutionalAmendment true = false := by decide
example : ordinaryReferendumRequest .ordinary false ⟨179, 60, 3, true, true⟩ = true := by decide
example : ordinaryReferendumRequest .ordinary false ⟨179, 60, 4, true, true⟩ = false := by decide
example : ordinaryReferendumRequest .ordinary false ⟨179, 60, 3, false, true⟩ = false := by decide
example : mayWithdrawReferredBill true 5 = true := by decide
example : mayWithdrawReferredBill true 6 = false := by decide
example : ordinaryReferendumWindow 11 = false := by decide
example : ordinaryReferendumWindow 12 = true := by decide
example : ordinaryReferendumWindow 18 = true := by decide
example : ordinaryReferendumWindow 19 = false := by decide
example : section73Demand .expropriation 179 60 3 = true := by decide
example : section73Demand .expropriation 179 60 4 = false := by decide
example : section73MaySubmit true true false = false := by decide
example : section73MaySubmit true true true = true := by decide

-- Referendum thresholds include the strict majority and the inclusive electorate threshold.
example : rejectsOrdinaryBill ⟨100, 50, 21, 29⟩ = .thresholdMissed := by decide
example : rejectsOrdinaryBill ⟨100, 60, 30, 30⟩ = .thresholdMissed := by decide
example : rejectsOrdinaryBill ⟨100, 59, 29, 30⟩ = .thresholdMet := by decide
example : approvesAmendment ⟨100, 60, 39, 21⟩ = .thresholdMissed := by decide
example : approvesAmendment ⟨100, 80, 40, 40⟩ = .thresholdMissed := by decide
example : approvesAmendment ⟨100, 79, 40, 39⟩ = .thresholdMet := by decide
example : approvesAmendment ⟨101, 79, 40, 39⟩ = .thresholdMissed := by decide
example : approvesAmendment ⟨100, 101, 41, 60⟩ = .invalidTally := by decide
example : approvesAmendment ⟨100, 60, 41, 21⟩ = .invalidTally := by decide
example : approvesAmendment ⟨0, 0, 0, 0⟩ = .invalidTally := by decide

-- Statistics Denmark's revised nationwide count for the 7 June 2009 referendum.
example : approvesAmendment ⟨4114789, 2177145, 1858211, 318934⟩ = .thresholdMet := by decide

private def amendment : AmendmentTrace :=
  { firstPassage := 1, governmentProceeds := 2, electionCalled := 2, electionHeld := 10,
    secondPassage := 15, referendumHeld := 120, referendumDeadline := 120, royalAssent := 121,
    firstText := "Proposed clause", secondText := "Proposed clause",
    referendumText := "Proposed clause", assentText := "Proposed clause",
    directVoteOfParliamentaryElectorate := true, passageByNewlyElectedFolketing := true,
    tally := ⟨100, 79, 40, 39⟩ }

example : amendment.valid = true := by decide
example : { amendment with secondText := "Changed clause" }.valid = false := by decide
example : { amendment with referendumText := "Changed ballot text" }.valid = false := by decide
example : { amendment with assentText := "Changed assent text" }.valid = false := by decide
example : { amendment with referendumDeadline := 119 }.valid = false := by decide
example : { amendment with royalAssent := 119 }.valid = false := by decide
example : { amendment with electionHeld := 16 }.valid = false := by decide
example : { amendment with passageByNewlyElectedFolketing := false }.valid = false := by decide
example : { amendment with directVoteOfParliamentaryElectorate := false }.valid = false := by decide
example : { amendment with tally := ⟨100, 80, 40, 40⟩ }.valid = false := by decide

-- The Act of Succession has its own numbering and lineal priority.
example : (successionAct.map Section.number) = [1, 2, 3, 4, 5, 6, 7] := by decide
example : (successionAct.map (fun entry => (entry.rules.map Rule.subsection).eraseDups)) =
    [[0], [1, 2], [0], [0], [1, 2, 3], [0], [0]] := by decide
example : linealPrecedes [1, 2] [2] = true := by decide
example : linealPrecedes [1] [1, 1] = true := by decide
example : linealPrecedes [1, 2] [1, 1] = false := by decide
example : linealPrecedes [1] [1] = false := by decide
example : ((findSuccessionSection 5).bind (fun entry => entry.rules[2]?)).map (fun item =>
    item.check (supplied [("fact.person-with-succession-rights-married", .yes),
      ("fact.sovereign-consented-to-the-marriage-in-the-council-of-state", .no),
      ("fact.person-loses-succession-rights", .yes), ("fact.children-born-of-that-marriage-lose-succession-rights", .yes),
      ("fact.descendants-of-children-born-of-that-marriage-lose-succession-rights", .yes)])) = some .supported := by decide

private def hasCase (item : Rule) (wanted : Finding) :
    List String → List (String × Truth) → Bool
  | [], facts => decide (item.check (supplied facts) = wanted)
  | key :: keys, facts =>
    hasCase item wanted keys ((key, .yes) :: facts) ||
      hasCase item wanted keys ((key, .no) :: facts)

-- Exercise every rule as an individual rule, leaving real-world consistency
-- of the supplied facts to the person constructing the case.
#eval do
  for entry in constitution ++ successionAct do
    for item in entry.rules do
      let location := s!"section {entry.number}, {item.label}"
      unless decide (item.check (supplied []) = Finding.undetermined) do
        throw (IO.userError s!"Empty evidence determined a rule at {location}")
      unless hasCase item .contradicted item.keys [] do
        throw (IO.userError s!"No contradictory case for the rule at {location}")
      match item.conclusion with
      | .never => pure ()
      | _ =>
        unless hasCase item .supported item.keys [] do
          throw (IO.userError s!"No supporting case for the rule at {location}")

private def caseText (rows : List (Wording × Truth)) (language : Language) (useIds : Bool) : String :=
  String.intercalate "\n" (rows.filterMap fun (row, value) => do
    let name ← if useIds then row.factId else some (row.display language)
    let value ← value.caseValue language
    return s!"{name} = {value}")

#eval do
  unless wordings.length == wordingRows.length do
    throw (IO.userError "Malformed bilingual catalog row")
  let english := wordings.map Wording.english
  let ids := wordings.filterMap Wording.factId
  let usedIds := ((constitution ++ successionAct).flatMap (fun (entry : Section) => entry.rules.flatMap Rule.keys)).eraseDups
  unless english.eraseDups.length == english.length && ids.eraseDups.length == ids.length do
    throw (IO.userError "Duplicate catalog wording or fact ID")
  unless ids.length == usedIds.length && usedIds.all ids.contains do
    throw (IO.userError "The fact catalog and the rules disagree")
  for row in wordings do
    unless !row.english.isEmpty && !row.danish.isEmpty && row.english != row.danish do
      throw (IO.userError s!"Missing translation for {row.english}")
    if let some id := row.factId then
      unless id.startsWith "fact." do
        throw (IO.userError s!"Invalid case ID {id}")
  for (act, sections) in ([(.constitution, constitution), (.succession, successionAct)] : List (Enactment × List Section)) do
    for entry in sections do
      let location := s!"{act.display .en} § {entry.number}"
      unless (findWording entry.title).isSome do
        throw (IO.userError s!"Untranslated section title at {location}")
      for (item : Rule) in entry.rules do
        unless (findWording item.label).isSome do
          throw (IO.userError s!"Untranslated rule at {location}: {item.label}")
        let cite : Citation := item.citation act entry.number
        unless cite == Citation.mk act entry.number item.subsection ||
            (act == Enactment.succession && entry.number == 7 && cite == Citation.mk .successionAmendment 2 0) do
          throw (IO.userError s!"Unexpected legal citation at {location}: {item.label}")
      let vocabulary := factWordings entry
      let aliases := vocabulary.flatMap (fun (row : Wording) => (row.factId.toList ++ [row.english, row.danish]).eraseDups)
      unless aliases.eraseDups.length == aliases.length do
        throw (IO.userError s!"Conflicting fact aliases at {location}")
      for value in [Truth.yes, .no] do
        let rows := vocabulary.map (fun row => (row, value))
        let expected := (vocabulary.filterMap Wording.factId).map (fun id => (id, value))
        for (language, useIds) in [(Language.en, false), (.da, false), (.en, true)] do
          let input := caseText rows language useIds
          match parseCase entry input with
          | .ok facts =>
            unless facts == expected do
              throw (IO.userError s!"Case inputs do not normalize to the same facts at {location}")
          | .error problem => throw (IO.userError s!"Case input rejected at {location}: {reprStr problem}")
  let some expropriation := findSection 73 | throw (IO.userError "Missing section 73")
  match parseCase expropriation
    "Ejeren blev pålagt at afstå sin ejendom = sand\nfact.owner-compelled-to-surrender-property = false" with
  | .error (.duplicateFact 2 "fact.owner-compelled-to-surrender-property") => pure ()
  | _ => throw (IO.userError "Different aliases must not assign the same fact twice")

example : (findSuccessionSection 7).bind (fun entry =>
    entry.rules[1]?.map (fun item => item.citation .succession 7)) =
    some ⟨.successionAmendment, 2, 0⟩ := by decide
