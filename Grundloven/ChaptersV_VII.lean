import Grundloven.Model

namespace Grundloven

def chaptersV_VII : List Section := [
  -- Chapter V
  ⟨35, "First sitting after an election", [
    rule 1 .duty "Default first sitting of a newly elected Folketing"
      ((Expr.fact "The Folketing has been newly elected").conj (.neg (.fact "The King convened it earlier")))
      (.fact "The Folketing meets at noon on the twelfth weekday after election day"),
    whenAll 2 .duty "The Folketing immediately elects its Speaker and Deputy Speakers and constitutes itself"
      ["The mandates have been scrutinized"] ]⟩,
  ⟨36, "Parliamentary year", [
    stated 1 .declaration "The parliamentary year runs from the first Tuesday in October to the corresponding Tuesday the next year",
    whenAll 2 .duty "Members meet at noon and constitute the Folketing anew" ["It is the first day of the parliamentary year"] ]⟩,
  ⟨37, "Meeting venue", [
    rule 0 .duty "Meeting venue" (.fact "The Folketing meets")
      ((Expr.fact "The Folketing meets at the seat of Government").disj
        (all ["Circumstances are extraordinary", "The Folketing meets elsewhere in the Realm"])) ]⟩,
  ⟨38, "Opening statement and debate", [
    whenAll 1 .duty "The Prime Minister reports on the Realm and measures contemplated by the Government"
      ["This is the first sitting of the parliamentary year"],
    whenAll 2 .duty "There is a general debate on the opening statement" ["The Prime Minister made the opening statement"] ]⟩,
  ⟨39, "Convening sittings", [
    whenAll 0 .duty "The Speaker states the agenda" ["The Speaker convened a sitting"],
    rule 0 .duty "The Speaker must convene after a qualifying request"
      ((all ["The request is in writing", "The request states the agenda"]) |>.conj
        (any ["The Prime Minister made the request", "At least two-fifths of Folketing members made the request"]))
      (.fact "The Speaker convened a sitting") ]⟩,
  ⟨40, "Ministers' access to the Folketing", [
    stated 0 .right "Ministers have access to sittings and may seek the floor during debates subject to standing orders",
    whenAll 0 .prohibition "The minister is a Folketing member" ["The minister voted in the Folketing"] ]⟩,
  ⟨41, "Bills, readings and lapse", [
    stated 1 .right "Every Folketing member may introduce bills and other proposals",
    whenAll 2 .prohibition "The bill has had three readings in the Folketing" ["The bill was finally passed"],
    rule 3 .right "Delay of the third reading on a qualifying request"
      ((all ["The request was made to the Speaker", "The request was written and signed by the participating members",
        "At least two-fifths of Folketing members requested delay"])
        |>.conj (.neg (.fact "A section 41(3) exception applies")))
      (.fact "The third reading is no earlier than twelve weekdays after passage at second reading"),
    rule 4 .legalEffect "Unpassed proposals lapse at election or year end"
      ((any ["A general election took place", "The parliamentary year ended"]) |>.conj
        (.neg (.fact "The proposal had already been finally passed")))
      (.fact "The proposal lapsed") ]⟩,
  ⟨42, "Referendum on a parliamentary bill", [
    rule 1 .prohibition "Qualifying referendum request to the Speaker"
      (.fact "An ordinary referendum request is treated as valid")
      (all ["The Folketing finally passed the bill", "The bill is eligible for a section 42 referendum",
        "At least one-third of Folketing members requested the referendum",
        "The request was made to the Speaker within three weekdays of final passage",
        "The request was written and signed by those members"]),
    rule 2 .prohibition "Ordinary assent waits for request deadline and any requested referendum"
      ((all ["The bill is eligible for a section 42 referendum", "Royal assent was given"]) |>.conj
        (.neg (.fact "The section 42(7) urgent assent conditions are met")))
      ((Expr.fact "The request deadline has expired").conj
        (any ["No valid referendum request was made", "The requested referendum has taken place"])),
    whenAll 3 .competence "The Folketing may withdraw the bill within five weekdays of final passage"
      ["A valid referendum request was made"],
    rule 4 .duty "Notice, publication and timing of a requested referendum"
      ((Expr.fact "A valid referendum request was made").conj (.neg (.fact "The bill was withdrawn under section 42(3)")))
      (all ["The Prime Minister was promptly notified", "The Prime Minister published the bill with notice of the referendum",
        "The referendum was held 12 to 18 weekdays after publication"]),
    rule 5 .legalEffect "Rejection of the bill in the referendum"
      (all ["A section 42 referendum on the bill was held", "A majority of participants voted against",
        "At least 30 percent of all eligible voters voted against"])
      (.fact "The bill was rejected at the referendum"),
    rule 5 .prohibition "Necessary vote thresholds for rejection"
      (all ["A section 42 referendum on the bill was held", "The bill was rejected at the referendum"])
      (all ["A majority of participants voted against", "At least 30 percent of all eligible voters voted against"]),
    rule 6 .prohibition "Excluded bill types cannot go to an ordinary section 42 referendum"
      (.fact "The bill was submitted to an ordinary section 42 referendum")
      (.neg (.fact "The bill is excluded under section 42(6)")),
    whenAll 6 .legalEffect "The constitutional amendment follows section 88" ["The bill is a constitutional amendment"],
    rule 7 .prohibition "Prerequisites for immediate assent to a referendum-eligible bill"
      (all ["The bill is eligible for a section 42 referendum", "Immediate royal assent was given on the urgent route"])
      (all ["The case is particularly urgent", "The bill contains an immediate assent clause", "The Folketing finally passed the bill"]),
    whenAll 7 .duty "A referendum is held under the section 42 rules"
      ["The section 42(7) urgent assent conditions are met", "A valid referendum request was made"],
    rule 7 .legalEffect "Rejection of a law assented to under the urgent procedure"
      (all ["A law assented to under section 42(7) was rejected at referendum"])
      (all ["The Prime Minister announced rejection without undue delay and within 14 days of the vote",
        "The law ceased to have effect on the publication date"]),
    stated 8 .duty "A statute regulates referendums, including their geographic extent in the Faroe Islands and Greenland" ]⟩,
  ⟨43, "Taxation, conscription and state loans", [
    rule 0 .prohibition "Statutory authority for specified fiscal and conscription measures"
      (any ["A tax was imposed, changed or abolished", "Personnel were conscripted", "A state loan was raised"])
      (.fact "A statute authorizes the measure") ]⟩,
  ⟨44, "Naturalization and real property", [
    whenAll 1 .prohibition "Danish nationality was granted to the foreign national by statute"
      ["The foreign national was naturalized"],
    stated 2 .duty "A statute regulates foreign nationals' access to ownership of real property" ]⟩,
  ⟨45, "Finance Bill and provisional appropriations", [
    stated 1 .duty "The Finance Bill is introduced at least four months before the financial year begins",
    whenAll 2 .duty "A provisional appropriations bill was introduced"
      ["Passage of the Finance Bill is not expected by the start of the financial year"] ]⟩,
  ⟨46, "Authority to collect tax or spend", [
    rule 1 .prohibition "Parliamentary appropriation prerequisite to collecting tax" (.fact "Tax was collected")
      (any ["The Folketing passed the Finance Bill", "The Folketing passed a provisional appropriations bill"]),
    rule 2 .prohibition "Parliamentary appropriation prerequisite to public spending" (.fact "A public expense was incurred")
      (any ["A Finance Act passed by the Folketing authorizes the expense",
        "A supplementary appropriations act passed by the Folketing authorizes the expense",
        "A provisional appropriations act passed by the Folketing authorizes the expense"]) ]⟩,
  ⟨47, "State accounts and auditors", [
    stated 1 .duty "State accounts are submitted within six months after the financial year ends",
    stated 2 .duty "The Folketing elects the auditors",
    stated 2 .duty "Auditors review annual accounts for complete revenue reporting and legal authority for expenditure",
    stated 2 .competence "Auditors may request necessary information and documents",
    stated 2 .duty "A statute regulates the auditors' number and functions",
    stated 3 .duty "State accounts and auditors' remarks are submitted to the Folketing for decision" ]⟩,
  ⟨48, "Standing orders", [
    stated 0 .competence "The Folketing sets its standing orders",
    stated 0 .duty "The standing orders set detailed rules for procedure and maintaining order" ]⟩,
  ⟨49, "Public sittings", [
    stated 0 .declaration "Folketing sittings are public by default",
    rule 0 .prohibition "Clearing a sitting is requested by an authorized person or group"
      (.fact "Visitors were ordered to leave")
      (any ["The Speaker requested it", "A minister requested it", "The requisite members under standing orders requested it"]),
    whenAll 0 .duty "The Folketing decided without debate whether to hear the matter in public or in closed session"
      ["The sitting was cleared under section 49"] ]⟩,
  ⟨50, "Quorum", [
    whenAll 0 .prohibition "More than half of all members were present and participated in the vote"
      ["The Folketing took a decision"] ]⟩,
  ⟨51, "Committees of inquiry", [
    stated 0 .competence "The Folketing may establish committees of its members to investigate matters of public importance",
    stated 0 .competence "A committee may require oral or written information from private persons and public authorities" ]⟩,
  ⟨52, "Proportional appointments", [
    whenAll 0 .duty "The Folketing selected the appointees proportionally"
      ["The Folketing elected members to committees or offices"] ]⟩,
  ⟨53, "Debate and ministerial explanations", [
    whenAll 0 .right "The member may raise a public matter for debate and ask ministers for an explanation"
      ["The Folketing consented to the member raising the matter"] ]⟩,
  ⟨54, "Petitions", [
    whenAll 0 .prohibition "A member of the Folketing submitted the petition" ["A petition was submitted to the Folketing"] ]⟩,
  ⟨55, "Parliamentary ombudsman", [
    stated 0 .duty "A statute provides for the Folketing to elect one or two people outside its membership to supervise civil and military administration" ]⟩,
  ⟨56, "Members' independent mandate", [
    stated 0 .declaration "Folketing members are bound by their convictions and are free from binding voter instructions" ]⟩,
  ⟨57, "Parliamentary immunity", [
    rule 0 .prohibition "Consent or flagrante delicto is required for prosecution or detention"
      (.fact "A Folketing member was prosecuted or detained")
      (any ["The Folketing consented", "The member was caught in the act"]),
    whenAll 0 .prohibition "The Folketing consented"
      ["A member was held to account outside the Folketing for statements made within it"] ]⟩,
  ⟨58, "Members' remuneration", [
    stated 0 .right "Folketing members receive remuneration",
    stated 0 .duty "The electoral statute fixes the amount" ]⟩,

  -- Chapter VI
  ⟨59, "Court of Impeachment composition", [
    stated 1 .duty "The Court includes up to 15 senior ordinary Supreme Court judges and an equal number of parliamentary appointees",
    stated 1 .duty "The Folketing elects its appointees by proportional representation for six years and elects at least one substitute per appointee",
    stated 1 .prohibition "Folketing members are excluded from election to or service on the Court of Impeachment",
    whenAll 1 .duty "An equal number of the most recently elected parliamentary appointees step aside"
      ["Some Supreme Court members cannot sit in a particular case"],
    stated 2 .competence "The Court elects its own chair from among its members",
    whenAll 3 .legalEffect "The appointee continues on that case" ["An appointee's term expires during a pending case"],
    stated 4 .duty "A statute further regulates the Court of Impeachment" ]⟩,
  ⟨60, "Court of Impeachment jurisdiction", [
    whenAll 1 .duty "The Court of Impeachment hears the case"
      ["The King or Folketing brought a case against a minister"],
    rule 2 .prohibition "Conditions to impeach a person other than a minister"
      (.fact "The King brought a non-minister before the Court of Impeachment")
      (all ["The Folketing consented", "The King considers the alleged offence particularly dangerous to the state"]) ]⟩,
  ⟨61, "Statutory organization of courts", [
    stated 0 .duty "Exercise of judicial power is organized by statute",
    stated 0 .prohibition "No extraordinary court with judicial authority is established" ]⟩,
  ⟨62, "Judiciary and administration", [
    stated 0 .duty "Administration of justice remains separate from public administration",
    stated 0 .duty "A statute specifies the separation rules" ]⟩,
  ⟨63, "Judicial review of administrative acts", [
    stated 1 .competence "Courts may determine the bounds of administrative authority",
    whenAll 1 .prohibition "Filing alone does not relieve the claimant of provisional compliance"
      ["A claimant brings a challenge to an administrative order"],
    rule 2 .prohibition "Statutory basis and Supreme Court review for administrative courts"
      (.fact "Review of administrative authority is assigned to administrative courts")
      (all ["A statute assigns the review", "The Supreme Court can review their decisions"]),
    stated 2 .duty "A statute lays down the detailed administrative-court rules" ]⟩,
  ⟨64, "Judicial independence and tenure", [
    stated 0 .declaration "Judges in their judicial office answer only to the law",
    rule 0 .prohibition "Removal of a judge" (.fact "A judge was removed")
      ((Expr.fact "Removal was ordered by a judgment").disj
        (all ["The judge is at least 65", "The judge retains income until ordinary age-based retirement"])),
    whenAll 0 .prohibition "The courts were reorganized" ["A judge was transferred against the judge's wishes"] ]⟩,
  ⟨65, "Open proceedings and lay participation", [
    stated 1 .duty "Court proceedings are public and oral to the greatest possible extent",
    stated 2 .duty "Laypersons participate in criminal justice",
    stated 2 .duty "A statute sets cases and forms of lay participation, including when juries sit" ]⟩,

  -- Chapter VII
  ⟨66, "Established church constitution", [
    stated 0 .duty "A statute organizes the constitution of the established church" ]⟩,
  ⟨67, "Freedom of worship", [
    rule 0 .right "Citizens may form communities to worship according to their convictions"
      ((Expr.fact "Citizens seek to form a worship community").conj
        (.neg (.fact "Its teaching or activities contravene morals or public order")))
      (.fact "The citizens may worship together according to their convictions") ]⟩,
  ⟨68, "Personal contributions to worship", [
    whenAll 0 .prohibition "The contribution concerns the person's own worship"
      ["A person was compelled to make a personal contribution to worship"] ]⟩,
  ⟨69, "Other religious communities", [
    stated 0 .duty "A statute further regulates religious communities outside the established church" ]⟩,
  ⟨70, "Equal civil and political status", [
    stated 0 .prohibition "Creed or descent does not justify denial of civil or political rights or exemption from common civic duties" ]⟩
]

end Grundloven
