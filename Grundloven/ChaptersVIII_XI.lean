import Grundloven.Model

namespace Grundloven

def chaptersVIII_XI : List Section := [
  -- Chapter VIII
  ⟨71, "Personal liberty and judicial safeguards", [
    stated 1 .declaration "Personal liberty is inviolable" "fact.personal-liberty-is-inviolable",
    rule 1 .prohibition "Protected status cannot ground detention of a Danish citizen"
      (all ["fact.person-was-deprived-of-liberty", "fact.person-is-a-danish-citizen"])
      (.neg (any ["fact.detention-was-based-on-political-convictions", "fact.detention-was-based-on-religious-convictions",
        "fact.detention-was-based-on-descent"])),
    whenAll 2 .prohibition "The deprivation of liberty has statutory authority" "fact.deprivation-of-liberty-has-statutory-authority" ["fact.person-was-deprived-of-liberty"],
    rule 3 .duty "Production before a judge within 24 hours"
      ((Expr.fact "fact.person-was-arrested").conj (.neg (.fact "fact.valid-greenland-statutory-derogation-covers-the-requirement")))
      (.fact "fact.arrested-person-was-brought-before-a-judge-within-24-hours"),
    rule 3 .duty "Reasoned detention decision for a person who cannot immediately be released"
      ((all ["fact.person-was-arrested", "fact.person-cannot-immediately-be-released"]) |>.conj
        (.neg (.fact "fact.valid-greenland-statutory-derogation-covers-the-requirement")))
      (all ["fact.judge-decided-whether-to-detain-the-person", "fact.order-states-the-judges-reasons",
        "fact.decision-was-as-soon-as-possible-and-within-three-days"]),
    rule 3 .duty "Terms of security for release"
      ((all ["fact.person-was-arrested", "fact.person-cannot-immediately-be-released", "fact.release-on-security-is-possible"]) |>.conj
        (.neg (.fact "fact.valid-greenland-statutory-derogation-covers-the-requirement")))
      (.fact "fact.judge-determined-the-nature-and-amount-of-security"),
    whenAll 3 .prohibition "Greenland's local circumstances require this statutory derogation" "fact.greenlands-local-circumstances-require-this-statutory-derogation"
      ["fact.greenland-statute-derogates-from-the-section-71-3-requirement"],
    whenAll 4 .right "The person may immediately and separately appeal the order to a higher court" "fact.person-may-immediately-and-separately-appeal-the-order-to-a-higher-court"
      ["fact.judge-made-an-order-under-section-71-3"],
    rule 5 .prohibition "Bar on remand for a fine-only or simple-detention-only offence"
      (.fact "fact.person-was-remanded-pending-trial")
      (.neg (.fact "fact.offence-is-punishable-only-by-fine-or-simple-detention")),
    rule 6 .duty "Review of qualifying non-criminal detention on request"
      ((all ["fact.person-was-detained-outside-criminal-proceedings", "fact.request-was-made-by-the-detainee-or-representative"])
        |>.conj (.neg (any ["fact.judicial-authority-ordered-the-detention", "fact.immigration-legislation-authorizes-the-detention"])))
      (.fact "fact.ordinary-court-or-other-judicial-authority-was-asked-to-review-legality"),
    stated 6 .duty "A statute sets detailed rules for review under section 71(6)" "fact.statute-sets-detailed-rules-for-review-under-section-71-6",
    rule 7 .duty "Supervision and complaint access for people within section 71(6)"
      (.fact "fact.detainee-is-within-the-class-described-in-section-71-6")
      (all ["fact.folketing-appointed-body-supervises-treatment", "fact.detainee-can-contact-the-body"]) ]⟩,
  ⟨72, "Home and private communications", [
    stated 0 .declaration "The home is inviolable" "fact.home-is-inviolable",
    rule 0 .prohibition "Warrant or specific statutory exception"
      (any ["fact.authorities-searched-a-home", "fact.authorities-seized-or-examined-letters-or-other-papers",
        "fact.authorities-breached-secrecy-of-post-telegraph-or-telephone-communications"])
      (any ["fact.judicial-warrant-authorizes-the-intrusion", "fact.specific-statutory-exception-authorizes-the-intrusion"]) ]⟩,
  ⟨73, "Property and expropriation", [
    stated 1 .declaration "The right to property is inviolable" "fact.right-to-property-is-inviolable",
    rule 1 .prohibition "Requirements for expropriation" (.fact "fact.owner-compelled-to-surrender-property")
      (all ["fact.public-interest-requires-expropriation", "fact.statute-authorizes-expropriation",
        "fact.full-compensation-provided"]),
    whenAll 2 .right "The members may require postponement of submission for assent" "fact.members-may-require-postponement-of-submission-for-assent"
      ["fact.folketing-finally-passed-an-expropriation-bill", "fact.at-least-one-third-of-folketing-members-demanded-postponement-within-three-weekdays"],
    rule 2 .prohibition "Submission after a qualifying expropriation postponement demand"
      (all ["fact.qualifying-section-73-2-demand-was-made", "fact.expropriation-bill-was-submitted-for-royal-assent"])
      (all ["fact.new-folketing-election-occurred", "fact.newly-assembled-folketing-passed-the-bill-again"]),
    stated 3 .right "The legality of expropriation and the amount of compensation can be challenged in court" "fact.legality-of-expropriation-and-the-amount-of-compensation-can-be-challenged-in-court",
    stated 3 .competence "A statute may assign compensation amount review to courts established for that purpose" "fact.statute-may-assign-compensation-amount-review-to-courts-established-for-that-purpose" ]⟩,
  ⟨74, "Access to trade", [
    rule 0 .duty "Repeal of unjustified restrictions on free and equal access to trade"
      ((Expr.fact "fact.restriction-limits-free-and-equal-access-to-trade").conj
        (.neg (.fact "fact.public-interest-justifies-the-restriction")))
      (.fact "fact.restriction-was-repealed-by-statute") ]⟩,
  ⟨75, "Employment and public assistance", [
    stated 1 .objective "Promote opportunities for citizens able to work on terms securing a livelihood" "fact.promote-opportunities-for-citizens-able-to-work-on-terms-securing-a-livelihood",
    whenAll 2 .right "The person is entitled to public assistance subject to statutory obligations" "fact.person-is-entitled-to-public-assistance-subject-to-statutory-obligations"
      ["fact.person-cannot-support-himself-herself-or-dependants-as-applicable", "fact.no-other-person-is-liable-for-support",
        "fact.person-accepts-the-statutory-obligations"] ]⟩,
  ⟨76, "Education", [
    whenAll 0 .right "The child is entitled to free education in the public school" "fact.child-is-entitled-to-free-education-in-the-public-school"
      ["fact.child-is-of-compulsory-school-age"],
    whenAll 0 .legalEffect "The parent or guardian may educate the child outside the public school" "fact.parent-or-guardian-may-educate-the-child-outside-the-public-school"
      ["fact.parent-or-guardian-provides-education-comparable-to-ordinary-public-school-standards"] ]⟩,
  ⟨77, "Publication and prior restraints", [
    stated 0 .right "Everyone may publish their thoughts in print, writing and speech subject to responsibility before the courts" "fact.everyone-may-publish-their-thoughts-in-print-writing-and-speech-subject-to-responsibility-before-the-courts",
    rule 0 .prohibition "Ban on reintroducing preventive restraints"
      (any ["fact.censorship-is-reintroduced", "fact.another-preventive-restraint-is-reintroduced"]) .never ]⟩,
  ⟨78, "Freedom of association", [
    whenAll 1 .right "Citizens may form the association without prior permission" "fact.citizens-may-form-the-association-without-prior-permission" ["fact.association-has-a-lawful-aim"],
    rule 2 .duty "Dissolution by judgment for specified unlawful methods"
      (any ["fact.association-operates-by-or-pursues-its-aims-through-violence-or-incitement-to-violence",
        "fact.association-operates-by-or-pursues-its-aims-through-comparable-criminal-coercion-of-others"])
      (.fact "fact.association-is-dissolved-by-judgment"),
    rule 3 .prohibition "No dissolution by government action" (.fact "fact.government-dissolved-the-association") .never,
    whenAll 3 .duty "Dissolution proceedings were initiated immediately" "fact.dissolution-proceedings-were-initiated-immediately"
      ["fact.government-provisionally-banned-the-association"],
    whenAll 4 .right "The case can reach the Supreme Court without special permission" "fact.case-can-reach-the-supreme-court-without-special-permission"
      ["fact.case-concerns-dissolution-of-a-political-association"],
    stated 5 .duty "A statute establishes the legal consequences of dissolution" "fact.statute-establishes-the-legal-consequences-of-dissolution" ]⟩,
  ⟨79, "Freedom of assembly", [
    whenAll 0 .right "Citizens may assemble without prior permission" "fact.citizens-may-assemble-without-prior-permission" ["fact.assembly-is-unarmed"],
    whenAll 0 .competence "Police may attend" "fact.police-may-attend" ["fact.assembly-is-public"],
    whenAll 0 .prohibition "Danger to public peace is feared on account of the assembly" "fact.danger-to-public-peace-is-feared-on-account-of-the-assembly"
      ["fact.open-air-assembly-was-prohibited-under-section-79"] ]⟩,
  ⟨80, "Intervention at public disturbances", [
    rule 0 .prohibition "Constitutional prerequisite for intervention under section 80"
      ((all ["fact.armed-forces-intervened-in-a-disturbance"]) |>.conj
        (.neg (.fact "fact.armed-forces-were-attacked")))
      (.fact "fact.three-prior-calls-to-disperse-made-in-the-name-of-the-king-and-the-law-were-unsuccessful") ]⟩,
  ⟨81, "Duty to contribute to defence", [
    whenAll 0 .duty "The person must personally contribute to defence as prescribed by statute" "fact.person-must-personally-contribute-to-defence-as-prescribed-by-statute"
      ["fact.person-falls-within-the-constitutional-class-of-men-fit-to-bear-arms"] ]⟩,
  ⟨82, "Local self-government", [
    stated 0 .right "Municipalities manage their own affairs under state supervision" "fact.municipalities-manage-their-own-affairs-under-state-supervision",
    stated 0 .duty "A statute regulates municipal self-government" "fact.statute-regulates-municipal-self-government" ]⟩,
  ⟨83, "Privileges of rank", [
    stated 0 .legalEffect "Statutory privileges attached to nobility, title or rank are abolished" "fact.statutory-privileges-attached-to-nobility-title-or-rank-are-abolished" ]⟩,
  ⟨84, "Hereditary estates and family entails", [
    rule 0 .prohibition "No new estate or entail of a kind specified by section 84"
      (.fact "fact.new-fief-entailed-estate-or-other-covered-family-entail-was-created") .never ]⟩,
  ⟨85, "Application of selected rights to the armed forces", [
    whenAll 0 .legalEffect "Sections 71, 78 and 79 apply subject to restrictions prescribed by military statutes" "fact.sections-71-78-and-79-apply-subject-to-restrictions-prescribed-by-military-statutes"
      ["fact.issue-concerns-application-of-one-of-these-sections-to-the-armed-forces"] ]⟩,

  -- Chapter IX
  ⟨86, "Local and church council voting age", [
    rule 0 .duty "Default voting age for local and church council elections"
      ((Expr.fact "fact.election-is-for-a-municipal-or-church-council").conj
        (.neg (.fact "fact.election-is-in-the-faroe-islands-or-greenland")))
      (.fact "fact.voting-age-equals-the-applicable-folketing-voting-age"),
    whenAll 0 .duty "The voting age is set by or under statute" "fact.voting-age-is-set-by-or-under-statute"
      ["fact.election-is-for-a-municipal-or-church-council", "fact.election-is-in-the-faroe-islands-or-greenland"] ]⟩,
  ⟨87, "Preserved rights of certain Icelandic citizens", [
    whenAll 0 .right "The person retains constitutional rights attached to Danish nationality" "fact.person-retains-constitutional-rights-attached-to-danish-nationality"
      ["fact.person-is-icelandic", "fact.treaty-repeal-statute-grants-the-person-equal-status-with-danish-citizens"] ]⟩,

  -- Chapter X
  ⟨88, "Constitutional amendment procedure", [
    rule 0 .duty "Call an election to proceed with a constitutional bill"
      (all ["fact.folketing-passed-a-constitutional-bill", "fact.government-wished-to-proceed"])
      (.fact "fact.new-folketing-election-was-called"),
    rule 0 .duty "After unchanged passage, hold a referendum within six months"
      (all ["fact.new-folketing-was-elected", "fact.newly-elected-folketing-passed-the-bill-unchanged"])
      (all ["fact.bill-was-put-to-a-direct-vote-of-the-parliamentary-electorate",
        "fact.referendum-used-the-text-passed-by-the-newly-elected-folketing",
        "fact.referendum-took-place-within-six-months-of-final-passage"]),
    stated 0 .duty "A statute gives the detailed procedure for the constitutional referendum" "fact.statute-gives-the-detailed-procedure-for-the-constitutional-referendum",
    rule 0 .prohibition "Conditions for incorporation of an amendment"
      (.fact "fact.amendment-was-incorporated-into-the-constitutional-act")
      (all ["fact.folketing-passed-a-constitutional-bill", "fact.government-wished-to-proceed",
        "fact.new-folketing-election-was-called", "fact.new-folketing-was-elected",
        "fact.newly-elected-folketing-passed-the-bill-unchanged",
        "fact.bill-was-put-to-a-direct-vote-of-the-parliamentary-electorate",
        "fact.referendum-used-the-text-passed-by-the-newly-elected-folketing",
        "fact.referendum-took-place-within-six-months-of-final-passage", "fact.majority-of-participants-voted-in-favour",
        "fact.at-least-40-percent-of-eligible-voters-voted-in-favour",
        "fact.royal-assent-was-given-to-the-referendum-approved-text-after-approval"]),
    whenAll 0 .legalEffect "The amendment was incorporated into the Constitutional Act" "fact.amendment-was-incorporated-into-the-constitutional-act"
      ["fact.section-88-procedure-was-completed-in-order-and-the-bill-received-royal-assent"] ]⟩,

  -- Chapter XI
  ⟨89, "Commencement and transition in 1953", [
    stated 0 .legalEffect "The 1953 Constitutional Act entered into force immediately" "fact.1953-constitutional-act-entered-into-force-immediately",
    rule 0 .legalEffect "Transitional Rigsdag rules pending the first new election"
      (.fact "fact.inquiry-concerns-the-1953-transition-before-the-election-in-chapter-iv")
      (all ["fact.last-rigsdag-under-the-prior-constitution-continued",
        "fact.prior-constitutional-provisions-governing-that-rigsdag-remained-in-force-temporarily"]) ]⟩
]

end Grundloven
