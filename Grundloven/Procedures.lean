import Grundloven.Model

namespace Grundloven

/-- Member counts refer to the constitutional denominator supplied for the vote. -/
def memberShare (members participating numerator denominator : Nat) : Bool :=
  decide (0 < members ∧ members ≤ 179 ∧ participating ≤ members ∧
    0 < denominator ∧ numerator ≤ denominator ∧ numerator * members ≤ denominator * participating)

def twoFifths (members signers : Nat) : Bool :=
  memberShare members signers 2 5

def oneThird (members signers : Nat) : Bool :=
  memberShare members signers 1 3

def fiveSixths (members votesFor : Nat) : Bool :=
  memberShare members votesFor 5 6

/-- Section 50. The numerator counts the same people being present and participating. -/
def hasQuorum (members presentAndVoting : Nat) : Bool :=
  decide (0 < members ∧ members ≤ 179 ∧ presentAndVoting ≤ members ∧ members < 2 * presentAndVoting)

def lawfulComposition (total faroe greenland : Nat) : Bool :=
  decide (total ≤ 179 ∧ 4 ≤ total ∧ faroe = 2 ∧ greenland = 2)

/-- The majority denominator must be supplied from the legally applicable count.
    The eligibility denominator is the whole electorate, including non-voters. -/
structure Tally where
  eligible : Nat
  majorityDenominator : Nat
  votesFor : Nat
  votesAgainst : Nat
  deriving Repr

def Tally.wellFormed (tally : Tally) : Bool :=
  decide (0 < tally.eligible ∧ tally.majorityDenominator ≤ tally.eligible ∧
    tally.votesFor + tally.votesAgainst ≤ tally.majorityDenominator)

inductive VoteResult where
  | thresholdMet | thresholdMissed | invalidTally
  deriving Repr, DecidableEq

private def voteThreshold (tally : Tally) (votes numerator denominator : Nat) : VoteResult :=
  if !tally.wellFormed then .invalidTally
  else if tally.majorityDenominator < 2 * votes ∧ numerator * tally.eligible ≤ denominator * votes
    then .thresholdMet
    else .thresholdMissed

/-- Section 42(5), also referenced by sections 20 and 29. Threshold met means rejection. -/
def rejectsOrdinaryBill (tally : Tally) : VoteResult :=
  voteThreshold tally tally.votesAgainst 3 10

/-- Section 88. Threshold met means that the referendum approved the bill. -/
def approvesAmendment (tally : Tally) : VoteResult :=
  voteThreshold tally tally.votesFor 2 5

inductive BillClass where
  | ordinary | finance | supplementaryAppropriation | provisionalAppropriation | stateLoan
  | civilServiceEstablishment | salaryOrPension | naturalization | expropriation
  | directTax | indirectTax | existingTreatyObligation | royalSections8to11
  | section19Decision | constitutionalAmendment
  deriving Repr, DecidableEq

def subjectToOrdinaryReferendum (kind : BillClass) (specialSection19Act : Bool) : Bool :=
  match kind with
  | .ordinary => true
  | .section19Decision => specialSection19Act
  | _ => false

def canDelayThirdReading (kind : BillClass) (entryIntoForceCannotWait : Bool) : Bool :=
  !entryIntoForceCannotWait &&
    match kind with
    | .finance | .supplementaryAppropriation | .provisionalAppropriation | .stateLoan
    | .naturalization | .expropriation | .indirectTax => false
    | _ => true

structure MemberRequest where
  members : Nat
  signers : Nat
  weekdaysAfterPassage : Nat
  writtenAndSigned : Bool
  sentToSpeaker : Bool
  deriving Repr

def ordinaryReferendumRequest (kind : BillClass) (specialSection19Act : Bool)
    (request : MemberRequest) : Bool :=
  subjectToOrdinaryReferendum kind specialSection19Act &&
  oneThird request.members request.signers && request.writtenAndSigned &&
  request.sentToSpeaker && decide (request.weekdaysAfterPassage ≤ 3)

def thirdReadingDelayApplies (kind : BillClass) (entryIntoForceCannotWait : Bool)
    (members signers : Nat) (writtenAndSigned sentToSpeaker : Bool) : Bool :=
  canDelayThirdReading kind entryIntoForceCannotWait && twoFifths members signers &&
    writtenAndSigned && sentToSpeaker

def ordinaryReferendumWindow (weekdaysAfterPublication : Nat) : Bool :=
  decide (12 ≤ weekdaysAfterPublication ∧ weekdaysAfterPublication ≤ 18)

def mayWithdrawReferredBill (validRequest : Bool) (weekdaysAfterPassage : Nat) : Bool :=
  validRequest && decide (weekdaysAfterPassage ≤ 5)

def section22AssentWindow (calendarDaysAfterFinalPassage : Nat) : Bool :=
  decide (calendarDaysAfterFinalPassage ≤ 30)

def section73Demand (kind : BillClass) (members signers weekdaysAfterFinalPassage : Nat) : Bool :=
  kind == .expropriation && oneThird members signers && decide (weekdaysAfterFinalPassage ≤ 3)

def section73MaySubmit (qualifyingDemand newElection passedByNewFolketing : Bool) : Bool :=
  !qualifyingDemand || (newElection && passedByNewFolketing)

inductive TransferRoute where
  | insufficient | parliamentary | referendum
  deriving Repr, DecidableEq

def section20Route (members votesFor : Nat) (ordinaryMajority governmentMaintains : Bool) : TransferRoute :=
  if members = 0 ∨ members > 179 ∨ votesFor > members then .insufficient
  else if fiveSixths members votesFor then .parliamentary
  else if ordinaryMajority && governmentMaintains then .referendum
  else .insufficient

/-- All time values are ordered timestamps on the same scale. The statute-based six-month
    cutoff is supplied as a timestamp, using its legally applicable date and endpoint. -/
structure AmendmentTrace where
  firstPassage : Nat
  governmentProceeds : Nat
  electionCalled : Nat
  electionHeld : Nat
  secondPassage : Nat
  referendumHeld : Nat
  referendumDeadline : Nat
  royalAssent : Nat
  firstText : String
  secondText : String
  referendumText : String
  assentText : String
  directVoteOfParliamentaryElectorate : Bool
  passageByNewlyElectedFolketing : Bool
  tally : Tally
  deriving Repr

def AmendmentTrace.correctOrder (trace : AmendmentTrace) : Bool :=
  decide (trace.firstPassage ≤ trace.governmentProceeds ∧
    trace.governmentProceeds ≤ trace.electionCalled ∧
    trace.electionCalled < trace.electionHeld ∧ trace.electionHeld < trace.secondPassage ∧
    trace.secondPassage < trace.referendumHeld ∧ trace.referendumHeld < trace.royalAssent)

def AmendmentTrace.deadlineMet (trace : AmendmentTrace) : Bool :=
  decide (trace.referendumHeld ≤ trace.referendumDeadline)

def AmendmentTrace.unchangedText (trace : AmendmentTrace) : Bool :=
  !trace.firstText.isEmpty && trace.firstText == trace.secondText &&
    trace.secondText == trace.referendumText && trace.referendumText == trace.assentText

def AmendmentTrace.valid (trace : AmendmentTrace) : Bool :=
  trace.correctOrder && trace.deadlineMet && trace.unchangedText &&
    trace.directVoteOfParliamentaryElectorate && trace.passageByNewlyElectedFolketing &&
    decide (approvesAmendment trace.tally = .thresholdMet)

theorem no_quorum_at_or_below_half (members presentAndVoting : Nat)
    (h : 2 * presentAndVoting ≤ members) : hasQuorum members presentAndVoting = false := by
  simp [hasQuorum, Nat.not_lt_of_ge h]

theorem no_amendment_approval_below_forty_percent (tally : Tally)
    (h : 5 * tally.votesFor < 2 * tally.eligible) :
    approvesAmendment tally ≠ .thresholdMet := by
  unfold approvesAmendment voteThreshold
  split
  · intro equality
    cases equality
  · split
    · rename_i meets
      exact False.elim (Nat.not_le_of_lt h meets.2)
    · intro equality
      cases equality

theorem valid_amendment_preserves_text (trace : AmendmentTrace) (h : trace.valid = true) :
    trace.firstText = trace.secondText ∧ trace.secondText = trace.referendumText ∧
      trace.referendumText = trace.assentText := by
  simp [AmendmentTrace.valid, AmendmentTrace.unchangedText, and_assoc] at h
  obtain ⟨_, _, _, passage, referendum, assent, _, _, _⟩ := h
  exact ⟨passage, referendum, assent⟩

theorem amended_bill_text_cannot_differ (trace : AmendmentTrace)
    (h : trace.valid = true) : trace.firstText = trace.secondText :=
  (valid_amendment_preserves_text trace h).1

end Grundloven
