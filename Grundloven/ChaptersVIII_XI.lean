import Grundloven.Model

namespace Grundloven

def chaptersVIII_XI : List Section := [
  -- Chapter VIII
  ⟨71, "Personal liberty and judicial safeguards", [
    stated 1 .declaration "Personal liberty is inviolable",
    rule 1 .prohibition "Protected status cannot ground detention of a Danish citizen"
      (all ["A person was deprived of liberty", "The person is a Danish citizen"])
      (.neg (any ["Detention was based on political convictions", "Detention was based on religious convictions",
        "Detention was based on descent"])),
    whenAll 2 .prohibition "The deprivation of liberty has statutory authority" ["A person was deprived of liberty"],
    rule 3 .duty "Production before a judge within 24 hours"
      ((Expr.fact "A person was arrested").conj (.neg (.fact "A valid Greenland statutory derogation covers the requirement")))
      (.fact "The arrested person was brought before a judge within 24 hours"),
    rule 3 .duty "Reasoned detention decision for a person who cannot immediately be released"
      ((all ["A person was arrested", "The person cannot immediately be released"]) |>.conj
        (.neg (.fact "A valid Greenland statutory derogation covers the requirement")))
      (all ["The judge decided whether to detain the person", "The order states the judge's reasons",
        "The decision was as soon as possible and within three days"]),
    rule 3 .duty "Terms of security for release"
      ((all ["A person was arrested", "The person cannot immediately be released", "Release on security is possible"]) |>.conj
        (.neg (.fact "A valid Greenland statutory derogation covers the requirement")))
      (.fact "The judge determined the nature and amount of security"),
    whenAll 3 .prohibition "Greenland's local circumstances require this statutory derogation"
      ["A Greenland statute derogates from the section 71(3) requirement"],
    whenAll 4 .right "The person may immediately and separately appeal the order to a higher court"
      ["The judge made an order under section 71(3)"],
    rule 5 .prohibition "Bar on remand for a fine-only or simple-detention-only offence"
      (.fact "The person was remanded pending trial")
      (.neg (.fact "The offence is punishable only by fine or simple detention")),
    rule 6 .duty "Review of qualifying non-criminal detention on request"
      ((all ["A person was detained outside criminal proceedings", "A request was made by the detainee or representative"])
        |>.conj (.neg (any ["A judicial authority ordered the detention", "Immigration legislation authorizes the detention"])))
      (.fact "An ordinary court or other judicial authority was asked to review legality"),
    stated 6 .duty "A statute sets detailed rules for review under section 71(6)",
    rule 7 .duty "Supervision and complaint access for people within section 71(6)"
      (.fact "The detainee is within the class described in section 71(6)")
      (all ["A Folketing-appointed body supervises treatment", "The detainee can contact the body"]) ]⟩,
  ⟨72, "Home and private communications", [
    stated 0 .declaration "The home is inviolable",
    rule 0 .prohibition "Warrant or specific statutory exception"
      (any ["Authorities searched a home", "Authorities seized or examined letters or other papers",
        "Authorities breached secrecy of post, telegraph or telephone communications"])
      (any ["A judicial warrant authorizes the intrusion", "A specific statutory exception authorizes the intrusion"]) ]⟩,
  ⟨73, "Property and expropriation", [
    stated 1 .declaration "The right to property is inviolable",
    rule 1 .prohibition "Requirements for expropriation" (.fact "The owner was compelled to surrender property")
      (all ["The public interest requires the expropriation", "A statute authorizes the expropriation",
        "Full compensation is provided"]),
    whenAll 2 .right "The members may require postponement of submission for assent"
      ["The Folketing finally passed an expropriation bill", "At least one-third of Folketing members demanded postponement within three weekdays"],
    rule 2 .prohibition "Submission after a qualifying expropriation postponement demand"
      (all ["A qualifying section 73(2) demand was made", "The expropriation bill was submitted for royal assent"])
      (all ["A new Folketing election occurred", "The newly assembled Folketing passed the bill again"]),
    stated 3 .right "The legality of expropriation and the amount of compensation can be challenged in court",
    stated 3 .competence "A statute may assign compensation amount review to courts established for that purpose" ]⟩,
  ⟨74, "Access to trade", [
    rule 0 .duty "Repeal of unjustified restrictions on free and equal access to trade"
      ((Expr.fact "A restriction limits free and equal access to trade").conj
        (.neg (.fact "The public interest justifies the restriction")))
      (.fact "The restriction was repealed by statute") ]⟩,
  ⟨75, "Employment and public assistance", [
    stated 1 .objective "Promote opportunities for citizens able to work on terms securing a livelihood",
    whenAll 2 .right "The person is entitled to public assistance subject to statutory obligations"
      ["The person cannot support himself, herself or dependants as applicable", "No other person is liable for support",
        "The person accepts the statutory obligations"] ]⟩,
  ⟨76, "Education", [
    whenAll 0 .right "The child is entitled to free education in the public school"
      ["The child is of compulsory school age"],
    whenAll 0 .legalEffect "The parent or guardian may educate the child outside the public school"
      ["The parent or guardian provides education comparable to ordinary public school standards"] ]⟩,
  ⟨77, "Publication and prior restraints", [
    stated 0 .right "Everyone may publish their thoughts in print, writing and speech subject to responsibility before the courts",
    rule 0 .prohibition "Ban on reintroducing preventive restraints"
      (any ["Censorship is reintroduced", "Another preventive restraint is reintroduced"]) .never ]⟩,
  ⟨78, "Freedom of association", [
    whenAll 1 .right "Citizens may form the association without prior permission" ["The association has a lawful aim"],
    rule 2 .duty "Dissolution by judgment for specified unlawful methods"
      (any ["The association operates by or pursues its aims through violence or incitement to violence",
        "The association operates by or pursues its aims through comparable criminal coercion of others"])
      (.fact "The association is dissolved by judgment"),
    rule 3 .prohibition "No dissolution by government action" (.fact "The government dissolved the association") .never,
    whenAll 3 .duty "Dissolution proceedings were initiated immediately"
      ["The government provisionally banned the association"],
    whenAll 4 .right "The case can reach the Supreme Court without special permission"
      ["The case concerns dissolution of a political association"],
    stated 5 .duty "A statute establishes the legal consequences of dissolution" ]⟩,
  ⟨79, "Freedom of assembly", [
    whenAll 0 .right "Citizens may assemble without prior permission" ["The assembly is unarmed"],
    whenAll 0 .competence "Police may attend" ["The assembly is public"],
    whenAll 0 .prohibition "Danger to public peace is feared on account of the assembly"
      ["An open-air assembly was prohibited under section 79"] ]⟩,
  ⟨80, "Intervention at public disturbances", [
    rule 0 .prohibition "Constitutional prerequisite for intervention under section 80"
      ((all ["The armed forces intervened in a disturbance"]) |>.conj
        (.neg (.fact "The armed forces were attacked")))
      (.fact "Three prior calls to disperse made in the name of the King and the law were unsuccessful") ]⟩,
  ⟨81, "Duty to contribute to defence", [
    whenAll 0 .duty "The person must personally contribute to defence as prescribed by statute"
      ["The person falls within the constitutional class of men fit to bear arms"] ]⟩,
  ⟨82, "Local self-government", [
    stated 0 .right "Municipalities manage their own affairs under state supervision",
    stated 0 .duty "A statute regulates municipal self-government" ]⟩,
  ⟨83, "Privileges of rank", [
    stated 0 .legalEffect "Statutory privileges attached to nobility, title or rank are abolished" ]⟩,
  ⟨84, "Hereditary estates and family entails", [
    rule 0 .prohibition "No new estate or entail of a kind specified by section 84"
      (.fact "A new fief, entailed estate or other covered family entail was created") .never ]⟩,
  ⟨85, "Application of selected rights to the armed forces", [
    whenAll 0 .legalEffect "Sections 71, 78 and 79 apply subject to restrictions prescribed by military statutes"
      ["The issue concerns application of one of these sections to the armed forces"] ]⟩,

  -- Chapter IX
  ⟨86, "Local and church council voting age", [
    rule 0 .duty "Default voting age for local and church council elections"
      ((Expr.fact "The election is for a municipal or church council").conj
        (.neg (.fact "The election is in the Faroe Islands or Greenland")))
      (.fact "The voting age equals the applicable Folketing voting age"),
    whenAll 0 .duty "The voting age is set by or under statute"
      ["The election is for a municipal or church council", "The election is in the Faroe Islands or Greenland"] ]⟩,
  ⟨87, "Preserved rights of certain Icelandic citizens", [
    whenAll 0 .right "The person retains constitutional rights attached to Danish nationality"
      ["The person is Icelandic", "The treaty-repeal statute grants the person equal status with Danish citizens"] ]⟩,

  -- Chapter X
  ⟨88, "Constitutional amendment procedure", [
    rule 0 .duty "Call an election to proceed with a constitutional bill"
      (all ["The Folketing passed a constitutional bill", "The Government wished to proceed"])
      (.fact "A new Folketing election was called"),
    rule 0 .duty "After unchanged passage, hold a referendum within six months"
      (all ["A new Folketing was elected", "The newly elected Folketing passed the bill unchanged"])
      (all ["The bill was put to a direct vote of the parliamentary electorate",
        "The referendum used the text passed by the newly elected Folketing",
        "The referendum took place within six months of final passage"]),
    stated 0 .duty "A statute gives the detailed procedure for the constitutional referendum",
    rule 0 .prohibition "Conditions for incorporation of an amendment"
      (.fact "The amendment was incorporated into the Constitutional Act")
      (all ["The Folketing passed a constitutional bill", "The Government wished to proceed",
        "A new Folketing election was called", "A new Folketing was elected",
        "The newly elected Folketing passed the bill unchanged",
        "The bill was put to a direct vote of the parliamentary electorate",
        "The referendum used the text passed by the newly elected Folketing",
        "The referendum took place within six months of final passage", "A majority of participants voted in favour",
        "At least 40 percent of eligible voters voted in favour",
        "Royal assent was given to the referendum-approved text after approval"]),
    whenAll 0 .legalEffect "The amendment was incorporated into the Constitutional Act"
      ["The section 88 procedure was completed in order and the bill received royal assent"] ]⟩,

  -- Chapter XI
  ⟨89, "Commencement and transition in 1953", [
    stated 0 .legalEffect "The 1953 Constitutional Act entered into force immediately",
    rule 0 .legalEffect "Transitional Rigsdag rules pending the first new election"
      (.fact "The inquiry concerns the 1953 transition before the election in Chapter IV")
      (all ["The last Rigsdag under the prior constitution continued",
        "The prior constitutional provisions governing that Rigsdag remained in force temporarily"]) ]⟩
]

end Grundloven
