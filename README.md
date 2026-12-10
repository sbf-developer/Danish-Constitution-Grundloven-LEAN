# Danmarks Riges Grundlov in Lean 4

[Læs på dansk](README.da.md) · [Danish and English model notes](MODEL-NOTES.md)

This project models all 89 sections of Denmark’s 1953 Constitutional Act and all seven sections of the Act of Succession referenced by § 2. Every rule identifies the Danish enactment, section, and numbered subsection where applicable. The same Lean model has Danish and English rule descriptions and accepts case facts in either language.

## Run it

Use Lean 4 with Elan and open a terminal in this folder. The project pins Lean 4.19.0 and requires no third-party Lean packages.

```powershell
lake build
lake env lean --run Main.lean list
lake env lean --run Main.lean section 73
lake env lean --run Main.lean da section 73
lake env lean --run Main.lean check 73 section73.facts
lake env lean --run Main.lean check 73 section73.da.facts
lake env lean --run Main.lean da check 73 section73.da.facts
lake env lean --run Main.lean succession section 5
```

Both sample files leave the public-interest finding open, so the expropriation requirements show as **undetermined**. To supply it, add `fact.public-interest-requires-expropriation = true`, `The public interest requires the expropriation = true`, or `Almenvellet kræver ekspropriationen = sand`. These lines refer to the same fact, so use one of them per case. Omit facts that are genuinely unknown.

The `section` command prints the source citation, permanent fact IDs, and labels in the selected display language. Case files accept IDs, English labels, Danish labels, and either pair of values `true`/`false` or `sand`/`falsk`. A case can mix languages. The parser resolves every label to its ID before evaluation and rejects duplicate assignments even when they use different aliases. The published IDs in [Grundloven/Wordings.lean](Grundloven/Wordings.lean) stay fixed when wording changes.

Lean callers can load case text with `parseCase`. When constructing an assignment directly with `supplied`, use the permanent IDs as keys.

- **Supported** means the applicability condition and assertion both evaluate to true for the supplied case.
- **Contradicted** means the assertion evaluates to false in a case where the rule applies.
- **Inapplicable** means the applicability condition evaluates to false.
- **Undetermined** means the supplied facts do not settle the applicability condition or the assertion.

A finding describes an individual assertion. Read it alongside the rule kind, such as a duty, restriction, power, right, legal effect, declaration, or objective. The same fact ID should describe the same entity and event throughout one scenario.

## What the tests establish

`GrundlovenTests.lean` checks section and subsection coverage, translations, and citations. It parses every case fact as an English label, Danish label, and permanent ID, confirms that all three produce the same facts, and runs a case search over every rule. Its boundary tests cover missing evidence, exceptions, vote fractions, quorum, excluded bill types, timing windows, § 42 and § 88 referendum outcomes, amendment text identity, and lineal succession priority.

`Grundloven/Procedures.lean` contains arithmetic and sequence checks. It proves that at or below half participation there is no § 50 quorum, that an approval tally below 40% of the electorate cannot meet § 88, and that a valid modeled § 88 procedure preserves the bill text across both Folketing passages, the referendum, and royal assent. Supply the operative bill text at each of those four stages to `AmendmentTrace.valid`. The field `referendumDeadline` takes the legally determined six-month cutoff. Use timestamps on the same ordered scale, with enough precision to distinguish events occurring on the same date. [Official Danish text of § 88](https://www.ft.dk/da/dokumenter/bestil-publikationer/publikationer/grundloven/danmarks-riges-grundlov/kapitel-10/paragraf-88)

The § 42 and § 88 tally functions take the applicable majority denominator and the full eligible electorate as separate fields. Supply the official or otherwise verified counts. The model checks arithmetic consistency and distinguishes invalid data from a missed threshold. One test reproduces the § 88 threshold result for the 7 June 2009 referendum from Statistics Denmark’s revised nationwide count. Use legally counted weekdays for constitutional time windows expressed in working days. The source text delegates detailed electoral rules to statute. [Statistics Denmark’s revised count](https://www.dst.dk/valg/Valg1191213/valgopg/valgopgHL.htm)

## Scope of verification

The enacted Danish wording governs the interpretation of each clause. The rule descriptions are explanatory paraphrases. The [bilingual notes](MODEL-NOTES.md) document what the model treats as supplied facts, including the public-interest and compensation findings under § 73, and where implementing legislation or case law can affect a real case. Establishing that the model captures Danish constitutional doctrine requires independent legal review.

## Sources

- [Danmarks Riges Grundlov, Act No. 169 of 5 June 1953](https://www.retsinformation.dk/eli/lta/1953/169)
- [The Danish Government’s full Danish text](https://regeringen.dk/grundloven/)
- [Folketinget’s annotated Danish text](https://www.ft.dk/da/dokumenter/bestil-publikationer/publikationer/grundloven/danmarks-riges-grundlov)
- [Consolidated Act of Succession with the 2009 amendment](https://www.retsinformation.dk/eli/lta/2009/847/pdf)
- [Folketinget’s English translation](https://www.thedanishparliament.dk/-/media/sites/ft/pdf/publikationer/the-constitutional-act-of-denmark.pdf)
- [Lean installation instructions](https://lean-lang.org/install/manual/)
