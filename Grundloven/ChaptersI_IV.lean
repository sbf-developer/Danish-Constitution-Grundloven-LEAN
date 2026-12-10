import Grundloven.Model

namespace Grundloven

private def votingQualifications : Expr :=
  (all ["The person has Danish nationality", "The person is permanently resident in the Realm",
    "The person has reached the applicable voting age"]).conj
    (.neg (any ["The person is under the disqualifying form of guardianship", "A statutory disqualification applies"]))

def chaptersI_IV : List Section := [
  -- Chapter I
  ⟨1, "Territorial scope", [
    whenAll 0 .legalEffect "The Constitutional Act applies" ["The territory is part of the Danish Realm"] ]⟩,
  ⟨2, "Form of government and succession", [
    stated 0 .declaration "The form of government is a limited monarchy",
    whenAll 0 .duty "Succession for men and women follows the referenced Act of Succession" ["Succession to the throne is at issue"] ]⟩,
  ⟨3, "Allocation of state powers", [
    stated 0 .declaration "Legislative power belongs jointly to the King and the Folketing",
    stated 0 .declaration "Executive power belongs to the King",
    stated 0 .declaration "Judicial power belongs to the courts" ]⟩,
  ⟨4, "Established church", [
    stated 0 .declaration "The Evangelical Lutheran Church is the established church",
    stated 0 .duty "The state supports the Evangelical Lutheran Church as the established church" ]⟩,

  -- Chapter II
  ⟨5, "Regency in another country", [
    whenAll 0 .prohibition "The Folketing consented" ["The King acts as regent in another country"] ]⟩,
  ⟨6, "The King's confession", [
    stated 0 .duty "The King belongs to the Evangelical Lutheran Church" ]⟩,
  ⟨7, "Age of majority", [
    rule 0 .legalEffect "Age of majority for the King and heir" (any ["The person is the King", "The person is the heir"])
      (Expr.disj (all ["The person is of age", "The person is at least 18"])
        (.neg (any ["The person is of age", "The person is at least 18"]))) ]⟩,
  ⟨8, "Accession and constitutional oath", [
    whenAll 0 .duty "The King gave the written constitutional oath in the Council of State before assuming government"
      ["The King assumes government"],
    whenAll 0 .duty "Two identical originals go respectively to the Folketing archive and the National Archives"
      ["The constitutional oath was given"],
    rule 0 .duty "Council of State acts pending oath"
      ((all ["Accession occurred", "The King cannot immediately give the oath", "No prior oath was given as heir", "The oath is pending"])
        |>.conj (.neg (.fact "A statute assigns interim government differently")))
      (.fact "The Council of State conducts the government"),
    whenAll 0 .legalEffect "The King assumes government immediately on accession"
      ["Accession occurred", "The King already gave the oath as heir"] ]⟩,
  ⟨9, "Regency and vacancy", [
    stated 0 .duty "A statute regulates government during the King's minority, illness or absence",
    rule 0 .duty "Folketing fills a vacant throne without an heir" (all ["The throne is vacant", "There is no heir"])
      (all ["The Folketing elects a King", "The Folketing determines the future succession"]) ]⟩,
  ⟨10, "State provision for the King", [
    stated 1 .duty "A statute fixes the King's state allowance for the reign and the state property made available",
    stated 2 .prohibition "The King's state allowance is free of charges for debt" ]⟩,
  ⟨11, "Royal annuities", [
    stated 0 .competence "Annuities for members of the Royal House may be established by statute",
    whenAll 0 .prohibition "The Folketing consented to enjoyment of the royal annuity abroad"
      ["A royal annuity is enjoyed outside the Realm"] ]⟩,

  -- Chapter III
  ⟨12, "Exercise of royal authority", [
    stated 0 .declaration "The King holds supreme authority over the Realm subject to the Constitutional Act",
    stated 0 .duty "The King exercises this authority through ministers" ]⟩,
  ⟨13, "Responsibility for government", [
    stated 0 .declaration "The King is not answerable and his person is inviolable",
    stated 0 .declaration "Ministers are responsible for the conduct of government",
    stated 0 .duty "Ministerial responsibility is further defined by statute" ]⟩,
  ⟨14, "Ministerial office and countersignature", [
    stated 0 .competence "The King appoints and dismisses the Prime Minister and other ministers",
    stated 0 .competence "The King fixes the number of ministers and their portfolios",
    rule 0 .legalEffect "Signature requirement for a legislative or government decision"
      (all ["The decision concerns legislation or government", "The signature requirement is claimed to be met"])
      (all ["The King signed the decision", "At least one minister countersigned the decision"]),
    whenAll 0 .legalEffect "This minister is responsible for the decision" ["This minister countersigned the decision"] ]⟩,
  ⟨15, "No confidence and caretaker government", [
    rule 1 .prohibition "A censured minister cannot remain in ordinary office"
      (.fact "The Folketing expressed no confidence in the minister")
      (.neg (.fact "The minister remains in ordinary office")),
    rule 2 .duty "No confidence in the Prime Minister triggers resignation request or election"
      (.fact "The Folketing expressed no confidence in the Prime Minister")
      (any ["The Prime Minister requested the ministry's dismissal", "A general election was called"]),
    rule 2 .duty "Outgoing ministry continues pending replacement"
      ((any ["The ministry lost a confidence vote", "The ministry requested dismissal"])
        |>.conj (.neg (.fact "A new ministry has been appointed")))
      (.fact "The outgoing ministry continues in a caretaker capacity"),
    whenAll 2 .prohibition "The act is necessary to keep departmental business running"
      ["A caretaker minister performs the act"] ]⟩,
  ⟨16, "Ministerial impeachment", [
    stated 0 .competence "The King or Folketing may impeach a minister for official conduct",
    whenAll 0 .duty "The Court of Impeachment hears the case" ["An impeachment case concerns a minister's official conduct"] ]⟩,
  ⟨17, "Council of State", [
    stated 1 .declaration "The ministers collectively constitute the Council of State",
    whenAll 1 .right "The heir sits on the Council of State" ["The heir is of age"],
    rule 1 .duty "The King presides over the Council of State"
      (.neg (any ["The section 8 interim arrangement applies", "The Council of State governs under a section 9 statute"]))
      (.fact "The King presides over the Council of State"),
    rule 2 .duty "Council of State deliberation" (any ["The matter is a law", "The matter is an important government measure"])
      (.fact "The Council of State deliberates on the matter") ]⟩,
  ⟨18, "Council of Ministers", [
    whenAll 0 .competence "The King may refer the matter to a Council of Ministers" ["The King cannot hold a Council of State"],
    rule 0 .duty "Council of Ministers composition and proceedings" (.fact "The matter is referred to a Council of Ministers")
      (all ["All ministers constitute the council", "The Prime Minister presides",
        "Every minister records a vote", "The council decides by majority"]),
    rule 0 .duty "Handling the Council of Ministers' recommendation" (.fact "The Council of Ministers made its recommendation")
      ((all ["The present ministers signed the minutes", "The Prime Minister submitted the minutes to the King"])
        |>.conj (any ["The King approved the recommendation directly", "The King referred it to the Council of State"])) ]⟩,
  ⟨19, "Foreign affairs", [
    stated 1 .competence "The King acts for the Realm in international affairs",
    rule 1 .prohibition "Folketing consent for specified international decisions"
      (any ["The act changes the Realm's territory", "The international obligation requires Folketing participation",
        "The international obligation is of major importance", "The act terminates an agreement concluded with Folketing consent"])
      (.fact "The Folketing consented"),
    rule 2 .prohibition "Consent for military force against a foreign state absent the constitutional defence exception"
      ((Expr.fact "Military force is used against a foreign state").conj
        (.neg (.fact "The action defends the Realm or Danish forces against armed attack")))
      (.fact "The Folketing consented"),
    whenAll 2 .duty "The measure was submitted to the Folketing immediately" ["The measure was taken under section 19(2)"],
    whenAll 2 .duty "The Folketing was convened without delay"
      ["The measure was taken under section 19(2)", "The Folketing was not in session"],
    stated 3 .duty "The Folketing elects a Foreign Policy Committee from its own members",
    whenAll 3 .duty "The Government consulted the Foreign Policy Committee before deciding"
      ["The decision has major foreign policy significance"],
    stated 3 .duty "A statute further regulates the Foreign Policy Committee" ]⟩,
  ⟨20, "Transfer of constitutional powers", [
    rule 1 .prohibition "Conditions for transferring constitutional powers"
      (.fact "Constitutional powers of the Realm are transferred")
      (all ["The transfer is made by statute", "The transfer has a specified scope",
        "The recipient is an international authority created by mutual agreement with other states",
        "The authority promotes international legal order and cooperation"]),
    rule 2 .prohibition "Five-sixths approval or eligible referendum route" (.fact "A transfer bill is treated as passed")
      ((Expr.fact "At least five-sixths of Folketing members voted in favour").disj
        (all ["The bill met the ordinary parliamentary majority", "The Government maintained the bill",
          "The referendum under section 42 rules did not reject the bill"])),
    rule 2 .duty "Submit the maintained bill to a referendum when only the ordinary majority was reached"
      ((all ["The bill met the ordinary parliamentary majority", "The Government maintained the bill"]) |>.conj
        (.neg (.fact "At least five-sixths of Folketing members voted in favour")))
      (.fact "The bill was submitted to the electorate under section 42 rules") ]⟩,
  ⟨21, "Royal initiative", [
    stated 0 .competence "The King may cause bills and other proposals to be introduced in the Folketing" ]⟩,
  ⟨22, "Assent and promulgation", [
    rule 0 .prohibition "Section 22 conditions for a bill to acquire force of law" (.fact "The bill acquired force as a law")
      (all ["The Folketing finally passed the bill", "Royal assent was given within 30 days of final passage"]),
    rule 0 .duty "Promulgation and execution of a law" (.fact "The bill acquired force as a law")
      (all ["The King ordered promulgation", "The King provides for execution"]) ]⟩,
  ⟨23, "Provisional laws", [
    rule 0 .prohibition "Prerequisites for a provisional law" (.fact "The King issued a provisional law")
      (all ["The case is particularly urgent", "The Folketing cannot assemble", "The law is consistent with the Constitutional Act"]),
    whenAll 0 .duty "The provisional law was immediately submitted for approval or rejection"
      ["The King issued a provisional law", "The Folketing reconvened"] ]⟩,
  ⟨24, "Pardons and amnesty", [
    stated 0 .competence "The King may pardon and grant amnesty",
    whenAll 0 .prohibition "The Folketing consented to the pardon"
      ["The King pardoned a minister for a sentence imposed by the Court of Impeachment"] ]⟩,
  ⟨25, "Royal grants and exemptions", [
    rule 0 .prohibition "Legal basis for a royal grant or exemption"
      (.fact "The King grants an exemption or concession directly or through the competent authority")
      (any ["It remains in use under pre-5 June 1849 rules", "A statute since 5 June 1849 authorizes it"]) ]⟩,
  ⟨26, "Coinage", [
    stated 0 .competence "The King may cause coin to be minted in accordance with statute",
    whenAll 0 .prohibition "The minting is authorized by statute" ["The King causes coin to be minted"] ]⟩,
  ⟨27, "Civil servants", [
    stated 1 .duty "A statute regulates appointment of civil servants",
    whenAll 1 .prohibition "The person has Danish nationality" ["The person is appointed as a civil servant"],
    whenAll 1 .duty "The appointee solemnly promised to uphold the Constitutional Act" ["The King appointed the civil servant"],
    stated 2 .duty "A statute regulates dismissal, transfer and retirement subject to section 64",
    rule 3 .prohibition "Safeguards for involuntary transfer of a royal appointee"
      (all ["The civil servant was appointed by the King", "The civil servant was transferred without consent"])
      (all ["The transfer does not reduce earnings attached to the position",
        "The civil servant could choose transfer or dismissal with a pension under ordinary rules"]) ]⟩,

  -- Chapter IV
  ⟨28, "Folketing composition", [
    stated 0 .declaration "The Folketing is a single chamber",
    stated 0 .prohibition "The Folketing has at most 179 members",
    stated 0 .duty "Exactly two members are elected in the Faroe Islands and exactly two in Greenland" ]⟩,
  ⟨29, "Voting eligibility and voting age", [
    rule 1 .right "Ordinary qualifications trigger voting entitlement" votingQualifications
      (.fact "The person is entitled to vote in Folketing elections"),
    rule 1 .prohibition "Folketing voting entitlement requires the qualifications in section 29(1)"
      (.fact "The person is entitled to vote in Folketing elections") votingQualifications,
    stated 1 .duty "A statute determines the extent of any loss of voting rights for punishment or statutory poor relief",
    stated 2 .legalEffect "The initial voting age was set by the vote held under the 25 March 1953 Act",
    stated 2 .competence "A statute may change the voting age",
    whenAll 2 .prohibition "A referendum applying section 42(5) was held and did not reject the voting-age provision"
      ["Royal assent was given to a voting-age change passed by the Folketing"] ]⟩,
  ⟨30, "Eligibility for election", [
    rule 1 .right "Folketing voters are eligible subject to the disqualifying conviction clause"
      ((Expr.fact "The person is entitled to vote in Folketing elections").conj
        (.neg (.fact "A conviction makes the person publicly regarded as unworthy of membership")))
      (.fact "The person is eligible for election to the Folketing"),
    whenAll 1 .prohibition "The person is entitled to vote in Folketing elections"
      ["The person is eligible for election to the Folketing"],
    rule 1 .prohibition "The disqualifying conviction precludes eligibility"
      (.fact "A conviction makes the person publicly regarded as unworthy of membership")
      (.neg (.fact "The person is eligible for election to the Folketing")),
    whenAll 2 .right "The civil servant may accept election without Government consent" ["A civil servant was elected to the Folketing"] ]⟩,
  ⟨31, "Election system", [
    stated 1 .duty "Folketing elections are general, direct and secret",
    stated 2 .duty "Electoral law sets voting and representation rules, including the use of single-member districts with proportional representation",
    stated 3 .duty "Geographical allocation considers population, electorate and population density",
    stated 4 .duty "Electoral law regulates substitutes, their admission and any new poll",
    stated 5 .competence "A statute may set special rules for Greenland's representation" ]⟩,
  ⟨32, "Terms, elections and mandates", [
    stated 1 .declaration "The normal Folketing term is four years",
    stated 2 .competence "The King may call an election before the term expires subject to the new-ministry condition",
    whenAll 2 .prohibition "The Prime Minister appeared before the Folketing before the election was called"
      ["An election was called after appointment of a new ministry"],
    stated 3 .duty "The Prime Minister arranges for a general election before the term expires",
    whenAll 4 .prohibition "The new election has taken place" ["Existing mandates terminate because of a new election"],
    stated 5 .competence "Special rules on commencement and expiry of Faroese and Greenlandic mandates may be made by statute",
    whenAll 6 .legalEffect "The member's mandate has ended" ["The member lost eligibility"],
    whenAll 7 .duty "The new member solemnly promised to uphold the Constitutional Act"
      ["A new member's election was approved"] ]⟩,
  ⟨33, "Mandate adjudication", [
    stated 0 .competence "The Folketing itself decides the validity of elections of its members and loss of eligibility" ]⟩,
  ⟨34, "Inviolability of the Folketing", [
    stated 0 .declaration "The Folketing is inviolable",
    rule 0 .legalEffect "High treason classification"
      (any ["The person attacks the Folketing's security or freedom",
        "The person issues or follows an order aimed at its security or freedom"])
      (.fact "The conduct constitutes high treason") ]⟩
]

end Grundloven
