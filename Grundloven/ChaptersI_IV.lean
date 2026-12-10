import Grundloven.Model

namespace Grundloven

private def votingQualifications : Expr :=
  (all ["fact.person-has-danish-nationality", "fact.person-is-permanently-resident-in-the-realm",
    "fact.person-has-reached-the-applicable-voting-age"]).conj
    (.neg (any ["fact.person-is-under-the-disqualifying-form-of-guardianship", "fact.statutory-disqualification-applies"]))

def chaptersI_IV : List Section := [
  -- Chapter I
  ⟨1, "Territorial scope", [
    whenAll 0 .legalEffect "The Constitutional Act applies" "fact.constitutional-act-applies" ["fact.territory-is-part-of-the-danish-realm"] ]⟩,
  ⟨2, "Form of government and succession", [
    stated 0 .declaration "The form of government is a limited monarchy" "fact.form-of-government-is-a-limited-monarchy",
    whenAll 0 .duty "Succession for men and women follows the referenced Act of Succession" "fact.succession-for-men-and-women-follows-the-referenced-act-of-succession" ["fact.succession-to-the-throne-is-at-issue"] ]⟩,
  ⟨3, "Allocation of state powers", [
    stated 0 .declaration "Legislative power belongs jointly to the King and the Folketing" "fact.legislative-power-belongs-jointly-to-the-king-and-the-folketing",
    stated 0 .declaration "Executive power belongs to the King" "fact.executive-power-belongs-to-the-king",
    stated 0 .declaration "Judicial power belongs to the courts" "fact.judicial-power-belongs-to-the-courts" ]⟩,
  ⟨4, "Established church", [
    stated 0 .declaration "The Evangelical Lutheran Church is the established church" "fact.evangelical-lutheran-church-is-the-established-church",
    stated 0 .duty "The state supports the Evangelical Lutheran Church as the established church" "fact.state-supports-the-evangelical-lutheran-church-as-the-established-church" ]⟩,

  -- Chapter II
  ⟨5, "Regency in another country", [
    whenAll 0 .prohibition "The Folketing consented" "fact.folketing-consented" ["fact.king-acts-as-regent-in-another-country"] ]⟩,
  ⟨6, "The King's confession", [
    stated 0 .duty "The King belongs to the Evangelical Lutheran Church" "fact.king-belongs-to-the-evangelical-lutheran-church" ]⟩,
  ⟨7, "Age of majority", [
    rule 0 .legalEffect "Age of majority for the King and heir" (any ["fact.person-is-the-king", "fact.person-is-the-heir"])
      (Expr.disj (all ["fact.person-is-of-age", "fact.person-is-at-least-18"])
        (.neg (any ["fact.person-is-of-age", "fact.person-is-at-least-18"]))) ]⟩,
  ⟨8, "Accession and constitutional oath", [
    whenAll 0 .duty "The King gave the written constitutional oath in the Council of State before assuming government" "fact.king-gave-the-written-constitutional-oath-in-the-council-of-state-before-assuming-government"
      ["fact.king-assumes-government"],
    whenAll 0 .duty "Two identical originals go respectively to the Folketing archive and the National Archives" "fact.two-identical-originals-go-respectively-to-the-folketing-archive-and-the-national-archives"
      ["fact.constitutional-oath-was-given"],
    rule 0 .duty "Council of State acts pending oath"
      ((all ["fact.accession-occurred", "fact.king-cannot-immediately-give-the-oath", "fact.no-prior-oath-was-given-as-heir", "fact.oath-is-pending"])
        |>.conj (.neg (.fact "fact.statute-assigns-interim-government-differently")))
      (.fact "fact.council-of-state-conducts-the-government"),
    whenAll 0 .legalEffect "The King assumes government immediately on accession" "fact.king-assumes-government-immediately-on-accession"
      ["fact.accession-occurred", "fact.king-already-gave-the-oath-as-heir"] ]⟩,
  ⟨9, "Regency and vacancy", [
    stated 0 .duty "A statute regulates government during the King's minority, illness or absence" "fact.statute-regulates-government-during-the-kings-minority-illness-or-absence",
    rule 0 .duty "Folketing fills a vacant throne without an heir" (all ["fact.throne-is-vacant", "fact.there-is-no-heir"])
      (all ["fact.folketing-elects-a-king", "fact.folketing-determines-the-future-succession"]) ]⟩,
  ⟨10, "State provision for the King", [
    stated 1 .duty "A statute fixes the King's state allowance for the reign and the state property made available" "fact.statute-fixes-the-kings-state-allowance-for-the-reign-and-the-state-property-made-available",
    stated 2 .prohibition "The King's state allowance is free of charges for debt" "fact.kings-state-allowance-is-free-of-charges-for-debt" ]⟩,
  ⟨11, "Royal annuities", [
    stated 0 .competence "Annuities for members of the Royal House may be established by statute" "fact.annuities-for-members-of-the-royal-house-may-be-established-by-statute",
    whenAll 0 .prohibition "The Folketing consented to enjoyment of the royal annuity abroad" "fact.folketing-consented-to-enjoyment-of-the-royal-annuity-abroad"
      ["fact.royal-annuity-is-enjoyed-outside-the-realm"] ]⟩,

  -- Chapter III
  ⟨12, "Exercise of royal authority", [
    stated 0 .declaration "The King holds supreme authority over the Realm subject to the Constitutional Act" "fact.king-holds-supreme-authority-over-the-realm-subject-to-the-constitutional-act",
    stated 0 .duty "The King exercises this authority through ministers" "fact.king-exercises-this-authority-through-ministers" ]⟩,
  ⟨13, "Responsibility for government", [
    stated 0 .declaration "The King is not answerable and his person is inviolable" "fact.king-is-not-answerable-and-his-person-is-inviolable",
    stated 0 .declaration "Ministers are responsible for the conduct of government" "fact.ministers-are-responsible-for-the-conduct-of-government",
    stated 0 .duty "Ministerial responsibility is further defined by statute" "fact.ministerial-responsibility-is-further-defined-by-statute" ]⟩,
  ⟨14, "Ministerial office and countersignature", [
    stated 0 .competence "The King appoints and dismisses the Prime Minister and other ministers" "fact.king-appoints-and-dismisses-the-prime-minister-and-other-ministers",
    stated 0 .competence "The King fixes the number of ministers and their portfolios" "fact.king-fixes-the-number-of-ministers-and-their-portfolios",
    rule 0 .legalEffect "Signature requirement for a legislative or government decision"
      (all ["fact.decision-concerns-legislation-or-government", "fact.signature-requirement-is-claimed-to-be-met"])
      (all ["fact.king-signed-the-decision", "fact.at-least-one-minister-countersigned-the-decision"]),
    whenAll 0 .legalEffect "This minister is responsible for the decision" "fact.this-minister-is-responsible-for-the-decision" ["fact.this-minister-countersigned-the-decision"] ]⟩,
  ⟨15, "No confidence and caretaker government", [
    rule 1 .prohibition "A censured minister cannot remain in ordinary office"
      (.fact "fact.folketing-expressed-no-confidence-in-the-minister")
      (.neg (.fact "fact.minister-remains-in-ordinary-office")),
    rule 2 .duty "No confidence in the Prime Minister triggers resignation request or election"
      (.fact "fact.folketing-expressed-no-confidence-in-the-prime-minister")
      (any ["fact.prime-minister-requested-the-ministrys-dismissal", "fact.general-election-was-called"]),
    rule 2 .duty "Outgoing ministry continues pending replacement"
      ((any ["fact.ministry-lost-a-confidence-vote", "fact.ministry-requested-dismissal"])
        |>.conj (.neg (.fact "fact.new-ministry-has-been-appointed")))
      (.fact "fact.outgoing-ministry-continues-in-a-caretaker-capacity"),
    whenAll 2 .prohibition "The act is necessary to keep departmental business running" "fact.act-is-necessary-to-keep-departmental-business-running"
      ["fact.caretaker-minister-performs-the-act"] ]⟩,
  ⟨16, "Ministerial impeachment", [
    stated 0 .competence "The King or Folketing may impeach a minister for official conduct" "fact.king-or-folketing-may-impeach-a-minister-for-official-conduct",
    whenAll 0 .duty "The Court of Impeachment hears the case" "fact.court-of-impeachment-hears-the-case" ["fact.impeachment-case-concerns-a-ministers-official-conduct"] ]⟩,
  ⟨17, "Council of State", [
    stated 1 .declaration "The ministers collectively constitute the Council of State" "fact.ministers-collectively-constitute-the-council-of-state",
    whenAll 1 .right "The heir sits on the Council of State" "fact.heir-sits-on-the-council-of-state" ["fact.heir-is-of-age"],
    rule 1 .duty "The King presides over the Council of State"
      (.neg (any ["fact.section-8-interim-arrangement-applies", "fact.council-of-state-governs-under-a-section-9-statute"]))
      (.fact "fact.king-presides-over-the-council-of-state"),
    rule 2 .duty "Council of State deliberation" (any ["fact.matter-is-a-law", "fact.matter-is-an-important-government-measure"])
      (.fact "fact.council-of-state-deliberates-on-the-matter") ]⟩,
  ⟨18, "Council of Ministers", [
    whenAll 0 .competence "The King may refer the matter to a Council of Ministers" "fact.king-may-refer-the-matter-to-a-council-of-ministers" ["fact.king-cannot-hold-a-council-of-state"],
    rule 0 .duty "Council of Ministers composition and proceedings" (.fact "fact.matter-is-referred-to-a-council-of-ministers")
      (all ["fact.all-ministers-constitute-the-council", "fact.prime-minister-presides",
        "fact.every-minister-records-a-vote", "fact.council-decides-by-majority"]),
    rule 0 .duty "Handling the Council of Ministers' recommendation" (.fact "fact.council-of-ministers-made-its-recommendation")
      ((all ["fact.present-ministers-signed-the-minutes", "fact.prime-minister-submitted-the-minutes-to-the-king"])
        |>.conj (any ["fact.king-approved-the-recommendation-directly", "fact.king-referred-it-to-the-council-of-state"])) ]⟩,
  ⟨19, "Foreign affairs", [
    stated 1 .competence "The King acts for the Realm in international affairs" "fact.king-acts-for-the-realm-in-international-affairs",
    rule 1 .prohibition "Folketing consent for specified international decisions"
      (any ["fact.act-changes-the-realms-territory", "fact.international-obligation-requires-folketing-participation",
        "fact.international-obligation-is-of-major-importance", "fact.act-terminates-an-agreement-concluded-with-folketing-consent"])
      (.fact "fact.folketing-consented"),
    rule 2 .prohibition "Consent for military force against a foreign state absent the constitutional defence exception"
      ((Expr.fact "fact.military-force-is-used-against-a-foreign-state").conj
        (.neg (.fact "fact.action-defends-the-realm-or-danish-forces-against-armed-attack")))
      (.fact "fact.folketing-consented"),
    whenAll 2 .duty "The measure was submitted to the Folketing immediately" "fact.measure-was-submitted-to-the-folketing-immediately" ["fact.measure-was-taken-under-section-19-2"],
    whenAll 2 .duty "The Folketing was convened without delay" "fact.folketing-was-convened-without-delay"
      ["fact.measure-was-taken-under-section-19-2", "fact.folketing-was-not-in-session"],
    stated 3 .duty "The Folketing elects a Foreign Policy Committee from its own members" "fact.folketing-elects-a-foreign-policy-committee-from-its-own-members",
    whenAll 3 .duty "The Government consulted the Foreign Policy Committee before deciding" "fact.government-consulted-the-foreign-policy-committee-before-deciding"
      ["fact.decision-has-major-foreign-policy-significance"],
    stated 3 .duty "A statute further regulates the Foreign Policy Committee" "fact.statute-further-regulates-the-foreign-policy-committee" ]⟩,
  ⟨20, "Transfer of constitutional powers", [
    rule 1 .prohibition "Conditions for transferring constitutional powers"
      (.fact "fact.constitutional-powers-of-the-realm-are-transferred")
      (all ["fact.transfer-is-made-by-statute", "fact.transfer-has-a-specified-scope",
        "fact.recipient-is-an-international-authority-created-by-mutual-agreement-with-other-states",
        "fact.authority-promotes-international-legal-order-and-cooperation"]),
    rule 2 .prohibition "Five-sixths approval or eligible referendum route" (.fact "fact.transfer-bill-is-treated-as-passed")
      ((Expr.fact "fact.at-least-five-sixths-of-folketing-members-voted-in-favour").disj
        (all ["fact.bill-met-the-ordinary-parliamentary-majority", "fact.government-maintained-the-bill",
          "fact.referendum-under-section-42-rules-did-not-reject-the-bill"])),
    rule 2 .duty "Submit the maintained bill to a referendum when only the ordinary majority was reached"
      ((all ["fact.bill-met-the-ordinary-parliamentary-majority", "fact.government-maintained-the-bill"]) |>.conj
        (.neg (.fact "fact.at-least-five-sixths-of-folketing-members-voted-in-favour")))
      (.fact "fact.bill-was-submitted-to-the-electorate-under-section-42-rules") ]⟩,
  ⟨21, "Royal initiative", [
    stated 0 .competence "The King may cause bills and other proposals to be introduced in the Folketing" "fact.king-may-cause-bills-and-other-proposals-to-be-introduced-in-the-folketing" ]⟩,
  ⟨22, "Assent and promulgation", [
    rule 0 .prohibition "Section 22 conditions for a bill to acquire force of law" (.fact "fact.bill-acquired-force-as-a-law")
      (all ["fact.folketing-finally-passed-the-bill", "fact.royal-assent-was-given-within-30-days-of-final-passage"]),
    rule 0 .duty "Promulgation and execution of a law" (.fact "fact.bill-acquired-force-as-a-law")
      (all ["fact.king-ordered-promulgation", "fact.king-provides-for-execution"]) ]⟩,
  ⟨23, "Provisional laws", [
    rule 0 .prohibition "Prerequisites for a provisional law" (.fact "fact.king-issued-a-provisional-law")
      (all ["fact.case-is-particularly-urgent", "fact.folketing-cannot-assemble", "fact.law-is-consistent-with-the-constitutional-act"]),
    whenAll 0 .duty "The provisional law was immediately submitted for approval or rejection" "fact.provisional-law-was-immediately-submitted-for-approval-or-rejection"
      ["fact.king-issued-a-provisional-law", "fact.folketing-reconvened"] ]⟩,
  ⟨24, "Pardons and amnesty", [
    stated 0 .competence "The King may pardon and grant amnesty" "fact.king-may-pardon-and-grant-amnesty",
    whenAll 0 .prohibition "The Folketing consented to the pardon" "fact.folketing-consented-to-the-pardon"
      ["fact.king-pardoned-a-minister-for-a-sentence-imposed-by-the-court-of-impeachment"] ]⟩,
  ⟨25, "Royal grants and exemptions", [
    rule 0 .prohibition "Legal basis for a royal grant or exemption"
      (.fact "fact.king-grants-an-exemption-or-concession-directly-or-through-the-competent-authority")
      (any ["fact.it-remains-in-use-under-pre-5-june-1849-rules", "fact.statute-since-5-june-1849-authorizes-it"]) ]⟩,
  ⟨26, "Coinage", [
    stated 0 .competence "The King may cause coin to be minted in accordance with statute" "fact.king-may-cause-coin-to-be-minted-in-accordance-with-statute",
    whenAll 0 .prohibition "The minting is authorized by statute" "fact.minting-is-authorized-by-statute" ["fact.king-causes-coin-to-be-minted"] ]⟩,
  ⟨27, "Civil servants", [
    stated 1 .duty "A statute regulates appointment of civil servants" "fact.statute-regulates-appointment-of-civil-servants",
    whenAll 1 .prohibition "The person has Danish nationality" "fact.person-has-danish-nationality" ["fact.person-is-appointed-as-a-civil-servant"],
    whenAll 1 .duty "The appointee solemnly promised to uphold the Constitutional Act" "fact.appointee-solemnly-promised-to-uphold-the-constitutional-act" ["fact.king-appointed-the-civil-servant"],
    stated 2 .duty "A statute regulates dismissal, transfer and retirement subject to section 64" "fact.statute-regulates-dismissal-transfer-and-retirement-subject-to-section-64",
    rule 3 .prohibition "Safeguards for involuntary transfer of a royal appointee"
      (all ["fact.civil-servant-was-appointed-by-the-king", "fact.civil-servant-was-transferred-without-consent"])
      (all ["fact.transfer-does-not-reduce-earnings-attached-to-the-position",
        "fact.civil-servant-could-choose-transfer-or-dismissal-with-a-pension-under-ordinary-rules"]) ]⟩,

  -- Chapter IV
  ⟨28, "Folketing composition", [
    stated 0 .declaration "The Folketing is a single chamber" "fact.folketing-is-a-single-chamber",
    stated 0 .prohibition "The Folketing has at most 179 members" "fact.folketing-has-at-most-179-members",
    stated 0 .duty "Exactly two members are elected in the Faroe Islands and exactly two in Greenland" "fact.exactly-two-members-are-elected-in-the-faroe-islands-and-exactly-two-in-greenland" ]⟩,
  ⟨29, "Voting eligibility and voting age", [
    rule 1 .right "Ordinary qualifications trigger voting entitlement" votingQualifications
      (.fact "fact.person-is-entitled-to-vote-in-folketing-elections"),
    rule 1 .prohibition "Folketing voting entitlement requires the qualifications in section 29(1)"
      (.fact "fact.person-is-entitled-to-vote-in-folketing-elections") votingQualifications,
    stated 1 .duty "A statute determines the extent of any loss of voting rights for punishment or statutory poor relief" "fact.statute-determines-the-extent-of-any-loss-of-voting-rights-for-punishment-or-statutory-poor-relief",
    stated 2 .legalEffect "The initial voting age was set by the vote held under the 25 March 1953 Act" "fact.initial-voting-age-was-set-by-the-vote-held-under-the-25-march-1953-act",
    stated 2 .competence "A statute may change the voting age" "fact.statute-may-change-the-voting-age",
    whenAll 2 .prohibition "A referendum applying section 42(5) was held and did not reject the voting-age provision" "fact.referendum-applying-section-42-5-was-held-and-did-not-reject-the-voting-age-provision"
      ["fact.royal-assent-was-given-to-a-voting-age-change-passed-by-the-folketing"] ]⟩,
  ⟨30, "Eligibility for election", [
    rule 1 .right "Folketing voters are eligible subject to the disqualifying conviction clause"
      ((Expr.fact "fact.person-is-entitled-to-vote-in-folketing-elections").conj
        (.neg (.fact "fact.conviction-makes-the-person-publicly-regarded-as-unworthy-of-membership")))
      (.fact "fact.person-is-eligible-for-election-to-the-folketing"),
    whenAll 1 .prohibition "The person is entitled to vote in Folketing elections" "fact.person-is-entitled-to-vote-in-folketing-elections"
      ["fact.person-is-eligible-for-election-to-the-folketing"],
    rule 1 .prohibition "The disqualifying conviction precludes eligibility"
      (.fact "fact.conviction-makes-the-person-publicly-regarded-as-unworthy-of-membership")
      (.neg (.fact "fact.person-is-eligible-for-election-to-the-folketing")),
    whenAll 2 .right "The civil servant may accept election without Government consent" "fact.civil-servant-may-accept-election-without-government-consent" ["fact.civil-servant-was-elected-to-the-folketing"] ]⟩,
  ⟨31, "Election system", [
    stated 1 .duty "Folketing elections are general, direct and secret" "fact.folketing-elections-are-general-direct-and-secret",
    stated 2 .duty "Electoral law sets voting and representation rules, including the use of single-member districts with proportional representation" "fact.electoral-law-sets-voting-and-representation-rules-including-the-use-of-single-member-districts-with-proportional-representation",
    stated 3 .duty "Geographical allocation considers population, electorate and population density" "fact.geographical-allocation-considers-population-electorate-and-population-density",
    stated 4 .duty "Electoral law regulates substitutes, their admission and any new poll" "fact.electoral-law-regulates-substitutes-their-admission-and-any-new-poll",
    stated 5 .competence "A statute may set special rules for Greenland's representation" "fact.statute-may-set-special-rules-for-greenlands-representation" ]⟩,
  ⟨32, "Terms, elections and mandates", [
    stated 1 .declaration "The normal Folketing term is four years" "fact.normal-folketing-term-is-four-years",
    stated 2 .competence "The King may call an election before the term expires subject to the new-ministry condition" "fact.king-may-call-an-election-before-the-term-expires-subject-to-the-new-ministry-condition",
    whenAll 2 .prohibition "The Prime Minister appeared before the Folketing before the election was called" "fact.prime-minister-appeared-before-the-folketing-before-the-election-was-called"
      ["fact.election-was-called-after-appointment-of-a-new-ministry"],
    stated 3 .duty "The Prime Minister arranges for a general election before the term expires" "fact.prime-minister-arranges-for-a-general-election-before-the-term-expires",
    whenAll 4 .prohibition "The new election has taken place" "fact.new-election-has-taken-place" ["fact.existing-mandates-terminate-because-of-a-new-election"],
    stated 5 .competence "Special rules on commencement and expiry of Faroese and Greenlandic mandates may be made by statute" "fact.special-rules-on-commencement-and-expiry-of-faroese-and-greenlandic-mandates-may-be-made-by-statute",
    whenAll 6 .legalEffect "The member's mandate has ended" "fact.members-mandate-has-ended" ["fact.member-lost-eligibility"],
    whenAll 7 .duty "The new member solemnly promised to uphold the Constitutional Act" "fact.new-member-solemnly-promised-to-uphold-the-constitutional-act"
      ["fact.new-members-election-was-approved"] ]⟩,
  ⟨33, "Mandate adjudication", [
    stated 0 .competence "The Folketing itself decides the validity of elections of its members and loss of eligibility" "fact.folketing-itself-decides-the-validity-of-elections-of-its-members-and-loss-of-eligibility" ]⟩,
  ⟨34, "Inviolability of the Folketing", [
    stated 0 .declaration "The Folketing is inviolable" "fact.folketing-is-inviolable",
    rule 0 .legalEffect "High treason classification"
      (any ["fact.person-attacks-the-folketings-security-or-freedom",
        "fact.person-issues-or-follows-an-order-aimed-at-its-security-or-freedom"])
      (.fact "fact.conduct-constitutes-high-treason") ]⟩
]

end Grundloven
