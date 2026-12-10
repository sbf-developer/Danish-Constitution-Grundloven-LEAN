import Grundloven.Model

namespace Grundloven

def chaptersV_VII : List Section := [
  -- Chapter V
  ⟨35, "First sitting after an election", [
    rule 1 .duty "Default first sitting of a newly elected Folketing"
      ((Expr.fact "fact.folketing-has-been-newly-elected").conj (.neg (.fact "fact.king-convened-it-earlier")))
      (.fact "fact.folketing-meets-at-noon-on-the-twelfth-weekday-after-election-day"),
    whenAll 2 .duty "The Folketing immediately elects its Speaker and Deputy Speakers and constitutes itself" "fact.folketing-immediately-elects-its-speaker-and-deputy-speakers-and-constitutes-itself"
      ["fact.mandates-have-been-scrutinized"] ]⟩,
  ⟨36, "Parliamentary year", [
    stated 1 .declaration "The parliamentary year runs from the first Tuesday in October to the corresponding Tuesday the next year" "fact.parliamentary-year-runs-from-the-first-tuesday-in-october-to-the-corresponding-tuesday-the-next-year",
    whenAll 2 .duty "Members meet at noon and constitute the Folketing anew" "fact.members-meet-at-noon-and-constitute-the-folketing-anew" ["fact.it-is-the-first-day-of-the-parliamentary-year"] ]⟩,
  ⟨37, "Meeting venue", [
    rule 0 .duty "Meeting venue" (.fact "fact.folketing-meets")
      ((Expr.fact "fact.folketing-meets-at-the-seat-of-government").disj
        (all ["fact.circumstances-are-extraordinary", "fact.folketing-meets-elsewhere-in-the-realm"])) ]⟩,
  ⟨38, "Opening statement and debate", [
    whenAll 1 .duty "The Prime Minister reports on the Realm and measures contemplated by the Government" "fact.prime-minister-reports-on-the-realm-and-measures-contemplated-by-the-government"
      ["fact.this-is-the-first-sitting-of-the-parliamentary-year"],
    whenAll 2 .duty "There is a general debate on the opening statement" "fact.there-is-a-general-debate-on-the-opening-statement" ["fact.prime-minister-made-the-opening-statement"] ]⟩,
  ⟨39, "Convening sittings", [
    whenAll 0 .duty "The Speaker states the agenda" "fact.speaker-states-the-agenda" ["fact.speaker-convened-a-sitting"],
    rule 0 .duty "The Speaker must convene after a qualifying request"
      ((all ["fact.request-is-in-writing", "fact.request-states-the-agenda"]) |>.conj
        (any ["fact.prime-minister-made-the-request", "fact.at-least-two-fifths-of-folketing-members-made-the-request"]))
      (.fact "fact.speaker-convened-a-sitting") ]⟩,
  ⟨40, "Ministers' access to the Folketing", [
    stated 0 .right "Ministers have access to sittings and may seek the floor during debates subject to standing orders" "fact.ministers-have-access-to-sittings-and-may-seek-the-floor-during-debates-subject-to-standing-orders",
    whenAll 0 .prohibition "The minister is a Folketing member" "fact.minister-is-a-folketing-member" ["fact.minister-voted-in-the-folketing"] ]⟩,
  ⟨41, "Bills, readings and lapse", [
    stated 1 .right "Every Folketing member may introduce bills and other proposals" "fact.every-folketing-member-may-introduce-bills-and-other-proposals",
    whenAll 2 .prohibition "The bill has had three readings in the Folketing" "fact.bill-has-had-three-readings-in-the-folketing" ["fact.bill-was-finally-passed"],
    rule 3 .right "Delay of the third reading on a qualifying request"
      ((all ["fact.request-was-made-to-the-speaker", "fact.request-was-written-and-signed-by-the-participating-members",
        "fact.at-least-two-fifths-of-folketing-members-requested-delay"])
        |>.conj (.neg (.fact "fact.section-41-3-exception-applies")))
      (.fact "fact.third-reading-is-no-earlier-than-twelve-weekdays-after-passage-at-second-reading"),
    rule 4 .legalEffect "Unpassed proposals lapse at election or year end"
      ((any ["fact.general-election-took-place", "fact.parliamentary-year-ended"]) |>.conj
        (.neg (.fact "fact.proposal-had-already-been-finally-passed")))
      (.fact "fact.proposal-lapsed") ]⟩,
  ⟨42, "Referendum on a parliamentary bill", [
    rule 1 .prohibition "Qualifying referendum request to the Speaker"
      (.fact "fact.ordinary-referendum-request-is-treated-as-valid")
      (all ["fact.folketing-finally-passed-the-bill", "fact.bill-is-eligible-for-a-section-42-referendum",
        "fact.at-least-one-third-of-folketing-members-requested-the-referendum",
        "fact.request-was-made-to-the-speaker-within-three-weekdays-of-final-passage",
        "fact.request-was-written-and-signed-by-those-members"]),
    rule 2 .prohibition "Ordinary assent waits for request deadline and any requested referendum"
      ((all ["fact.bill-is-eligible-for-a-section-42-referendum", "fact.royal-assent-was-given"]) |>.conj
        (.neg (.fact "fact.section-42-7-urgent-assent-conditions-are-met")))
      ((Expr.fact "fact.request-deadline-has-expired").conj
        (any ["fact.no-valid-referendum-request-was-made", "fact.requested-referendum-has-taken-place"])),
    whenAll 3 .competence "The Folketing may withdraw the bill within five weekdays of final passage" "fact.folketing-may-withdraw-the-bill-within-five-weekdays-of-final-passage"
      ["fact.valid-referendum-request-was-made"],
    rule 4 .duty "Notice, publication and timing of a requested referendum"
      ((Expr.fact "fact.valid-referendum-request-was-made").conj (.neg (.fact "fact.bill-was-withdrawn-under-section-42-3")))
      (all ["fact.prime-minister-was-promptly-notified", "fact.prime-minister-published-the-bill-with-notice-of-the-referendum",
        "fact.referendum-was-held-12-to-18-weekdays-after-publication"]),
    rule 5 .legalEffect "Rejection of the bill in the referendum"
      (all ["fact.section-42-referendum-on-the-bill-was-held", "fact.majority-of-participants-voted-against",
        "fact.at-least-30-percent-of-all-eligible-voters-voted-against"])
      (.fact "fact.bill-was-rejected-at-the-referendum"),
    rule 5 .prohibition "Necessary vote thresholds for rejection"
      (all ["fact.section-42-referendum-on-the-bill-was-held", "fact.bill-was-rejected-at-the-referendum"])
      (all ["fact.majority-of-participants-voted-against", "fact.at-least-30-percent-of-all-eligible-voters-voted-against"]),
    rule 6 .prohibition "Excluded bill types cannot go to an ordinary section 42 referendum"
      (.fact "fact.bill-was-submitted-to-an-ordinary-section-42-referendum")
      (.neg (.fact "fact.bill-is-excluded-under-section-42-6")),
    whenAll 6 .legalEffect "The constitutional amendment follows section 88" "fact.constitutional-amendment-follows-section-88" ["fact.bill-is-a-constitutional-amendment"],
    rule 7 .prohibition "Prerequisites for immediate assent to a referendum-eligible bill"
      (all ["fact.bill-is-eligible-for-a-section-42-referendum", "fact.immediate-royal-assent-was-given-on-the-urgent-route"])
      (all ["fact.case-is-particularly-urgent", "fact.bill-contains-an-immediate-assent-clause", "fact.folketing-finally-passed-the-bill"]),
    whenAll 7 .duty "A referendum is held under the section 42 rules" "fact.referendum-is-held-under-the-section-42-rules"
      ["fact.section-42-7-urgent-assent-conditions-are-met", "fact.valid-referendum-request-was-made"],
    rule 7 .legalEffect "Rejection of a law assented to under the urgent procedure"
      (all ["fact.law-assented-to-under-section-42-7-was-rejected-at-referendum"])
      (all ["fact.prime-minister-announced-rejection-without-undue-delay-and-within-14-days-of-the-vote",
        "fact.law-ceased-to-have-effect-on-the-publication-date"]),
    stated 8 .duty "A statute regulates referendums, including their geographic extent in the Faroe Islands and Greenland" "fact.statute-regulates-referendums-including-their-geographic-extent-in-the-faroe-islands-and-greenland" ]⟩,
  ⟨43, "Taxation, conscription and state loans", [
    rule 0 .prohibition "Statutory authority for specified fiscal and conscription measures"
      (any ["fact.tax-was-imposed-changed-or-abolished", "fact.personnel-were-conscripted", "fact.state-loan-was-raised"])
      (.fact "fact.statute-authorizes-the-measure") ]⟩,
  ⟨44, "Naturalization and real property", [
    whenAll 1 .prohibition "Danish nationality was granted to the foreign national by statute" "fact.danish-nationality-was-granted-to-the-foreign-national-by-statute"
      ["fact.foreign-national-was-naturalized"],
    stated 2 .duty "A statute regulates foreign nationals' access to ownership of real property" "fact.statute-regulates-foreign-nationals-access-to-ownership-of-real-property" ]⟩,
  ⟨45, "Finance Bill and provisional appropriations", [
    stated 1 .duty "The Finance Bill is introduced at least four months before the financial year begins" "fact.finance-bill-is-introduced-at-least-four-months-before-the-financial-year-begins",
    whenAll 2 .duty "A provisional appropriations bill was introduced" "fact.provisional-appropriations-bill-was-introduced"
      ["fact.passage-of-the-finance-bill-is-not-expected-by-the-start-of-the-financial-year"] ]⟩,
  ⟨46, "Authority to collect tax or spend", [
    rule 1 .prohibition "Parliamentary appropriation prerequisite to collecting tax" (.fact "fact.tax-was-collected")
      (any ["fact.folketing-passed-the-finance-bill", "fact.folketing-passed-a-provisional-appropriations-bill"]),
    rule 2 .prohibition "Parliamentary appropriation prerequisite to public spending" (.fact "fact.public-expense-was-incurred")
      (any ["fact.finance-act-passed-by-the-folketing-authorizes-the-expense",
        "fact.supplementary-appropriations-act-passed-by-the-folketing-authorizes-the-expense",
        "fact.provisional-appropriations-act-passed-by-the-folketing-authorizes-the-expense"]) ]⟩,
  ⟨47, "State accounts and auditors", [
    stated 1 .duty "State accounts are submitted within six months after the financial year ends" "fact.state-accounts-are-submitted-within-six-months-after-the-financial-year-ends",
    stated 2 .duty "The Folketing elects the auditors" "fact.folketing-elects-the-auditors",
    stated 2 .duty "Auditors review annual accounts for complete revenue reporting and legal authority for expenditure" "fact.auditors-review-annual-accounts-for-complete-revenue-reporting-and-legal-authority-for-expenditure",
    stated 2 .competence "Auditors may request necessary information and documents" "fact.auditors-may-request-necessary-information-and-documents",
    stated 2 .duty "A statute regulates the auditors' number and functions" "fact.statute-regulates-the-auditors-number-and-functions",
    stated 3 .duty "State accounts and auditors' remarks are submitted to the Folketing for decision" "fact.state-accounts-and-auditors-remarks-are-submitted-to-the-folketing-for-decision" ]⟩,
  ⟨48, "Standing orders", [
    stated 0 .competence "The Folketing sets its standing orders" "fact.folketing-sets-its-standing-orders",
    stated 0 .duty "The standing orders set detailed rules for procedure and maintaining order" "fact.standing-orders-set-detailed-rules-for-procedure-and-maintaining-order" ]⟩,
  ⟨49, "Public sittings", [
    stated 0 .declaration "Folketing sittings are public by default" "fact.folketing-sittings-are-public-by-default",
    rule 0 .prohibition "Clearing a sitting is requested by an authorized person or group"
      (.fact "fact.visitors-were-ordered-to-leave")
      (any ["fact.speaker-requested-it", "fact.minister-requested-it", "fact.requisite-members-under-standing-orders-requested-it"]),
    whenAll 0 .duty "The Folketing decided without debate whether to hear the matter in public or in closed session" "fact.folketing-decided-without-debate-whether-to-hear-the-matter-in-public-or-in-closed-session"
      ["fact.sitting-was-cleared-under-section-49"] ]⟩,
  ⟨50, "Quorum", [
    whenAll 0 .prohibition "More than half of all members were present and participated in the vote" "fact.more-than-half-of-all-members-were-present-and-participated-in-the-vote"
      ["fact.folketing-took-a-decision"] ]⟩,
  ⟨51, "Committees of inquiry", [
    stated 0 .competence "The Folketing may establish committees of its members to investigate matters of public importance" "fact.folketing-may-establish-committees-of-its-members-to-investigate-matters-of-public-importance",
    stated 0 .competence "A committee may require oral or written information from private persons and public authorities" "fact.committee-may-require-oral-or-written-information-from-private-persons-and-public-authorities" ]⟩,
  ⟨52, "Proportional appointments", [
    whenAll 0 .duty "The Folketing selected the appointees proportionally" "fact.folketing-selected-the-appointees-proportionally"
      ["fact.folketing-elected-members-to-committees-or-offices"] ]⟩,
  ⟨53, "Debate and ministerial explanations", [
    whenAll 0 .right "The member may raise a public matter for debate and ask ministers for an explanation" "fact.member-may-raise-a-public-matter-for-debate-and-ask-ministers-for-an-explanation"
      ["fact.folketing-consented-to-the-member-raising-the-matter"] ]⟩,
  ⟨54, "Petitions", [
    whenAll 0 .prohibition "A member of the Folketing submitted the petition" "fact.member-of-the-folketing-submitted-the-petition" ["fact.petition-was-submitted-to-the-folketing"] ]⟩,
  ⟨55, "Parliamentary ombudsman", [
    stated 0 .duty "A statute provides for the Folketing to elect one or two people outside its membership to supervise civil and military administration" "fact.statute-provides-for-the-folketing-to-elect-one-or-two-people-outside-its-membership-to-supervise-civil-and-military-administration" ]⟩,
  ⟨56, "Members' independent mandate", [
    stated 0 .declaration "Folketing members are bound by their convictions and are free from binding voter instructions" "fact.folketing-members-are-bound-by-their-convictions-and-are-free-from-binding-voter-instructions" ]⟩,
  ⟨57, "Parliamentary immunity", [
    rule 0 .prohibition "Consent or flagrante delicto is required for prosecution or detention"
      (.fact "fact.folketing-member-was-prosecuted-or-detained")
      (any ["fact.folketing-consented", "fact.member-was-caught-in-the-act"]),
    whenAll 0 .prohibition "The Folketing consented" "fact.folketing-consented"
      ["fact.member-was-held-to-account-outside-the-folketing-for-statements-made-within-it"] ]⟩,
  ⟨58, "Members' remuneration", [
    stated 0 .right "Folketing members receive remuneration" "fact.folketing-members-receive-remuneration",
    stated 0 .duty "The electoral statute fixes the amount" "fact.electoral-statute-fixes-the-amount" ]⟩,

  -- Chapter VI
  ⟨59, "Court of Impeachment composition", [
    stated 1 .duty "The Court includes up to 15 senior ordinary Supreme Court judges and an equal number of parliamentary appointees" "fact.court-includes-up-to-15-senior-ordinary-supreme-court-judges-and-an-equal-number-of-parliamentary-appointees",
    stated 1 .duty "The Folketing elects its appointees by proportional representation for six years and elects at least one substitute per appointee" "fact.folketing-elects-its-appointees-by-proportional-representation-for-six-years-and-elects-at-least-one-substitute-per-appointee",
    stated 1 .prohibition "Folketing members are excluded from election to or service on the Court of Impeachment" "fact.folketing-members-are-excluded-from-election-to-or-service-on-the-court-of-impeachment",
    whenAll 1 .duty "An equal number of the most recently elected parliamentary appointees step aside" "fact.equal-number-of-the-most-recently-elected-parliamentary-appointees-step-aside"
      ["fact.some-supreme-court-members-cannot-sit-in-a-particular-case"],
    stated 2 .competence "The Court elects its own chair from among its members" "fact.court-elects-its-own-chair-from-among-its-members",
    whenAll 3 .legalEffect "The appointee continues on that case" "fact.appointee-continues-on-that-case" ["fact.appointees-term-expires-during-a-pending-case"],
    stated 4 .duty "A statute further regulates the Court of Impeachment" "fact.statute-further-regulates-the-court-of-impeachment" ]⟩,
  ⟨60, "Court of Impeachment jurisdiction", [
    whenAll 1 .duty "The Court of Impeachment hears the case" "fact.court-of-impeachment-hears-the-case"
      ["fact.king-or-folketing-brought-a-case-against-a-minister"],
    rule 2 .prohibition "Conditions to impeach a person other than a minister"
      (.fact "fact.king-brought-a-non-minister-before-the-court-of-impeachment")
      (all ["fact.folketing-consented", "fact.king-considers-the-alleged-offence-particularly-dangerous-to-the-state"]) ]⟩,
  ⟨61, "Statutory organization of courts", [
    stated 0 .duty "Exercise of judicial power is organized by statute" "fact.exercise-of-judicial-power-is-organized-by-statute",
    stated 0 .prohibition "No extraordinary court with judicial authority is established" "fact.no-extraordinary-court-with-judicial-authority-is-established" ]⟩,
  ⟨62, "Judiciary and administration", [
    stated 0 .duty "Administration of justice remains separate from public administration" "fact.administration-of-justice-remains-separate-from-public-administration",
    stated 0 .duty "A statute specifies the separation rules" "fact.statute-specifies-the-separation-rules" ]⟩,
  ⟨63, "Judicial review of administrative acts", [
    stated 1 .competence "Courts may determine the bounds of administrative authority" "fact.courts-may-determine-the-bounds-of-administrative-authority",
    whenAll 1 .prohibition "Filing alone does not relieve the claimant of provisional compliance" "fact.filing-alone-does-not-relieve-the-claimant-of-provisional-compliance"
      ["fact.claimant-brings-a-challenge-to-an-administrative-order"],
    rule 2 .prohibition "Statutory basis and Supreme Court review for administrative courts"
      (.fact "fact.review-of-administrative-authority-is-assigned-to-administrative-courts")
      (all ["fact.statute-assigns-the-review", "fact.supreme-court-can-review-their-decisions"]),
    stated 2 .duty "A statute lays down the detailed administrative-court rules" "fact.statute-lays-down-the-detailed-administrative-court-rules" ]⟩,
  ⟨64, "Judicial independence and tenure", [
    stated 0 .declaration "Judges in their judicial office answer only to the law" "fact.judges-in-their-judicial-office-answer-only-to-the-law",
    rule 0 .prohibition "Removal of a judge" (.fact "fact.judge-was-removed")
      ((Expr.fact "fact.removal-was-ordered-by-a-judgment").disj
        (all ["fact.judge-is-at-least-65", "fact.judge-retains-income-until-ordinary-age-based-retirement"])),
    whenAll 0 .prohibition "The courts were reorganized" "fact.courts-were-reorganized" ["fact.judge-was-transferred-against-the-judges-wishes"] ]⟩,
  ⟨65, "Open proceedings and lay participation", [
    stated 1 .duty "Court proceedings are public and oral to the greatest possible extent" "fact.court-proceedings-are-public-and-oral-to-the-greatest-possible-extent",
    stated 2 .duty "Laypersons participate in criminal justice" "fact.laypersons-participate-in-criminal-justice",
    stated 2 .duty "A statute sets cases and forms of lay participation, including when juries sit" "fact.statute-sets-cases-and-forms-of-lay-participation-including-when-juries-sit" ]⟩,

  -- Chapter VII
  ⟨66, "Established church constitution", [
    stated 0 .duty "A statute organizes the constitution of the established church" "fact.statute-organizes-the-constitution-of-the-established-church" ]⟩,
  ⟨67, "Freedom of worship", [
    rule 0 .right "Citizens may form communities to worship according to their convictions"
      ((Expr.fact "fact.citizens-seek-to-form-a-worship-community").conj
        (.neg (.fact "fact.its-teaching-or-activities-contravene-morals-or-public-order")))
      (.fact "fact.citizens-may-worship-together-according-to-their-convictions") ]⟩,
  ⟨68, "Personal contributions to worship", [
    whenAll 0 .prohibition "The contribution concerns the person's own worship" "fact.contribution-concerns-the-persons-own-worship"
      ["fact.person-was-compelled-to-make-a-personal-contribution-to-worship"] ]⟩,
  ⟨69, "Other religious communities", [
    stated 0 .duty "A statute further regulates religious communities outside the established church" "fact.statute-further-regulates-religious-communities-outside-the-established-church" ]⟩,
  ⟨70, "Equal civil and political status", [
    stated 0 .prohibition "Creed or descent does not justify denial of civil or political rights or exemption from common civic duties" "fact.creed-or-descent-does-not-justify-denial-of-civil-or-political-rights-or-exemption-from-common-civic-duties" ]⟩
]

end Grundloven
