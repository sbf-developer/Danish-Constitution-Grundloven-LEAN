namespace Grundloven

/-- Each row gives the permanent fact ID (or a dash), the English wording, and the Danish wording. -/
def wordingTable : String := r#"
-	Territorial scope	Geografisk anvendelsesområde
fact.constitutional-act-applies	The Constitutional Act applies	Grundloven finder anvendelse
fact.territory-is-part-of-the-danish-realm	The territory is part of the Danish Realm	Området er en del af Danmarks Rige
-	Form of government and succession	Regeringsform og tronfølge
fact.form-of-government-is-a-limited-monarchy	The form of government is a limited monarchy	Regeringsformen er indskrænket monarkisk
fact.succession-for-men-and-women-follows-the-referenced-act-of-succession	Succession for men and women follows the referenced Act of Succession	Tronfølgen for mænd og kvinder følger den tronfølgelov, som grundloven henviser til
fact.succession-to-the-throne-is-at-issue	Succession to the throne is at issue	Spørgsmålet vedrører arvefølgen til tronen
-	Allocation of state powers	Fordeling af statsmagten
fact.legislative-power-belongs-jointly-to-the-king-and-the-folketing	Legislative power belongs jointly to the King and the Folketing	Kongen og Folketinget har den lovgivende magt i forening
fact.executive-power-belongs-to-the-king	Executive power belongs to the King	Kongen har den udøvende magt
fact.judicial-power-belongs-to-the-courts	Judicial power belongs to the courts	Domstolene har den dømmende magt
-	Established church	Folkekirken
fact.evangelical-lutheran-church-is-the-established-church	The Evangelical Lutheran Church is the established church	Den evangelisk-lutherske kirke er folkekirken
fact.state-supports-the-evangelical-lutheran-church-as-the-established-church	The state supports the Evangelical Lutheran Church as the established church	Staten understøtter den evangelisk-lutherske kirke som folkekirke
-	Regency in another country	Regent i et andet land
fact.folketing-consented	The Folketing consented	Folketinget gav samtykke
fact.king-acts-as-regent-in-another-country	The King acts as regent in another country	Kongen er regent i et andet land
-	The King's confession	Kongens trosretning
fact.king-belongs-to-the-evangelical-lutheran-church	The King belongs to the Evangelical Lutheran Church	Kongen hører til den evangelisk-lutherske kirke
-	Age of majority	Myndighedsalder
-	Age of majority for the King and heir	Kongens og tronfølgerens myndighedsalder
fact.person-is-the-king	The person is the King	Personen er kongen
fact.person-is-the-heir	The person is the heir	Personen er tronfølgeren
fact.person-is-of-age	The person is of age	Personen er myndig
fact.person-is-at-least-18	The person is at least 18	Personen er fyldt 18 år
-	Accession and constitutional oath	Regeringstiltræden og grundlovsforsikring
fact.king-gave-the-written-constitutional-oath-in-the-council-of-state-before-assuming-government	The King gave the written constitutional oath in the Council of State before assuming government	Kongen afgav skriftlig grundlovsforsikring i statsrådet før regeringstiltrædelsen
fact.king-assumes-government	The King assumes government	Kongen tiltræder regeringen
fact.two-identical-originals-go-respectively-to-the-folketing-archive-and-the-national-archives	Two identical originals go respectively to the Folketing archive and the National Archives	To ens originaler afleveres til henholdsvis Folketingets arkiv og Rigsarkivet
fact.constitutional-oath-was-given	The constitutional oath was given	Grundlovsforsikringen er afgivet
-	Council of State acts pending oath	Statsrådet fører regeringen, mens grundlovsforsikringen afventes
fact.accession-occurred	Accession occurred	Tronskiftet har fundet sted
fact.king-cannot-immediately-give-the-oath	The King cannot immediately give the oath	Kongen kan ikke straks afgive grundlovsforsikringen
fact.no-prior-oath-was-given-as-heir	No prior oath was given as heir	Grundlovsforsikringen blev ikke afgivet tidligere som tronfølger
fact.oath-is-pending	The oath is pending	Grundlovsforsikringen afventes
fact.statute-assigns-interim-government-differently	A statute assigns interim government differently	En lov fastsætter en anden ordning for den midlertidige regeringsførelse
fact.council-of-state-conducts-the-government	The Council of State conducts the government	Statsrådet fører regeringen
fact.king-assumes-government-immediately-on-accession	The King assumes government immediately on accession	Kongen tiltræder regeringen straks ved tronskiftet
fact.king-already-gave-the-oath-as-heir	The King already gave the oath as heir	Kongen afgav allerede grundlovsforsikringen som tronfølger
-	Regency and vacancy	Midlertidig regeringsførelse og tronledighed
fact.statute-regulates-government-during-the-kings-minority-illness-or-absence	A statute regulates government during the King's minority, illness or absence	En lov regulerer regeringsførelsen ved kongens umyndighed, sygdom eller fravær
-	Folketing fills a vacant throne without an heir	Folketinget besætter den ledige trone, når der ingen tronfølger er
fact.throne-is-vacant	The throne is vacant	Tronen er ledig
fact.there-is-no-heir	There is no heir	Der er ingen tronfølger
fact.folketing-elects-a-king	The Folketing elects a King	Folketinget vælger en konge
fact.folketing-determines-the-future-succession	The Folketing determines the future succession	Folketinget fastsætter den fremtidige arvefølge
-	State provision for the King	Statens ydelse til kongen
fact.statute-fixes-the-kings-state-allowance-for-the-reign-and-the-state-property-made-available	A statute fixes the King's state allowance for the reign and the state property made available	En lov fastsætter statsydelsen for regeringstiden og de statsejendele, der stilles til rådighed
fact.kings-state-allowance-is-free-of-charges-for-debt	The King's state allowance is free of charges for debt	Kongens statsydelse er ikke behæftet med gæld
-	Royal annuities	Kongelige årpenge
fact.annuities-for-members-of-the-royal-house-may-be-established-by-statute	Annuities for members of the Royal House may be established by statute	Årpenge til medlemmer af kongehuset kan fastsættes ved lov
fact.folketing-consented-to-enjoyment-of-the-royal-annuity-abroad	The Folketing consented to enjoyment of the royal annuity abroad	Folketinget gav samtykke til at nyde årpengene i udlandet
fact.royal-annuity-is-enjoyed-outside-the-realm	A royal annuity is enjoyed outside the Realm	Kongelige årpenge nydes uden for riget
-	Exercise of royal authority	Udøvelse af kongens myndighed
fact.king-holds-supreme-authority-over-the-realm-subject-to-the-constitutional-act	The King holds supreme authority over the Realm subject to the Constitutional Act	Kongen har den øverste myndighed over rigets anliggender inden for grundlovens grænser
fact.king-exercises-this-authority-through-ministers	The King exercises this authority through ministers	Kongen udøver myndigheden gennem ministrene
-	Responsibility for government	Ansvar for regeringsførelsen
fact.king-is-not-answerable-and-his-person-is-inviolable	The King is not answerable and his person is inviolable	Kongen er ansvarsfri, og hans person er fredhellig
fact.ministers-are-responsible-for-the-conduct-of-government	Ministers are responsible for the conduct of government	Ministrene har ansvaret for regeringsførelsen
fact.ministerial-responsibility-is-further-defined-by-statute	Ministerial responsibility is further defined by statute	Ministrenes ansvar fastsættes nærmere ved lov
-	Ministerial office and countersignature	Ministrenes embeder og medunderskrift
fact.king-appoints-and-dismisses-the-prime-minister-and-other-ministers	The King appoints and dismisses the Prime Minister and other ministers	Kongen udnævner og afskediger statsministeren og de øvrige ministre
fact.king-fixes-the-number-of-ministers-and-their-portfolios	The King fixes the number of ministers and their portfolios	Kongen fastsætter antallet af ministre og fordeler deres forretninger
-	Signature requirement for a legislative or government decision	Underskriftskravet for beslutninger om lovgivning eller regeringsførelse
fact.decision-concerns-legislation-or-government	The decision concerns legislation or government	Beslutningen vedrører lovgivningen eller regeringsførelsen
fact.signature-requirement-is-claimed-to-be-met	The signature requirement is claimed to be met	Det hævdes, at underskriftskravet er opfyldt
fact.king-signed-the-decision	The King signed the decision	Kongen underskrev beslutningen
fact.at-least-one-minister-countersigned-the-decision	At least one minister countersigned the decision	Mindst én minister medunderskrev beslutningen
fact.this-minister-is-responsible-for-the-decision	This minister is responsible for the decision	Denne minister er ansvarlig for beslutningen
fact.this-minister-countersigned-the-decision	This minister countersigned the decision	Denne minister medunderskrev beslutningen
-	No confidence and caretaker government	Mistillid og fungerende regering
-	A censured minister cannot remain in ordinary office	En minister, der er udtalt mistillid til, kan ikke fortsætte i sit ordinære embede
fact.folketing-expressed-no-confidence-in-the-minister	The Folketing expressed no confidence in the minister	Folketinget udtalte mistillid til ministeren
fact.minister-remains-in-ordinary-office	The minister remains in ordinary office	Ministeren fortsætter i sit ordinære embede
-	No confidence in the Prime Minister triggers resignation request or election	Mistillid til statsministeren kræver afskedsbegæring eller nyvalg
fact.folketing-expressed-no-confidence-in-the-prime-minister	The Folketing expressed no confidence in the Prime Minister	Folketinget udtalte mistillid til statsministeren
fact.prime-minister-requested-the-ministrys-dismissal	The Prime Minister requested the ministry's dismissal	Statsministeren begærede ministeriets afsked
fact.general-election-was-called	A general election was called	Der blev udskrevet folketingsvalg
-	Outgoing ministry continues pending replacement	Det afgående ministerium fungerer, indtil et nyt er udnævnt
fact.ministry-lost-a-confidence-vote	The ministry lost a confidence vote	Der er vedtaget et mistillidsvotum mod ministeriet
fact.ministry-requested-dismissal	The ministry requested dismissal	Ministeriet har begæret sin afsked
fact.new-ministry-has-been-appointed	A new ministry has been appointed	Et nyt ministerium er udnævnt
fact.outgoing-ministry-continues-in-a-caretaker-capacity	The outgoing ministry continues in a caretaker capacity	Det afgående ministerium fortsætter som fungerende ministerium
fact.act-is-necessary-to-keep-departmental-business-running	The act is necessary to keep departmental business running	Handlingen er nødvendig for embedsforretningernes uforstyrrede førelse
fact.caretaker-minister-performs-the-act	A caretaker minister performs the act	En fungerende minister foretager handlingen
-	Ministerial impeachment	Tiltale mod ministre ved Rigsretten
fact.king-or-folketing-may-impeach-a-minister-for-official-conduct	The King or Folketing may impeach a minister for official conduct	Kongen eller Folketinget kan tiltale en minister for embedsførelsen
fact.court-of-impeachment-hears-the-case	The Court of Impeachment hears the case	Rigsretten behandler sagen
fact.impeachment-case-concerns-a-ministers-official-conduct	An impeachment case concerns a minister's official conduct	En rigsretssag vedrører en ministers embedsførelse
-	Council of State	Statsrådet
fact.ministers-collectively-constitute-the-council-of-state	The ministers collectively constitute the Council of State	Ministrene udgør tilsammen statsrådet
fact.heir-sits-on-the-council-of-state	The heir sits on the Council of State	Tronfølgeren tager sæde i statsrådet
fact.heir-is-of-age	The heir is of age	Tronfølgeren er myndig
fact.king-presides-over-the-council-of-state	The King presides over the Council of State	Kongen fører forsædet i statsrådet
fact.section-8-interim-arrangement-applies	The section 8 interim arrangement applies	Den midlertidige ordning efter § 8 finder anvendelse
fact.council-of-state-governs-under-a-section-9-statute	The Council of State governs under a section 9 statute	Statsrådet fører regeringen i medfør af en lov efter § 9
-	Council of State deliberation	Forhandling i statsrådet
fact.matter-is-a-law	The matter is a law	Sagen vedrører en lov
fact.matter-is-an-important-government-measure	The matter is an important government measure	Sagen vedrører en vigtig regeringsforanstaltning
fact.council-of-state-deliberates-on-the-matter	The Council of State deliberates on the matter	Statsrådet forhandler sagen
-	Council of Ministers	Ministerrådet
fact.king-may-refer-the-matter-to-a-council-of-ministers	The King may refer the matter to a Council of Ministers	Kongen kan lade sagen forhandle i et ministerråd
fact.king-cannot-hold-a-council-of-state	The King cannot hold a Council of State	Kongen er forhindret i at holde statsråd
-	Council of Ministers composition and proceedings	Ministerrådets sammensætning og behandling af sagen
fact.matter-is-referred-to-a-council-of-ministers	The matter is referred to a Council of Ministers	Sagen er henvist til et ministerråd
fact.all-ministers-constitute-the-council	All ministers constitute the council	Samtlige ministre udgør ministerrådet
fact.prime-minister-presides	The Prime Minister presides	Statsministeren fører forsædet
fact.every-minister-records-a-vote	Every minister records a vote	Hver minister afgiver sit votum til protokollen
fact.council-decides-by-majority	The council decides by majority	Ministerrådet træffer beslutning ved stemmeflerhed
-	Handling the Council of Ministers' recommendation	Behandling af ministerrådets indstilling
fact.council-of-ministers-made-its-recommendation	The Council of Ministers made its recommendation	Ministerrådet afgav sin indstilling
fact.present-ministers-signed-the-minutes	The present ministers signed the minutes	De tilstedeværende ministre underskrev protokollen
fact.prime-minister-submitted-the-minutes-to-the-king	The Prime Minister submitted the minutes to the King	Statsministeren forelagde protokollen for kongen
fact.king-approved-the-recommendation-directly	The King approved the recommendation directly	Kongen tiltrådte indstillingen umiddelbart
fact.king-referred-it-to-the-council-of-state	The King referred it to the Council of State	Kongen henviste sagen til statsrådet
-	Foreign affairs	Udenrigsanliggender
fact.king-acts-for-the-realm-in-international-affairs	The King acts for the Realm in international affairs	Kongen handler på rigets vegne i mellemfolkelige anliggender
-	Folketing consent for specified international decisions	Krav om Folketingets samtykke til bestemte udenrigspolitiske beslutninger
fact.act-changes-the-realms-territory	The act changes the Realm's territory	Handlingen ændrer rigets område
fact.international-obligation-requires-folketing-participation	The international obligation requires Folketing participation	Den mellemfolkelige forpligtelse kræver Folketingets medvirken
fact.international-obligation-is-of-major-importance	The international obligation is of major importance	Den mellemfolkelige forpligtelse er af større betydning
fact.act-terminates-an-agreement-concluded-with-folketing-consent	The act terminates an agreement concluded with Folketing consent	Handlingen opsiger en overenskomst, der blev indgået med Folketingets samtykke
-	Consent for military force against a foreign state absent the constitutional defence exception	Samtykke til magtanvendelse mod en fremmed stat uden for forsvarsundtagelsen
fact.military-force-is-used-against-a-foreign-state	Military force is used against a foreign state	Der anvendes militære magtmidler mod en fremmed stat
fact.action-defends-the-realm-or-danish-forces-against-armed-attack	The action defends the Realm or Danish forces against armed attack	Handlingen forsvarer riget eller danske styrker mod et væbnet angreb
fact.measure-was-submitted-to-the-folketing-immediately	The measure was submitted to the Folketing immediately	Foranstaltningen blev straks forelagt Folketinget
fact.measure-was-taken-under-section-19-2	The measure was taken under section 19(2)	Foranstaltningen blev truffet efter § 19, stk. 2
fact.folketing-was-convened-without-delay	The Folketing was convened without delay	Folketinget blev indkaldt uden ophold
fact.folketing-was-not-in-session	The Folketing was not in session	Folketinget var ikke samlet
fact.folketing-elects-a-foreign-policy-committee-from-its-own-members	The Folketing elects a Foreign Policy Committee from its own members	Folketinget vælger medlemmerne af Det Udenrigspolitiske Nævn blandt sine egne medlemmer
fact.government-consulted-the-foreign-policy-committee-before-deciding	The Government consulted the Foreign Policy Committee before deciding	Regeringen rådførte sig med Det Udenrigspolitiske Nævn før beslutningen
fact.decision-has-major-foreign-policy-significance	The decision has major foreign policy significance	Beslutningen har større udenrigspolitisk rækkevidde
fact.statute-further-regulates-the-foreign-policy-committee	A statute further regulates the Foreign Policy Committee	En lov fastsætter nærmere regler om Det Udenrigspolitiske Nævn
-	Transfer of constitutional powers	Overladelse af grundlovsbeføjelser
-	Conditions for transferring constitutional powers	Betingelser for overladelse af grundlovsbeføjelser
fact.constitutional-powers-of-the-realm-are-transferred	Constitutional powers of the Realm are transferred	Beføjelser, som efter grundloven tilkommer rigets myndigheder, overlades
fact.transfer-is-made-by-statute	The transfer is made by statute	Overladelsen sker ved lov
fact.transfer-has-a-specified-scope	The transfer has a specified scope	Omfanget af overladelsen er nærmere bestemt
fact.recipient-is-an-international-authority-created-by-mutual-agreement-with-other-states	The recipient is an international authority created by mutual agreement with other states	Modtageren er en mellemfolkelig myndighed oprettet ved gensidig overenskomst med andre stater
fact.authority-promotes-international-legal-order-and-cooperation	The authority promotes international legal order and cooperation	Myndigheden fremmer mellemfolkelig retsorden og samarbejde
-	Five-sixths approval or eligible referendum route	Fem sjettedele af medlemmerne eller adgang til folkeafstemning
fact.transfer-bill-is-treated-as-passed	A transfer bill is treated as passed	Forslaget om overladelse anses for vedtaget
fact.at-least-five-sixths-of-folketing-members-voted-in-favour	At least five-sixths of Folketing members voted in favour	Mindst fem sjettedele af folketingsmedlemmerne stemte for
fact.bill-met-the-ordinary-parliamentary-majority	The bill met the ordinary parliamentary majority	Forslaget opnåede det flertal, der kræves for almindelige lovforslag
fact.government-maintained-the-bill	The Government maintained the bill	Regeringen opretholdt forslaget
fact.referendum-under-section-42-rules-did-not-reject-the-bill	The referendum under section 42 rules did not reject the bill	Forslaget blev ikke forkastet ved folkeafstemningen efter reglerne i § 42
-	Submit the maintained bill to a referendum when only the ordinary majority was reached	Et opretholdt forslag med alene almindeligt flertal forelægges vælgerne
fact.bill-was-submitted-to-the-electorate-under-section-42-rules	The bill was submitted to the electorate under section 42 rules	Forslaget blev forelagt vælgerne efter reglerne i § 42
-	Royal initiative	Kongens forslagsret
fact.king-may-cause-bills-and-other-proposals-to-be-introduced-in-the-folketing	The King may cause bills and other proposals to be introduced in the Folketing	Kongen kan lade forslag til love og andre beslutninger fremsætte for Folketinget
-	Assent and promulgation	Stadfæstelse og kundgørelse
-	Section 22 conditions for a bill to acquire force of law	Betingelserne i § 22 for, at et lovforslag får lovskraft
fact.bill-acquired-force-as-a-law	The bill acquired force as a law	Lovforslaget fik lovskraft
fact.folketing-finally-passed-the-bill	The Folketing finally passed the bill	Folketinget vedtog lovforslaget endeligt
fact.royal-assent-was-given-within-30-days-of-final-passage	Royal assent was given within 30 days of final passage	Kongelig stadfæstelse skete senest 30 dage efter den endelige vedtagelse
-	Promulgation and execution of a law	Kundgørelse og fuldbyrdelse af en lov
fact.king-ordered-promulgation	The King ordered promulgation	Kongen befalede lovens kundgørelse
fact.king-provides-for-execution	The King provides for execution	Kongen sørger for lovens fuldbyrdelse
-	Provisional laws	Foreløbige love
-	Prerequisites for a provisional law	Forudsætninger for en foreløbig lov
fact.king-issued-a-provisional-law	The King issued a provisional law	Kongen udstedte en foreløbig lov
fact.case-is-particularly-urgent	The case is particularly urgent	Sagen er særdeles påtrængende
fact.folketing-cannot-assemble	The Folketing cannot assemble	Folketinget kan ikke samles
fact.law-is-consistent-with-the-constitutional-act	The law is consistent with the Constitutional Act	Loven strider ikke mod grundloven
fact.provisional-law-was-immediately-submitted-for-approval-or-rejection	The provisional law was immediately submitted for approval or rejection	Den foreløbige lov blev straks forelagt til godkendelse eller forkastelse
fact.folketing-reconvened	The Folketing reconvened	Folketinget trådte sammen igen
-	Pardons and amnesty	Benådning og amnesti
fact.king-may-pardon-and-grant-amnesty	The King may pardon and grant amnesty	Kongen kan benåde og give amnesti
fact.folketing-consented-to-the-pardon	The Folketing consented to the pardon	Folketinget gav samtykke til benådningen
fact.king-pardoned-a-minister-for-a-sentence-imposed-by-the-court-of-impeachment	The King pardoned a minister for a sentence imposed by the Court of Impeachment	Kongen benådede en minister for en straf idømt af Rigsretten
-	Royal grants and exemptions	Kongelige bevillinger og undtagelser
-	Legal basis for a royal grant or exemption	Hjemmel til en kongelig bevilling eller undtagelse
fact.king-grants-an-exemption-or-concession-directly-or-through-the-competent-authority	The King grants an exemption or concession directly or through the competent authority	Kongen meddeler en bevilling eller undtagelse direkte eller gennem den kompetente myndighed
fact.it-remains-in-use-under-pre-5-june-1849-rules	It remains in use under pre-5 June 1849 rules	Bevillingen eller undtagelsen er fortsat i brug i medfør af reglerne fra før 5. juni 1849
fact.statute-since-5-june-1849-authorizes-it	A statute since 5 June 1849 authorizes it	Bevillingen eller undtagelsen har hjemmel i en lov udstedt siden 5. juni 1849
-	Coinage	Møntslagning
fact.king-may-cause-coin-to-be-minted-in-accordance-with-statute	The King may cause coin to be minted in accordance with statute	Kongen kan lade slå mønt i henhold til loven
fact.minting-is-authorized-by-statute	The minting is authorized by statute	Møntslagningen har hjemmel i lov
fact.king-causes-coin-to-be-minted	The King causes coin to be minted	Kongen lader slå mønt
-	Civil servants	Tjenestemænd
fact.statute-regulates-appointment-of-civil-servants	A statute regulates appointment of civil servants	En lov regulerer ansættelse af tjenestemænd
fact.person-has-danish-nationality	The person has Danish nationality	Personen har dansk indfødsret
fact.person-is-appointed-as-a-civil-servant	The person is appointed as a civil servant	Personen ansættes som tjenestemand
fact.appointee-solemnly-promised-to-uphold-the-constitutional-act	The appointee solemnly promised to uphold the Constitutional Act	Den udnævnte afgav højtidelig forsikring om at ville holde grundloven
fact.king-appointed-the-civil-servant	The King appointed the civil servant	Kongen udnævnte tjenestemanden
fact.statute-regulates-dismissal-transfer-and-retirement-subject-to-section-64	A statute regulates dismissal, transfer and retirement subject to section 64	En lov regulerer afskedigelse, forflyttelse og pensionering med forbehold for § 64
-	Safeguards for involuntary transfer of a royal appointee	Vilkår ved forflyttelse uden samtykke af en kongeligt udnævnt tjenestemand
fact.civil-servant-was-appointed-by-the-king	The civil servant was appointed by the King	Tjenestemanden blev udnævnt af kongen
fact.civil-servant-was-transferred-without-consent	The civil servant was transferred without consent	Tjenestemanden blev forflyttet uden samtykke
fact.transfer-does-not-reduce-earnings-attached-to-the-position	The transfer does not reduce earnings attached to the position	Forflyttelsen medfører ikke tab af indtægt knyttet til stillingen
fact.civil-servant-could-choose-transfer-or-dismissal-with-a-pension-under-ordinary-rules	The civil servant could choose transfer or dismissal with a pension under ordinary rules	Tjenestemanden kunne vælge mellem forflyttelse og afsked med pension efter de almindelige regler
-	Folketing composition	Folketingets sammensætning
fact.folketing-is-a-single-chamber	The Folketing is a single chamber	Folketinget består af ét kammer
fact.folketing-has-at-most-179-members	The Folketing has at most 179 members	Folketinget har højst 179 medlemmer
fact.exactly-two-members-are-elected-in-the-faroe-islands-and-exactly-two-in-greenland	Exactly two members are elected in the Faroe Islands and exactly two in Greenland	Der vælges præcis to medlemmer på Færøerne og præcis to i Grønland
-	Voting eligibility and voting age	Valgret og valgretsalder
-	Ordinary qualifications trigger voting entitlement	De almindelige betingelser giver valgret
fact.person-is-permanently-resident-in-the-realm	The person is permanently resident in the Realm	Personen har fast bopæl i riget
fact.person-has-reached-the-applicable-voting-age	The person has reached the applicable voting age	Personen har nået den gældende valgretsalder
fact.person-is-under-the-disqualifying-form-of-guardianship	The person is under the disqualifying form of guardianship	Personen er under den form for værgemål, der udelukker valgret
fact.statutory-disqualification-applies	A statutory disqualification applies	En lovbestemt udelukkelsesgrund finder anvendelse
fact.person-is-entitled-to-vote-in-folketing-elections	The person is entitled to vote in Folketing elections	Personen har valgret til Folketinget
-	Folketing voting entitlement requires the qualifications in section 29(1)	Valgret til Folketinget kræver, at betingelserne i § 29, stk. 1, er opfyldt
fact.statute-determines-the-extent-of-any-loss-of-voting-rights-for-punishment-or-statutory-poor-relief	A statute determines the extent of any loss of voting rights for punishment or statutory poor relief	En lov fastsætter, i hvilket omfang straf eller lovbestemt fattighjælp medfører tab af valgret
fact.initial-voting-age-was-set-by-the-vote-held-under-the-25-march-1953-act	The initial voting age was set by the vote held under the 25 March 1953 Act	Den oprindelige valgretsalder blev fastsat ved afstemningen efter lov af 25. marts 1953
fact.statute-may-change-the-voting-age	A statute may change the voting age	Valgretsalderen kan ændres ved lov
fact.referendum-applying-section-42-5-was-held-and-did-not-reject-the-voting-age-provision	A referendum applying section 42(5) was held and did not reject the voting-age provision	Der blev holdt folkeafstemning efter § 42, stk. 5, uden at bestemmelsen om valgretsalder bortfaldt
fact.royal-assent-was-given-to-a-voting-age-change-passed-by-the-folketing	Royal assent was given to a voting-age change passed by the Folketing	En af Folketinget vedtaget ændring af valgretsalderen blev kongeligt stadfæstet
-	Eligibility for election	Valgbarhed
-	Folketing voters are eligible subject to the disqualifying conviction clause	Personer med valgret er valgbare med forbehold for en straf, der gør dem uværdige
fact.conviction-makes-the-person-publicly-regarded-as-unworthy-of-membership	A conviction makes the person publicly regarded as unworthy of membership	Personen er straffet for en handling, der i almindeligt omdømme gør personen uværdig til medlemskab
fact.person-is-eligible-for-election-to-the-folketing	The person is eligible for election to the Folketing	Personen er valgbar til Folketinget
-	The disqualifying conviction precludes eligibility	En straf, der gør personen uværdig, udelukker valgbarhed
fact.civil-servant-may-accept-election-without-government-consent	The civil servant may accept election without Government consent	Tjenestemanden kan modtage valget uden regeringens tilladelse
fact.civil-servant-was-elected-to-the-folketing	A civil servant was elected to the Folketing	En tjenestemand blev valgt til Folketinget
-	Election system	Valgsystem
fact.folketing-elections-are-general-direct-and-secret	Folketing elections are general, direct and secret	Folketingsvalg er almindelige, direkte og hemmelige
fact.electoral-law-sets-voting-and-representation-rules-including-the-use-of-single-member-districts-with-proportional-representation	Electoral law sets voting and representation rules, including the use of single-member districts with proportional representation	Valgloven fastsætter regler om stemmeafgivelse og repræsentation, herunder forholdstalsvalg med eller uden enkeltmandskredse
fact.geographical-allocation-considers-population-electorate-and-population-density	Geographical allocation considers population, electorate and population density	Den stedlige mandatfordeling tager hensyn til indbyggertal, vælgertal og befolkningstæthed
fact.electoral-law-regulates-substitutes-their-admission-and-any-new-poll	Electoral law regulates substitutes, their admission and any new poll	Valgloven regulerer stedfortrædere, deres indtræden og eventuelt omvalg
fact.statute-may-set-special-rules-for-greenlands-representation	A statute may set special rules for Greenland's representation	Der kan ved lov fastsættes særlige regler om Grønlands repræsentation
-	Terms, elections and mandates	Valgperiode, valg og mandater
fact.normal-folketing-term-is-four-years	The normal Folketing term is four years	Den normale valgperiode for Folketinget er fire år
fact.king-may-call-an-election-before-the-term-expires-subject-to-the-new-ministry-condition	The King may call an election before the term expires subject to the new-ministry condition	Kongen kan udskrive valg før valgperiodens udløb med forbehold for betingelsen ved et nyt ministerium
fact.prime-minister-appeared-before-the-folketing-before-the-election-was-called	The Prime Minister appeared before the Folketing before the election was called	Statsministeren fremstillede sig for Folketinget, før valget blev udskrevet
fact.election-was-called-after-appointment-of-a-new-ministry	An election was called after appointment of a new ministry	Der blev udskrevet valg efter udnævnelse af et nyt ministerium
fact.prime-minister-arranges-for-a-general-election-before-the-term-expires	The Prime Minister arranges for a general election before the term expires	Statsministeren foranlediger, at nyvalg afholdes, inden valgperioden udløber
fact.new-election-has-taken-place	The new election has taken place	Nyvalget har fundet sted
fact.existing-mandates-terminate-because-of-a-new-election	Existing mandates terminate because of a new election	De bestående mandater ophører som følge af nyvalg
fact.special-rules-on-commencement-and-expiry-of-faroese-and-greenlandic-mandates-may-be-made-by-statute	Special rules on commencement and expiry of Faroese and Greenlandic mandates may be made by statute	Der kan ved lov fastsættes særlige regler om færøske og grønlandske mandaters ikrafttræden og ophør
fact.members-mandate-has-ended	The member's mandate has ended	Medlemmets mandat er bortfaldet
fact.member-lost-eligibility	The member lost eligibility	Medlemmet mistede sin valgbarhed
fact.new-member-solemnly-promised-to-uphold-the-constitutional-act	The new member solemnly promised to uphold the Constitutional Act	Det nye medlem afgav højtidelig forsikring om at ville holde grundloven
fact.new-members-election-was-approved	A new member's election was approved	Det nye medlems valg blev godkendt
-	Mandate adjudication	Prøvelse af mandater
fact.folketing-itself-decides-the-validity-of-elections-of-its-members-and-loss-of-eligibility	The Folketing itself decides the validity of elections of its members and loss of eligibility	Folketinget afgør selv gyldigheden af medlemmernes valg og spørgsmål om tab af valgbarhed
-	Inviolability of the Folketing	Folketingets ukrænkelighed
fact.folketing-is-inviolable	The Folketing is inviolable	Folketinget er ukrænkeligt
-	High treason classification	Kvalifikation som højforræderi
fact.person-attacks-the-folketings-security-or-freedom	The person attacks the Folketing's security or freedom	Personen antaster Folketingets sikkerhed eller frihed
fact.person-issues-or-follows-an-order-aimed-at-its-security-or-freedom	The person issues or follows an order aimed at its security or freedom	Personen udsteder eller adlyder en befaling rettet mod Folketingets sikkerhed eller frihed
fact.conduct-constitutes-high-treason	The conduct constitutes high treason	Handlingen udgør højforræderi
-	First sitting after an election	Første møde efter valg
-	Default first sitting of a newly elected Folketing	Det nyvalgte Folketings første møde efter hovedreglen
fact.folketing-has-been-newly-elected	The Folketing has been newly elected	Folketinget er nyvalgt
fact.king-convened-it-earlier	The King convened it earlier	Kongen indkaldte Folketinget tidligere
fact.folketing-meets-at-noon-on-the-twelfth-weekday-after-election-day	The Folketing meets at noon on the twelfth weekday after election day	Folketinget mødes klokken 12 den tolvte søgnedag efter valgdagen
fact.folketing-immediately-elects-its-speaker-and-deputy-speakers-and-constitutes-itself	The Folketing immediately elects its Speaker and Deputy Speakers and constitutes itself	Folketinget vælger straks formand og næstformænd og konstituerer sig
fact.mandates-have-been-scrutinized	The mandates have been scrutinized	Mandaterne er prøvet
-	Parliamentary year	Folketingsåret
fact.parliamentary-year-runs-from-the-first-tuesday-in-october-to-the-corresponding-tuesday-the-next-year	The parliamentary year runs from the first Tuesday in October to the corresponding Tuesday the next year	Folketingsåret løber fra første tirsdag i oktober til den tilsvarende tirsdag året efter
fact.members-meet-at-noon-and-constitute-the-folketing-anew	Members meet at noon and constitute the Folketing anew	Medlemmerne mødes klokken 12, og Folketinget konstituerer sig på ny
fact.it-is-the-first-day-of-the-parliamentary-year	It is the first day of the parliamentary year	Det er folketingsårets første dag
-	Meeting venue	Mødested
fact.folketing-meets	The Folketing meets	Folketinget mødes
fact.folketing-meets-at-the-seat-of-government	The Folketing meets at the seat of Government	Folketinget mødes, hvor regeringen har sit sæde
fact.circumstances-are-extraordinary	Circumstances are extraordinary	Der foreligger overordentlige omstændigheder
fact.folketing-meets-elsewhere-in-the-realm	The Folketing meets elsewhere in the Realm	Folketinget mødes et andet sted i riget
-	Opening statement and debate	Åbningsredegørelse og debat
fact.prime-minister-reports-on-the-realm-and-measures-contemplated-by-the-government	The Prime Minister reports on the Realm and measures contemplated by the Government	Statsministeren redegør for rigets stilling og regeringens påtænkte foranstaltninger
fact.this-is-the-first-sitting-of-the-parliamentary-year	This is the first sitting of the parliamentary year	Det er folketingsårets første møde
fact.there-is-a-general-debate-on-the-opening-statement	There is a general debate on the opening statement	Der holdes en almindelig forhandling om åbningsredegørelsen
fact.prime-minister-made-the-opening-statement	The Prime Minister made the opening statement	Statsministeren afgav åbningsredegørelsen
-	Convening sittings	Indkaldelse til møde
fact.speaker-states-the-agenda	The Speaker states the agenda	Folketingets formand angiver dagsordenen
fact.speaker-convened-a-sitting	The Speaker convened a sitting	Folketingets formand indkaldte til møde
-	The Speaker must convene after a qualifying request	Formanden skal indkalde, når en begæring opfylder betingelserne
fact.request-is-in-writing	The request is in writing	Begæringen er skriftlig
fact.request-states-the-agenda	The request states the agenda	Begæringen angiver dagsordenen
fact.prime-minister-made-the-request	The Prime Minister made the request	Statsministeren fremsatte begæringen
fact.at-least-two-fifths-of-folketing-members-made-the-request	At least two-fifths of Folketing members made the request	Mindst to femtedele af folketingsmedlemmerne fremsatte begæringen
-	Ministers' access to the Folketing	Ministrenes adgang til Folketinget
fact.ministers-have-access-to-sittings-and-may-seek-the-floor-during-debates-subject-to-standing-orders	Ministers have access to sittings and may seek the floor during debates subject to standing orders	Ministre har adgang til møderne og kan begære ordet under forhandlingen efter forretningsordenen
fact.minister-is-a-folketing-member	The minister is a Folketing member	Ministeren er medlem af Folketinget
fact.minister-voted-in-the-folketing	The minister voted in the Folketing	Ministeren stemte i Folketinget
-	Bills, readings and lapse	Forslag, behandlinger og bortfald
fact.every-folketing-member-may-introduce-bills-and-other-proposals	Every Folketing member may introduce bills and other proposals	Ethvert folketingsmedlem kan fremsætte lovforslag og andre forslag
fact.bill-has-had-three-readings-in-the-folketing	The bill has had three readings in the Folketing	Lovforslaget har været behandlet tre gange i Folketinget
fact.bill-was-finally-passed	The bill was finally passed	Lovforslaget blev endeligt vedtaget
-	Delay of the third reading on a qualifying request	Udsættelse af tredje behandling efter en begæring, der opfylder betingelserne
fact.request-was-made-to-the-speaker	The request was made to the Speaker	Begæringen blev fremsat over for Folketingets formand
fact.request-was-written-and-signed-by-the-participating-members	The request was written and signed by the participating members	Begæringen var skriftlig og underskrevet af de deltagende medlemmer
fact.at-least-two-fifths-of-folketing-members-requested-delay	At least two-fifths of Folketing members requested delay	Mindst to femtedele af folketingsmedlemmerne begærede udsættelse
fact.section-41-3-exception-applies	A section 41(3) exception applies	En undtagelse i § 41, stk. 3, finder anvendelse
fact.third-reading-is-no-earlier-than-twelve-weekdays-after-passage-at-second-reading	The third reading is no earlier than twelve weekdays after passage at second reading	Tredje behandling finder tidligst sted tolv søgnedage efter vedtagelsen ved anden behandling
-	Unpassed proposals lapse at election or year end	Uvedtagne forslag bortfalder ved nyvalg eller folketingsårets udgang
fact.general-election-took-place	A general election took place	Der er afholdt nyvalg til Folketinget
fact.parliamentary-year-ended	The parliamentary year ended	Folketingsåret er udløbet
fact.proposal-had-already-been-finally-passed	The proposal had already been finally passed	Forslaget var allerede endeligt vedtaget
fact.proposal-lapsed	The proposal lapsed	Forslaget bortfaldt
-	Referendum on a parliamentary bill	Folkeafstemning om et lovforslag
-	Qualifying referendum request to the Speaker	Begæring om folkeafstemning til formanden, der opfylder betingelserne
fact.ordinary-referendum-request-is-treated-as-valid	An ordinary referendum request is treated as valid	En almindelig begæring om folkeafstemning anses for gyldig
fact.bill-is-eligible-for-a-section-42-referendum	The bill is eligible for a section 42 referendum	Lovforslaget kan undergives folkeafstemning efter § 42
fact.at-least-one-third-of-folketing-members-requested-the-referendum	At least one-third of Folketing members requested the referendum	Mindst en tredjedel af folketingsmedlemmerne begærede folkeafstemning
fact.request-was-made-to-the-speaker-within-three-weekdays-of-final-passage	The request was made to the Speaker within three weekdays of final passage	Begæringen blev fremsat over for formanden senest tre søgnedage efter den endelige vedtagelse
fact.request-was-written-and-signed-by-those-members	The request was written and signed by those members	Begæringen var skriftlig og underskrevet af de pågældende medlemmer
-	Ordinary assent waits for request deadline and any requested referendum	Almindelig stadfæstelse afventer begæringsfristens udløb og en eventuel begæret afstemning
fact.royal-assent-was-given	Royal assent was given	Der blev givet kongelig stadfæstelse
fact.section-42-7-urgent-assent-conditions-are-met	The section 42(7) urgent assent conditions are met	Betingelserne for straksstadfæstelse i § 42, stk. 7, er opfyldt
fact.request-deadline-has-expired	The request deadline has expired	Fristen for at fremsætte begæring er udløbet
fact.no-valid-referendum-request-was-made	No valid referendum request was made	Der blev ikke fremsat en gyldig begæring om folkeafstemning
fact.requested-referendum-has-taken-place	The requested referendum has taken place	Den begærede folkeafstemning har fundet sted
fact.folketing-may-withdraw-the-bill-within-five-weekdays-of-final-passage	The Folketing may withdraw the bill within five weekdays of final passage	Folketinget kan beslutte, at forslaget skal bortfalde, inden for fem søgnedage fra den endelige vedtagelse
fact.valid-referendum-request-was-made	A valid referendum request was made	Der blev fremsat en gyldig begæring om folkeafstemning
-	Notice, publication and timing of a requested referendum	Meddelelse, bekendtgørelse og tidspunkt for en begæret folkeafstemning
fact.bill-was-withdrawn-under-section-42-3	The bill was withdrawn under section 42(3)	Forslaget blev trukket tilbage efter § 42, stk. 3
fact.prime-minister-was-promptly-notified	The Prime Minister was promptly notified	Statsministeren blev snarest underrettet
fact.prime-minister-published-the-bill-with-notice-of-the-referendum	The Prime Minister published the bill with notice of the referendum	Statsministeren bekendtgjorde forslaget og meddelte, at der ville blive holdt folkeafstemning
fact.referendum-was-held-12-to-18-weekdays-after-publication	The referendum was held 12 to 18 weekdays after publication	Afstemningen blev holdt mellem tolv og atten søgnedage efter bekendtgørelsen
-	Rejection of the bill in the referendum	Forkastelse af forslaget ved folkeafstemningen
fact.section-42-referendum-on-the-bill-was-held	A section 42 referendum on the bill was held	Der blev holdt folkeafstemning om forslaget efter § 42
fact.majority-of-participants-voted-against	A majority of participants voted against	Et flertal af afstemningens deltagere stemte imod
fact.at-least-30-percent-of-all-eligible-voters-voted-against	At least 30 percent of all eligible voters voted against	Mindst 30 procent af samtlige stemmeberettigede stemte imod
fact.bill-was-rejected-at-the-referendum	The bill was rejected at the referendum	Forslaget blev forkastet ved folkeafstemningen
-	Necessary vote thresholds for rejection	Nødvendige stemmekrav for forkastelse
-	Excluded bill types cannot go to an ordinary section 42 referendum	Undtagne lovforslag kan ikke undergives almindelig folkeafstemning efter § 42
fact.bill-was-submitted-to-an-ordinary-section-42-referendum	The bill was submitted to an ordinary section 42 referendum	Forslaget blev undergivet almindelig folkeafstemning efter § 42
fact.bill-is-excluded-under-section-42-6	The bill is excluded under section 42(6)	Forslaget er undtaget efter § 42, stk. 6
fact.constitutional-amendment-follows-section-88	The constitutional amendment follows section 88	Grundlovsændringen følger § 88
fact.bill-is-a-constitutional-amendment	The bill is a constitutional amendment	Forslaget er en grundlovsændring
-	Prerequisites for immediate assent to a referendum-eligible bill	Betingelser for straksstadfæstelse af et forslag, der kan undergives folkeafstemning
fact.immediate-royal-assent-was-given-on-the-urgent-route	Immediate royal assent was given on the urgent route	Forslaget blev straks kongeligt stadfæstet efter hastebestemmelsen
fact.bill-contains-an-immediate-assent-clause	The bill contains an immediate assent clause	Forslaget indeholder en bestemmelse om straksstadfæstelse
fact.referendum-is-held-under-the-section-42-rules	A referendum is held under the section 42 rules	Der afholdes folkeafstemning efter reglerne i § 42
-	Rejection of a law assented to under the urgent procedure	Forkastelse af en lov, der blev stadfæstet straks
fact.law-assented-to-under-section-42-7-was-rejected-at-referendum	A law assented to under section 42(7) was rejected at referendum	En lov stadfæstet efter § 42, stk. 7, blev forkastet ved folkeafstemningen
fact.prime-minister-announced-rejection-without-undue-delay-and-within-14-days-of-the-vote	The Prime Minister announced rejection without undue delay and within 14 days of the vote	Statsministeren bekendtgjorde forkastelsen uden unødigt ophold og senest 14 dage efter afstemningen
fact.law-ceased-to-have-effect-on-the-publication-date	The law ceased to have effect on the publication date	Loven bortfaldt fra bekendtgørelsesdagen
fact.statute-regulates-referendums-including-their-geographic-extent-in-the-faroe-islands-and-greenland	A statute regulates referendums, including their geographic extent in the Faroe Islands and Greenland	En lov regulerer folkeafstemninger, herunder deres omfang på Færøerne og i Grønland
-	Taxation, conscription and state loans	Skat, udskrivning af mandskab og statslån
-	Statutory authority for specified fiscal and conscription measures	Lovhjemmel for de nævnte skatte-, låne- og udskrivningsforanstaltninger
fact.tax-was-imposed-changed-or-abolished	A tax was imposed, changed or abolished	En skat blev pålagt, ændret eller ophævet
fact.personnel-were-conscripted	Personnel were conscripted	Mandskab blev udskrevet
fact.state-loan-was-raised	A state loan was raised	Der blev optaget et statslån
fact.statute-authorizes-the-measure	A statute authorizes the measure	Foranstaltningen har hjemmel i lov
-	Naturalization and real property	Indfødsret og fast ejendom
fact.danish-nationality-was-granted-to-the-foreign-national-by-statute	Danish nationality was granted to the foreign national by statute	Udlændingen fik dansk indfødsret ved lov
fact.foreign-national-was-naturalized	The foreign national was naturalized	Udlændingen fik dansk indfødsret
fact.statute-regulates-foreign-nationals-access-to-ownership-of-real-property	A statute regulates foreign nationals' access to ownership of real property	En lov regulerer udlændinges adgang til at eje fast ejendom
-	Finance Bill and provisional appropriations	Finanslov og midlertidige bevillinger
fact.finance-bill-is-introduced-at-least-four-months-before-the-financial-year-begins	The Finance Bill is introduced at least four months before the financial year begins	Finanslovforslaget fremsættes senest fire måneder før finansårets begyndelse
fact.provisional-appropriations-bill-was-introduced	A provisional appropriations bill was introduced	Et forslag til midlertidig bevillingslov blev fremsat
fact.passage-of-the-finance-bill-is-not-expected-by-the-start-of-the-financial-year	Passage of the Finance Bill is not expected by the start of the financial year	Finanslovforslaget forventes ikke færdigbehandlet ved finansårets begyndelse
-	Authority to collect tax or spend	Hjemmel til skatteopkrævning og afholdelse af udgifter
-	Parliamentary appropriation prerequisite to collecting tax	Krav om Folketingets vedtagelse før skatteopkrævning
fact.tax-was-collected	Tax was collected	Der blev opkrævet skat
fact.folketing-passed-the-finance-bill	The Folketing passed the Finance Bill	Folketinget vedtog finansloven
fact.folketing-passed-a-provisional-appropriations-bill	The Folketing passed a provisional appropriations bill	Folketinget vedtog en midlertidig bevillingslov
-	Parliamentary appropriation prerequisite to public spending	Krav om bevillingshjemmel før afholdelse af offentlige udgifter
fact.public-expense-was-incurred	A public expense was incurred	Der er afholdt en offentlig udgift
fact.finance-act-passed-by-the-folketing-authorizes-the-expense	A Finance Act passed by the Folketing authorizes the expense	Udgiften har hjemmel i en finanslov vedtaget af Folketinget
fact.supplementary-appropriations-act-passed-by-the-folketing-authorizes-the-expense	A supplementary appropriations act passed by the Folketing authorizes the expense	Udgiften har hjemmel i en tillægsbevillingslov vedtaget af Folketinget
fact.provisional-appropriations-act-passed-by-the-folketing-authorizes-the-expense	A provisional appropriations act passed by the Folketing authorizes the expense	Udgiften har hjemmel i en midlertidig bevillingslov vedtaget af Folketinget
-	State accounts and auditors	Statsregnskab og revisorer
fact.state-accounts-are-submitted-within-six-months-after-the-financial-year-ends	State accounts are submitted within six months after the financial year ends	Statsregnskabet forelægges senest seks måneder efter finansårets udløb
fact.folketing-elects-the-auditors	The Folketing elects the auditors	Folketinget vælger revisorerne
fact.auditors-review-annual-accounts-for-complete-revenue-reporting-and-legal-authority-for-expenditure	Auditors review annual accounts for complete revenue reporting and legal authority for expenditure	Revisorerne kontrollerer, at alle indtægter er medtaget, og at udgifterne har bevillingshjemmel
fact.auditors-may-request-necessary-information-and-documents	Auditors may request necessary information and documents	Revisorerne kan kræve de nødvendige oplysninger og dokumenter
fact.statute-regulates-the-auditors-number-and-functions	A statute regulates the auditors' number and functions	En lov regulerer revisorernes antal og arbejde
fact.state-accounts-and-auditors-remarks-are-submitted-to-the-folketing-for-decision	State accounts and auditors' remarks are submitted to the Folketing for decision	Statsregnskabet og revisorernes bemærkninger forelægges Folketinget til beslutning
-	Standing orders	Forretningsorden
fact.folketing-sets-its-standing-orders	The Folketing sets its standing orders	Folketinget fastsætter sin egen forretningsorden
fact.standing-orders-set-detailed-rules-for-procedure-and-maintaining-order	The standing orders set detailed rules for procedure and maintaining order	Forretningsordenen fastsætter nærmere regler om forretningsgang og opretholdelse af orden
-	Public sittings	Offentlige møder
fact.folketing-sittings-are-public-by-default	Folketing sittings are public by default	Folketingets møder er som udgangspunkt offentlige
-	Clearing a sitting is requested by an authorized person or group	En person eller gruppe med den fornødne adgang begærer mødet ryddet
fact.visitors-were-ordered-to-leave	Visitors were ordered to leave	Tilhørerne blev bedt om at forlade mødet
fact.speaker-requested-it	The Speaker requested it	Folketingets formand fremsatte begæringen
fact.minister-requested-it	A minister requested it	En minister fremsatte begæringen
fact.requisite-members-under-standing-orders-requested-it	The requisite members under standing orders requested it	Det nødvendige antal medlemmer efter forretningsordenen fremsatte begæringen
fact.folketing-decided-without-debate-whether-to-hear-the-matter-in-public-or-in-closed-session	The Folketing decided without debate whether to hear the matter in public or in closed session	Folketinget afgjorde uden forhandling, om sagen skulle behandles for åbne eller lukkede døre
fact.sitting-was-cleared-under-section-49	The sitting was cleared under section 49	Mødet blev ryddet efter § 49
-	Quorum	Beslutningsdygtighed
fact.more-than-half-of-all-members-were-present-and-participated-in-the-vote	More than half of all members were present and participated in the vote	Over halvdelen af samtlige medlemmer var til stede og deltog i afstemningen
fact.folketing-took-a-decision	The Folketing took a decision	Folketinget traf en beslutning
-	Committees of inquiry	Undersøgelseskommissioner
fact.folketing-may-establish-committees-of-its-members-to-investigate-matters-of-public-importance	The Folketing may establish committees of its members to investigate matters of public importance	Folketinget kan nedsætte kommissioner af egne medlemmer til at undersøge almenvigtige sager
fact.committee-may-require-oral-or-written-information-from-private-persons-and-public-authorities	A committee may require oral or written information from private persons and public authorities	En kommission kan kræve mundtlige eller skriftlige oplysninger fra private og offentlige myndigheder
-	Proportional appointments	Valg efter forholdstal
fact.folketing-selected-the-appointees-proportionally	The Folketing selected the appointees proportionally	Folketinget valgte de pågældende efter forholdstal
fact.folketing-elected-members-to-committees-or-offices	The Folketing elected members to committees or offices	Folketinget valgte medlemmer til kommissioner eller hverv
-	Debate and ministerial explanations	Forhandling og ministerforklaringer
fact.member-may-raise-a-public-matter-for-debate-and-ask-ministers-for-an-explanation	The member may raise a public matter for debate and ask ministers for an explanation	Medlemmet kan bringe et offentligt anliggende til forhandling og bede ministrene om en forklaring
fact.folketing-consented-to-the-member-raising-the-matter	The Folketing consented to the member raising the matter	Folketinget samtykkede i, at medlemmet rejste sagen
-	Petitions	Andragender
fact.member-of-the-folketing-submitted-the-petition	A member of the Folketing submitted the petition	Et folketingsmedlem overgav andragendet
fact.petition-was-submitted-to-the-folketing	A petition was submitted to the Folketing	Et andragende blev overgivet til Folketinget
-	Parliamentary ombudsman	Folketingets ombudsmand
fact.statute-provides-for-the-folketing-to-elect-one-or-two-people-outside-its-membership-to-supervise-civil-and-military-administration	A statute provides for the Folketing to elect one or two people outside its membership to supervise civil and military administration	En lov fastsætter, at Folketinget vælger én eller to personer uden for Folketinget til at føre tilsyn med civil og militær forvaltning
-	Members' independent mandate	Medlemmernes frie mandat
fact.folketing-members-are-bound-by-their-convictions-and-are-free-from-binding-voter-instructions	Folketing members are bound by their convictions and are free from binding voter instructions	Folketingsmedlemmer er bundet af deres overbevisning og er ikke underlagt bindende instrukser fra vælgerne
-	Parliamentary immunity	Parlamentarisk immunitet
-	Consent or flagrante delicto is required for prosecution or detention	Tiltale eller fængsling kræver samtykke, medmindre medlemmet gribes på fersk gerning
fact.folketing-member-was-prosecuted-or-detained	A Folketing member was prosecuted or detained	Et folketingsmedlem blev tiltalt eller fængslet
fact.member-was-caught-in-the-act	The member was caught in the act	Medlemmet blev grebet på fersk gerning
fact.member-was-held-to-account-outside-the-folketing-for-statements-made-within-it	A member was held to account outside the Folketing for statements made within it	Et medlem blev draget til ansvar uden for Folketinget for ytringer fremsat i Folketinget
-	Members' remuneration	Medlemmernes vederlag
fact.folketing-members-receive-remuneration	Folketing members receive remuneration	Folketingsmedlemmer modtager vederlag
fact.electoral-statute-fixes-the-amount	The electoral statute fixes the amount	Valgloven fastsætter beløbet
-	Court of Impeachment composition	Rigsrettens sammensætning
fact.court-includes-up-to-15-senior-ordinary-supreme-court-judges-and-an-equal-number-of-parliamentary-appointees	The Court includes up to 15 senior ordinary Supreme Court judges and an equal number of parliamentary appointees	Rigsretten består af op til 15 af Højesterets ordinære dommere med størst embedsanciennitet og et tilsvarende antal valgt af Folketinget
fact.folketing-elects-its-appointees-by-proportional-representation-for-six-years-and-elects-at-least-one-substitute-per-appointee	The Folketing elects its appointees by proportional representation for six years and elects at least one substitute per appointee	Folketinget vælger sine medlemmer af Rigsretten efter forholdstal for seks år og mindst én stedfortræder for hver
fact.folketing-members-are-excluded-from-election-to-or-service-on-the-court-of-impeachment	Folketing members are excluded from election to or service on the Court of Impeachment	Folketingsmedlemmer kan ikke vælges til eller virke i Rigsretten
fact.equal-number-of-the-most-recently-elected-parliamentary-appointees-step-aside	An equal number of the most recently elected parliamentary appointees step aside	Et tilsvarende antal af de senest folketingsvalgte medlemmer fratræder i sagen
fact.some-supreme-court-members-cannot-sit-in-a-particular-case	Some Supreme Court members cannot sit in a particular case	Nogle af Højesterets medlemmer kan ikke deltage i den konkrete sag
fact.court-elects-its-own-chair-from-among-its-members	The Court elects its own chair from among its members	Rigsretten vælger selv sin formand blandt sine medlemmer
fact.appointee-continues-on-that-case	The appointee continues on that case	Det valgte medlem fortsætter behandlingen af den pågældende sag
fact.appointees-term-expires-during-a-pending-case	An appointee's term expires during a pending case	Et valgt medlems periode udløber, mens en sag verserer
fact.statute-further-regulates-the-court-of-impeachment	A statute further regulates the Court of Impeachment	En lov fastsætter nærmere regler om Rigsretten
-	Court of Impeachment jurisdiction	Rigsrettens kompetence
fact.king-or-folketing-brought-a-case-against-a-minister	The King or Folketing brought a case against a minister	Kongen eller Folketinget rejste en sag mod en minister
-	Conditions to impeach a person other than a minister	Betingelser for tiltale mod andre end ministre ved Rigsretten
fact.king-brought-a-non-minister-before-the-court-of-impeachment	The King brought a non-minister before the Court of Impeachment	Kongen lod en person, der ikke er minister, tiltale for Rigsretten
fact.king-considers-the-alleged-offence-particularly-dangerous-to-the-state	The King considers the alleged offence particularly dangerous to the state	Kongen anser den påståede forbrydelse for særdeles farlig for staten
-	Statutory organization of courts	Lovgrundlaget for domstolenes organisering
fact.exercise-of-judicial-power-is-organized-by-statute	Exercise of judicial power is organized by statute	Udøvelsen af den dømmende magt er ordnet ved lov
fact.no-extraordinary-court-with-judicial-authority-is-established	No extraordinary court with judicial authority is established	Der oprettes ingen særdomstol med dømmende myndighed
-	Judiciary and administration	Retspleje og forvaltning
fact.administration-of-justice-remains-separate-from-public-administration	Administration of justice remains separate from public administration	Retsplejen holdes adskilt fra forvaltningen
fact.statute-specifies-the-separation-rules	A statute specifies the separation rules	En lov fastsætter regler om adskillelsen
-	Judicial review of administrative acts	Domstolsprøvelse af forvaltningsafgørelser
fact.courts-may-determine-the-bounds-of-administrative-authority	Courts may determine the bounds of administrative authority	Domstolene kan prøve grænserne for øvrighedsmyndigheden
fact.filing-alone-does-not-relieve-the-claimant-of-provisional-compliance	Filing alone does not relieve the claimant of provisional compliance	Sagsanlæg fritager ikke i sig selv sagsøgeren for foreløbig efterlevelse
fact.claimant-brings-a-challenge-to-an-administrative-order	A claimant brings a challenge to an administrative order	En sagsøger indbringer en forvaltningsbefaling for domstolene
-	Statutory basis and Supreme Court review for administrative courts	Lovhjemmel og højesteretsprøvelse ved forvaltningsdomstole
fact.review-of-administrative-authority-is-assigned-to-administrative-courts	Review of administrative authority is assigned to administrative courts	Prøvelsen af grænserne for øvrighedsmyndigheden er henlagt til forvaltningsdomstole
fact.statute-assigns-the-review	A statute assigns the review	En lov henlægger prøvelsen
fact.supreme-court-can-review-their-decisions	The Supreme Court can review their decisions	Højesteret kan prøve forvaltningsdomstolenes afgørelser
fact.statute-lays-down-the-detailed-administrative-court-rules	A statute lays down the detailed administrative-court rules	En lov fastsætter nærmere regler om forvaltningsdomstolene
-	Judicial independence and tenure	Dommeres uafhængighed og stillingsbeskyttelse
fact.judges-in-their-judicial-office-answer-only-to-the-law	Judges in their judicial office answer only to the law	Dommere retter sig i deres embede alene efter loven
-	Removal of a judge	Afsættelse af en dommer
fact.judge-was-removed	A judge was removed	En dommer blev afsat
fact.removal-was-ordered-by-a-judgment	Removal was ordered by a judgment	Afsættelsen skete ved dom
fact.judge-is-at-least-65	The judge is at least 65	Dommeren er fyldt 65 år
fact.judge-retains-income-until-ordinary-age-based-retirement	The judge retains income until ordinary age-based retirement	Dommeren bevarer sine indtægter indtil den almindelige aldersbetingede afskedigelse
fact.courts-were-reorganized	The courts were reorganized	Domstolene blev omorganiseret
fact.judge-was-transferred-against-the-judges-wishes	A judge was transferred against the judge's wishes	En dommer blev forflyttet mod sit ønske
-	Open proceedings and lay participation	Offentlighed, mundtlighed og lægfolks medvirken
fact.court-proceedings-are-public-and-oral-to-the-greatest-possible-extent	Court proceedings are public and oral to the greatest possible extent	Retsplejen er offentlig og mundtlig i videst muligt omfang
fact.laypersons-participate-in-criminal-justice	Laypersons participate in criminal justice	Lægfolk medvirker i strafferetsplejen
fact.statute-sets-cases-and-forms-of-lay-participation-including-when-juries-sit	A statute sets cases and forms of lay participation, including when juries sit	En lov fastsætter, i hvilke sager og former lægfolk medvirker, herunder hvornår nævninger medvirker
-	Established church constitution	Folkekirkens forfatning
fact.statute-organizes-the-constitution-of-the-established-church	A statute organizes the constitution of the established church	Folkekirkens forfatning ordnes ved lov
-	Freedom of worship	Religionsudøvelse
-	Citizens may form communities to worship according to their convictions	Borgerne kan danne samfund for at dyrke Gud efter deres overbevisning
fact.citizens-seek-to-form-a-worship-community	Citizens seek to form a worship community	Borgerne ønsker at danne et samfund for religionsudøvelse
fact.its-teaching-or-activities-contravene-morals-or-public-order	Its teaching or activities contravene morals or public order	Samfundets lære eller aktiviteter strider mod sædeligheden eller den offentlige orden
fact.citizens-may-worship-together-according-to-their-convictions	The citizens may worship together according to their convictions	Borgerne kan udøve deres religion i fællesskab efter deres overbevisning
-	Personal contributions to worship	Personlige bidrag til religionsudøvelse
fact.contribution-concerns-the-persons-own-worship	The contribution concerns the person's own worship	Bidraget vedrører personens egen gudsdyrkelse
fact.person-was-compelled-to-make-a-personal-contribution-to-worship	A person was compelled to make a personal contribution to worship	En person blev pålagt at yde et personligt bidrag til gudsdyrkelse
-	Other religious communities	Andre trossamfund
fact.statute-further-regulates-religious-communities-outside-the-established-church	A statute further regulates religious communities outside the established church	En lov fastsætter nærmere regler om trossamfund uden for folkekirken
-	Equal civil and political status	Lige adgang til borgerlige og politiske rettigheder
fact.creed-or-descent-does-not-justify-denial-of-civil-or-political-rights-or-exemption-from-common-civic-duties	Creed or descent does not justify denial of civil or political rights or exemption from common civic duties	Trosbekendelse eller afstamning begrunder hverken tab af borgerlige eller politiske rettigheder eller fritagelse for almindelige borgerpligter
-	Personal liberty and judicial safeguards	Personlig frihed og retsgarantier
fact.personal-liberty-is-inviolable	Personal liberty is inviolable	Den personlige frihed er ukrænkelig
-	Protected status cannot ground detention of a Danish citizen	Beskyttede forhold kan ikke begrunde frihedsberøvelse af en dansk statsborger
fact.person-was-deprived-of-liberty	A person was deprived of liberty	En person blev frihedsberøvet
fact.person-is-a-danish-citizen	The person is a Danish citizen	Personen er dansk statsborger
fact.detention-was-based-on-political-convictions	Detention was based on political convictions	Frihedsberøvelsen var begrundet i politisk overbevisning
fact.detention-was-based-on-religious-convictions	Detention was based on religious convictions	Frihedsberøvelsen var begrundet i religiøs overbevisning
fact.detention-was-based-on-descent	Detention was based on descent	Frihedsberøvelsen var begrundet i afstamning
fact.deprivation-of-liberty-has-statutory-authority	The deprivation of liberty has statutory authority	Frihedsberøvelsen har hjemmel i lov
-	Production before a judge within 24 hours	Fremstilling for en dommer inden 24 timer
fact.person-was-arrested	A person was arrested	En person blev anholdt
fact.valid-greenland-statutory-derogation-covers-the-requirement	A valid Greenland statutory derogation covers the requirement	En gyldig lovbestemt fravigelse for Grønland omfatter kravet
fact.arrested-person-was-brought-before-a-judge-within-24-hours	The arrested person was brought before a judge within 24 hours	Den anholdte blev fremstillet for en dommer inden 24 timer
-	Reasoned detention decision for a person who cannot immediately be released	Begrundet afgørelse om fængsling ved manglende straksfrigivelse
fact.person-cannot-immediately-be-released	The person cannot immediately be released	Personen kan ikke straks løslades
fact.judge-decided-whether-to-detain-the-person	The judge decided whether to detain the person	Dommeren afgjorde, om personen skulle fængsles
fact.order-states-the-judges-reasons	The order states the judge's reasons	Kendelsen angiver dommerens begrundelse
fact.decision-was-as-soon-as-possible-and-within-three-days	The decision was as soon as possible and within three days	Afgørelsen blev truffet snarest muligt og inden tre dage
-	Terms of security for release	Vilkår for løsladelse mod sikkerhed
fact.release-on-security-is-possible	Release on security is possible	Løsladelse mod sikkerhed er mulig
fact.judge-determined-the-nature-and-amount-of-security	The judge determined the nature and amount of security	Dommeren fastsatte sikkerhedens art og størrelse
fact.greenlands-local-circumstances-require-this-statutory-derogation	Greenland's local circumstances require this statutory derogation	De stedlige forhold i Grønland gør den lovbestemte fravigelse påkrævet
fact.greenland-statute-derogates-from-the-section-71-3-requirement	A Greenland statute derogates from the section 71(3) requirement	En lov fraviger kravet i § 71, stk. 3, for Grønlands vedkommende
fact.person-may-immediately-and-separately-appeal-the-order-to-a-higher-court	The person may immediately and separately appeal the order to a higher court	Personen kan straks indbringe kendelsen særskilt for en højere ret
fact.judge-made-an-order-under-section-71-3	The judge made an order under section 71(3)	Dommeren afsagde kendelse efter § 71, stk. 3
-	Bar on remand for a fine-only or simple-detention-only offence	Forbud mod varetægtsfængsling ved en forseelse, der kun kan medføre bøde eller hæfte
fact.person-was-remanded-pending-trial	The person was remanded pending trial	Personen blev varetægtsfængslet
fact.offence-is-punishable-only-by-fine-or-simple-detention	The offence is punishable only by fine or simple detention	Forseelsen kan kun medføre bøde eller hæfte
-	Review of qualifying non-criminal detention on request	Prøvelse på begæring af frihedsberøvelse uden for strafferetsplejen, når betingelserne er opfyldt
fact.person-was-detained-outside-criminal-proceedings	A person was detained outside criminal proceedings	En person blev frihedsberøvet uden for strafferetsplejen
fact.request-was-made-by-the-detainee-or-representative	A request was made by the detainee or representative	Den frihedsberøvede eller dennes repræsentant fremsatte begæring
fact.judicial-authority-ordered-the-detention	A judicial authority ordered the detention	En dømmende myndighed besluttede frihedsberøvelsen
fact.immigration-legislation-authorizes-the-detention	Immigration legislation authorizes the detention	Udlændingelovgivningen hjemler frihedsberøvelsen
fact.ordinary-court-or-other-judicial-authority-was-asked-to-review-legality	An ordinary court or other judicial authority was asked to review legality	Lovligheden blev forelagt en almindelig domstol eller anden dømmende myndighed til prøvelse
fact.statute-sets-detailed-rules-for-review-under-section-71-6	A statute sets detailed rules for review under section 71(6)	En lov fastsætter nærmere regler om prøvelse efter § 71, stk. 6
-	Supervision and complaint access for people within section 71(6)	Tilsyn og adgang til at henvende sig for personer omfattet af § 71, stk. 6
fact.detainee-is-within-the-class-described-in-section-71-6	The detainee is within the class described in section 71(6)	Den frihedsberøvede tilhører gruppen i § 71, stk. 6
fact.folketing-appointed-body-supervises-treatment	A Folketing-appointed body supervises treatment	Et tilsyn valgt af Folketinget fører tilsyn med behandlingen
fact.detainee-can-contact-the-body	The detainee can contact the body	Den frihedsberøvede kan henvende sig til tilsynet
-	Home and private communications	Bolig og privat kommunikation
fact.home-is-inviolable	The home is inviolable	Boligen er ukrænkelig
-	Warrant or specific statutory exception	Retskendelse eller lovbestemt særlig undtagelse
fact.authorities-searched-a-home	Authorities searched a home	Myndighederne foretog en husundersøgelse
fact.authorities-seized-or-examined-letters-or-other-papers	Authorities seized or examined letters or other papers	Myndighederne beslaglagde eller undersøgte breve eller andre papirer
fact.authorities-breached-secrecy-of-post-telegraph-or-telephone-communications	Authorities breached secrecy of post, telegraph or telephone communications	Myndighederne brød post-, telegraf- eller telefonhemmeligheden
fact.judicial-warrant-authorizes-the-intrusion	A judicial warrant authorizes the intrusion	En retskendelse hjemler indgrebet
fact.specific-statutory-exception-authorizes-the-intrusion	A specific statutory exception authorizes the intrusion	En særlig lovbestemt undtagelse hjemler indgrebet
-	Property and expropriation	Ejendomsret og ekspropriation
fact.right-to-property-is-inviolable	The right to property is inviolable	Ejendomsretten er ukrænkelig
-	Requirements for expropriation	Betingelser for ekspropriation
fact.owner-compelled-to-surrender-property	The owner was compelled to surrender property	Ejeren blev pålagt at afstå sin ejendom
fact.public-interest-requires-expropriation	The public interest requires the expropriation	Almenvellet kræver ekspropriationen
fact.statute-authorizes-expropriation	A statute authorizes the expropriation	En lov hjemler ekspropriationen
fact.full-compensation-provided	Full compensation is provided	Der ydes fuldstændig erstatning
fact.members-may-require-postponement-of-submission-for-assent	The members may require postponement of submission for assent	Medlemmerne kan kræve, at indstilling til stadfæstelse udsættes
fact.folketing-finally-passed-an-expropriation-bill	The Folketing finally passed an expropriation bill	Folketinget vedtog et ekspropriationsforslag endeligt
fact.at-least-one-third-of-folketing-members-demanded-postponement-within-three-weekdays	At least one-third of Folketing members demanded postponement within three weekdays	Mindst en tredjedel af folketingsmedlemmerne krævede udsættelse inden for tre søgnedage
-	Submission after a qualifying expropriation postponement demand	Indstilling efter et gyldigt krav om udsættelse i en ekspropriationssag
fact.qualifying-section-73-2-demand-was-made	A qualifying section 73(2) demand was made	Der blev fremsat et gyldigt krav om udsættelse efter § 73, stk. 2
fact.expropriation-bill-was-submitted-for-royal-assent	The expropriation bill was submitted for royal assent	Ekspropriationsforslaget blev indstillet til kongelig stadfæstelse
fact.new-folketing-election-occurred	A new Folketing election occurred	Der blev afholdt nyvalg til Folketinget
fact.newly-assembled-folketing-passed-the-bill-again	The newly assembled Folketing passed the bill again	Det efter valget sammentrådte Folketing vedtog forslaget igen
fact.legality-of-expropriation-and-the-amount-of-compensation-can-be-challenged-in-court	The legality of expropriation and the amount of compensation can be challenged in court	Ekspropriationens lovlighed og erstatningens størrelse kan prøves ved domstolene
fact.statute-may-assign-compensation-amount-review-to-courts-established-for-that-purpose	A statute may assign compensation amount review to courts established for that purpose	En lov kan henlægge prøvelsen af erstatningens størrelse til domstole oprettet til formålet
-	Access to trade	Adgang til erhverv
-	Repeal of unjustified restrictions on free and equal access to trade	Ophævelse af ubegrundede begrænsninger i fri og lige adgang til erhverv
fact.restriction-limits-free-and-equal-access-to-trade	A restriction limits free and equal access to trade	En begrænsning indskrænker den frie og lige adgang til erhverv
fact.public-interest-justifies-the-restriction	The public interest justifies the restriction	Det almene vel begrunder begrænsningen
fact.restriction-was-repealed-by-statute	The restriction was repealed by statute	Begrænsningen blev ophævet ved lov
-	Employment and public assistance	Arbejde og hjælp fra det offentlige
fact.promote-opportunities-for-citizens-able-to-work-on-terms-securing-a-livelihood	Promote opportunities for citizens able to work on terms securing a livelihood	Fremme arbejdsmuligheder for arbejdsføre borgere på vilkår, der betrygger deres tilværelse
fact.person-is-entitled-to-public-assistance-subject-to-statutory-obligations	The person is entitled to public assistance subject to statutory obligations	Personen har ret til offentlig hjælp under de forpligtelser, loven pålægger
fact.person-cannot-support-himself-herself-or-dependants-as-applicable	The person cannot support himself, herself or dependants as applicable	Personen kan ikke forsørge sig selv eller sine, alt efter omstændighederne
fact.no-other-person-is-liable-for-support	No other person is liable for support	Forsørgelsen påhviler ikke nogen anden
fact.person-accepts-the-statutory-obligations	The person accepts the statutory obligations	Personen underkaster sig forpligtelserne i loven
-	Education	Undervisning
fact.child-is-entitled-to-free-education-in-the-public-school	The child is entitled to free education in the public school	Barnet har ret til fri undervisning i folkeskolen
fact.child-is-of-compulsory-school-age	The child is of compulsory school age	Barnet er i den undervisningspligtige alder
fact.parent-or-guardian-may-educate-the-child-outside-the-public-school	The parent or guardian may educate the child outside the public school	Forælderen eller værgen kan sørge for barnets undervisning uden for folkeskolen
fact.parent-or-guardian-provides-education-comparable-to-ordinary-public-school-standards	The parent or guardian provides education comparable to ordinary public school standards	Forælderen eller værgen sørger for undervisning, der står mål med folkeskolens almindelige krav
-	Publication and prior restraints	Offentliggørelse og forebyggende forholdsregler
fact.everyone-may-publish-their-thoughts-in-print-writing-and-speech-subject-to-responsibility-before-the-courts	Everyone may publish their thoughts in print, writing and speech subject to responsibility before the courts	Enhver kan offentliggøre sine tanker på tryk, i skrift og tale under ansvar for domstolene
-	Ban on reintroducing preventive restraints	Forbud mod at genindføre forebyggende forholdsregler
fact.censorship-is-reintroduced	Censorship is reintroduced	Censur genindføres
fact.another-preventive-restraint-is-reintroduced	Another preventive restraint is reintroduced	En anden forebyggende forholdsregel genindføres
-	Freedom of association	Foreningsfrihed
fact.citizens-may-form-the-association-without-prior-permission	Citizens may form the association without prior permission	Borgerne kan danne foreningen uden forudgående tilladelse
fact.association-has-a-lawful-aim	The association has a lawful aim	Foreningen har et lovligt formål
-	Dissolution by judgment for specified unlawful methods	Opløsning ved dom ved brug af nærmere angivne strafbare midler
fact.association-operates-by-or-pursues-its-aims-through-violence-or-incitement-to-violence	The association operates by or pursues its aims through violence or incitement to violence	Foreningen virker ved eller søger at nå sine mål ved vold eller anstiftelse af vold
fact.association-operates-by-or-pursues-its-aims-through-comparable-criminal-coercion-of-others	The association operates by or pursues its aims through comparable criminal coercion of others	Foreningen virker ved eller søger at nå sine mål ved lignende strafbar påvirkning af andre
fact.association-is-dissolved-by-judgment	The association is dissolved by judgment	Foreningen opløses ved dom
-	No dissolution by government action	Forbud mod opløsning ved en regeringsforanstaltning
fact.government-dissolved-the-association	The government dissolved the association	Regeringen opløste foreningen
fact.dissolution-proceedings-were-initiated-immediately	Dissolution proceedings were initiated immediately	Sag om opløsning blev straks anlagt
fact.government-provisionally-banned-the-association	The government provisionally banned the association	Regeringen nedlagde foreløbigt forbud mod foreningen
fact.case-can-reach-the-supreme-court-without-special-permission	The case can reach the Supreme Court without special permission	Sagen kan indbringes for Højesteret uden særlig tilladelse
fact.case-concerns-dissolution-of-a-political-association	The case concerns dissolution of a political association	Sagen angår opløsning af en politisk forening
fact.statute-establishes-the-legal-consequences-of-dissolution	A statute establishes the legal consequences of dissolution	En lov fastsætter nærmere regler om opløsningens retsvirkninger
-	Freedom of assembly	Forsamlingsfrihed
fact.citizens-may-assemble-without-prior-permission	Citizens may assemble without prior permission	Borgerne kan forsamles uden forudgående tilladelse
fact.assembly-is-unarmed	The assembly is unarmed	Forsamlingen er ubevæbnet
fact.police-may-attend	Police may attend	Politiet kan overvære forsamlingen
fact.assembly-is-public	The assembly is public	Forsamlingen er offentlig
fact.danger-to-public-peace-is-feared-on-account-of-the-assembly	Danger to public peace is feared on account of the assembly	Forsamlingen giver grund til at frygte fare for den offentlige fred
fact.open-air-assembly-was-prohibited-under-section-79	An open-air assembly was prohibited under section 79	En forsamling under åben himmel blev forbudt efter § 79
-	Intervention at public disturbances	Indgriben ved opløb
-	Constitutional prerequisite for intervention under section 80	Grundlovsbetingelse for indgriben efter § 80
fact.armed-forces-intervened-in-a-disturbance	The armed forces intervened in a disturbance	Den væbnede magt greb ind ved et opløb
fact.armed-forces-were-attacked	The armed forces were attacked	Den væbnede magt blev angrebet
fact.three-prior-calls-to-disperse-made-in-the-name-of-the-king-and-the-law-were-unsuccessful	Three prior calls to disperse made in the name of the King and the law were unsuccessful	Tre forudgående opfordringer til at skilles i kongens og lovens navn var forgæves
-	Duty to contribute to defence	Pligt til at bidrage til forsvaret
fact.person-must-personally-contribute-to-defence-as-prescribed-by-statute	The person must personally contribute to defence as prescribed by statute	Personen skal bidrage personligt til forsvaret efter lovens regler
fact.person-falls-within-the-constitutional-class-of-men-fit-to-bear-arms	The person falls within the constitutional class of men fit to bear arms	Personen er omfattet af grundlovens udtryk »våbenfør mand«
-	Local self-government	Kommunalt selvstyre
fact.municipalities-manage-their-own-affairs-under-state-supervision	Municipalities manage their own affairs under state supervision	Kommunerne styrer selvstændigt deres anliggender under statens tilsyn
fact.statute-regulates-municipal-self-government	A statute regulates municipal self-government	En lov regulerer det kommunale selvstyre
-	Privileges of rank	Forrettigheder knyttet til rang
fact.statutory-privileges-attached-to-nobility-title-or-rank-are-abolished	Statutory privileges attached to nobility, title or rank are abolished	Lovbestemte forrettigheder knyttet til adel, titel eller rang er afskaffet
-	Hereditary estates and family entails	Len, stamhuse og familiefideikommisser
-	No new estate or entail of a kind specified by section 84	Forbud mod at oprette nye besiddelser eller familiefideikommisser omfattet af § 84
fact.new-fief-entailed-estate-or-other-covered-family-entail-was-created	A new fief, entailed estate or other covered family entail was created	Der er oprettet et nyt len, stamhus eller andet omfattet familiefideikommis
-	Application of selected rights to the armed forces	Anvendelse af visse rettigheder på forsvarsmagten
fact.sections-71-78-and-79-apply-subject-to-restrictions-prescribed-by-military-statutes	Sections 71, 78 and 79 apply subject to restrictions prescribed by military statutes	§§ 71, 78 og 79 finder anvendelse med de indskrænkninger, militære love fastsætter
fact.issue-concerns-application-of-one-of-these-sections-to-the-armed-forces	The issue concerns application of one of these sections to the armed forces	Sagen angår anvendelse af en af de nævnte bestemmelser på forsvarsmagten
-	Local and church council voting age	Valgretsalder til kommunale råd og menighedsråd
-	Default voting age for local and church council elections	Den almindelige valgretsalder til kommunale råd og menighedsråd
fact.election-is-for-a-municipal-or-church-council	The election is for a municipal or church council	Valget er til et kommunalt råd eller menighedsråd
fact.election-is-in-the-faroe-islands-or-greenland	The election is in the Faroe Islands or Greenland	Valget afholdes på Færøerne eller i Grønland
fact.voting-age-equals-the-applicable-folketing-voting-age	The voting age equals the applicable Folketing voting age	Valgretsalderen svarer til den gældende valgretsalder til Folketinget
fact.voting-age-is-set-by-or-under-statute	The voting age is set by or under statute	Valgretsalderen er fastsat ved lov eller i henhold til lov
-	Preserved rights of certain Icelandic citizens	Bevarede rettigheder for visse islandske statsborgere
fact.person-retains-constitutional-rights-attached-to-danish-nationality	The person retains constitutional rights attached to Danish nationality	Personen bevarer grundlovsrettigheder knyttet til dansk indfødsret
fact.person-is-icelandic	The person is Icelandic	Personen er islandsk statsborger
fact.treaty-repeal-statute-grants-the-person-equal-status-with-danish-citizens	The treaty-repeal statute grants the person equal status with Danish citizens	Loven om ophævelse af den dansk-islandske forbundslov m.m. stiller personen lige med danske statsborgere
-	Constitutional amendment procedure	Fremgangsmåden ved grundlovsændring
-	Call an election to proceed with a constitutional bill	Udskrivning af nyvalg for at fremme et grundlovsforslag
fact.folketing-passed-a-constitutional-bill	The Folketing passed a constitutional bill	Folketinget vedtog et grundlovsforslag
fact.government-wished-to-proceed	The Government wished to proceed	Regeringen ønskede at fremme sagen
fact.new-folketing-election-was-called	A new Folketing election was called	Der blev udskrevet nyvalg til Folketinget
-	After unchanged passage, hold a referendum within six months	Folkeafstemning inden et halvt år efter uændret vedtagelse
fact.new-folketing-was-elected	A new Folketing was elected	Der blev valgt et nyt Folketing
fact.newly-elected-folketing-passed-the-bill-unchanged	The newly elected Folketing passed the bill unchanged	Det nyvalgte Folketing vedtog forslaget uændret
fact.bill-was-put-to-a-direct-vote-of-the-parliamentary-electorate	The bill was put to a direct vote of the parliamentary electorate	Forslaget blev forelagt folketingsvælgerne til direkte afstemning
fact.referendum-used-the-text-passed-by-the-newly-elected-folketing	The referendum used the text passed by the newly elected Folketing	Ved folkeafstemningen blev den tekst anvendt, som det nyvalgte Folketing vedtog
fact.referendum-took-place-within-six-months-of-final-passage	The referendum took place within six months of final passage	Folkeafstemningen fandt sted inden et halvt år efter den endelige vedtagelse
fact.statute-gives-the-detailed-procedure-for-the-constitutional-referendum	A statute gives the detailed procedure for the constitutional referendum	En lov fastsætter de nærmere regler for folkeafstemningen om grundlovsforslaget
-	Conditions for incorporation of an amendment	Betingelser for, at ændringen bliver grundlov
fact.amendment-was-incorporated-into-the-constitutional-act	The amendment was incorporated into the Constitutional Act	Ændringen blev en del af grundloven
fact.majority-of-participants-voted-in-favour	A majority of participants voted in favour	Et flertal af afstemningens deltagere stemte for
fact.at-least-40-percent-of-eligible-voters-voted-in-favour	At least 40 percent of eligible voters voted in favour	Mindst 40 procent af alle stemmeberettigede stemte for
fact.royal-assent-was-given-to-the-referendum-approved-text-after-approval	Royal assent was given to the referendum-approved text after approval	Den ved folkeafstemningen godkendte tekst blev derefter kongeligt stadfæstet
fact.section-88-procedure-was-completed-in-order-and-the-bill-received-royal-assent	The section 88 procedure was completed in order and the bill received royal assent	Fremgangsmåden i § 88 blev gennemført i den rette rækkefølge, og forslaget blev kongeligt stadfæstet
-	Commencement and transition in 1953	Ikrafttræden og overgangsordningen i 1953
fact.1953-constitutional-act-entered-into-force-immediately	The 1953 Constitutional Act entered into force immediately	Grundloven af 1953 trådte straks i kraft
-	Transitional Rigsdag rules pending the first new election	Overgangsreglerne for Rigsdagen indtil det første nyvalg
fact.inquiry-concerns-the-1953-transition-before-the-election-in-chapter-iv	The inquiry concerns the 1953 transition before the election in Chapter IV	Spørgsmålet vedrører overgangen i 1953 før valget efter kapitel IV
fact.last-rigsdag-under-the-prior-constitution-continued	The last Rigsdag under the prior constitution continued	Den senest valgte rigsdag efter den tidligere grundlov fortsatte
fact.prior-constitutional-provisions-governing-that-rigsdag-remained-in-force-temporarily	The prior constitutional provisions governing that Rigsdag remained in force temporarily	Den tidligere grundlovs bestemmelser om Rigsdagen gjaldt midlertidigt videre
-	Dynastic scope	Arveberettiget slægt
fact.successor-descends-from-king-christian-x-and-queen-alexandrine	The successor descends from King Christian X and Queen Alexandrine	Tronfølgeren nedstammer fra kong Christian X og dronning Alexandrine
fact.successor-inherits-the-throne-under-the-act-of-succession	The successor inherits the throne under the Act of Succession	Tronfølgeren arver tronen efter tronfølgeloven
-	Children and their descendants	Børn og deres efterkommere
-	The eldest eligible child takes priority	Det ældste arveberettigede barn har forrang
fact.sovereign-died	The sovereign died	Regenten døde
fact.sovereign-abdicated	The sovereign abdicated	Regenten frasagde sig tronen
fact.eligible-child-is-next-after-accounting-for-any-represented-senior-branch	An eligible child is next after accounting for any represented senior branch	Et arveberettiget barn står for tur, efter at enhver repræsenteret ældre linje er taget i betragtning
fact.throne-passes-to-that-child-regardless-of-sex	The throne passes to that child regardless of sex	Tronen overgår til barnet uanset køn
-	Eligible descendants represent a deceased child in lineal order	Arveberettigede efterkommere træder i et afdødt barns sted efter linealfølgen
fact.sovereigns-child-has-died	The sovereign's child has died	Et af regentens børn er afgået ved døden
fact.deceased-child-left-eligible-descendants	The deceased child left eligible descendants	Det afdøde barn efterlod arveberettigede efterkommere
fact.deceased-childs-descendants-take-that-childs-place-by-lineal-and-seniority-order	The deceased child's descendants take that child's place by lineal and seniority order	Det afdøde barns efterkommere træder i dets sted efter linealfølgen med forrang for ældre
-	Siblings and their descendants	Søskende og deres efterkommere
-	Sibling lines follow eligible descendants of the sovereign	Søskendelinjer kommer efter regentens arveberettigede efterkommere
fact.sovereign-has-no-eligible-descendants	The sovereign has no eligible descendants	Regenten har ingen arveberettigede efterkommere
fact.eligible-sibling-or-descendant-of-a-deceased-sibling-exists	An eligible sibling or descendant of a deceased sibling exists	Der findes en arveberettiget søskende eller en arveberettiget efterkommer af en afdød søskende
fact.succession-follows-the-sibling-lines-with-section-2-applying-correspondingly	Succession follows the sibling lines with section 2 applying correspondingly	Tronfølgen går til søskendelinjerne med tilsvarende anvendelse af § 2
-	Other collateral lines	Øvrige sidelinjer
-	Nearest remaining eligible collateral line	Nærmeste tilbageværende arveberettigede sidelinje
fact.there-is-no-eligible-successor-under-sections-2-and-3	There is no eligible successor under sections 2 and 3	Der er ingen arveberettiget efter §§ 2 og 3
fact.eligible-collateral-line-within-the-dynasty-exists	An eligible collateral line within the dynasty exists	Der findes en arveberettiget sidelinje inden for slægten
fact.succession-passes-to-the-nearest-remaining-collateral-line-in-lineal-and-seniority-order	Succession passes to the nearest remaining collateral line in lineal and seniority order	Tronen overgår til den nærmeste tilbageværende sidelinje efter linealfølgen med forrang for ældre
-	Marriage and eligibility	Ægteskab og arveret
fact.person-was-born-in-lawful-marriage	The person was born in lawful marriage	Personen er født i lovligt ægteskab
fact.person-is-eligible-to-inherit-the-throne	The person is eligible to inherit the throne	Personen har arveret til tronen
fact.folketing-consented-to-the-sovereigns-marriage	The Folketing consented to the sovereign's marriage	Folketinget samtykkede i regentens ægteskab
fact.reigning-sovereign-married	The reigning sovereign married	Monarken indgik ægteskab
-	Loss of succession rights after an unapproved marriage	Tab af arveret ved ægteskab uden samtykke
fact.person-with-succession-rights-married	A person with succession rights married	En person med arveret til tronen indgik ægteskab
fact.sovereign-consented-to-the-marriage-in-the-council-of-state	The sovereign consented to the marriage in the Council of State	Regenten gav samtykke til ægteskabet i statsrådet
fact.person-loses-succession-rights	The person loses succession rights	Personen mister arveretten til tronen
fact.children-born-of-that-marriage-lose-succession-rights	Children born of that marriage lose succession rights	Børn født i dette ægteskab mister arveretten til tronen
fact.descendants-of-children-born-of-that-marriage-lose-succession-rights	Descendants of children born of that marriage lose succession rights	Efterkommere af børn født i dette ægteskab mister arveretten til tronen
-	Abdication	Tronfrasigelse
fact.sections-2-to-5-apply-correspondingly	Sections 2 to 5 apply correspondingly	§§ 2 til 5 finder tilsvarende anvendelse
-	Commencement	Ikrafttræden
fact.act-of-succession-entered-into-force-with-the-1953-constitutional-act	The Act of Succession entered into force with the 1953 Constitutional Act	Tronfølgeloven trådte i kraft samtidig med grundloven af 1953
fact.2009-amendment-entered-into-force-the-day-after-promulgation-in-lovtidende	The 2009 amendment entered into force the day after promulgation in Lovtidende	Ændringen fra 2009 trådte i kraft dagen efter bekendtgørelsen i Lovtidende
"#

end Grundloven
