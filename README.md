# Danmarks Riges Grundlov in Lean 4

This project models all 89 sections of Denmark’s 1953 Constitutional Act and all seven sections of the Act of Succession referenced by § 2. Every numbered subsection maps to one or more rules. The rules follow the official Danish text. The labels and case inputs are in English. A rule records whether it describes a duty, restriction, power, right, legal effect, declaration, or objective.

## Run it

Use Lean 4 with Elan and open a terminal in this folder. The project pins Lean 4.19.0 and requires no third-party Lean packages.

```powershell
lake build
lake env lean --run Main.lean list
lake env lean --run Main.lean section 73
lake env lean --run Main.lean check 73 section73.facts
lake env lean --run Main.lean succession section 5
```

The example leaves the public-interest finding open, so the expropriation requirements show as **undetermined**. Add the line `The public interest requires the expropriation = true` to make that finding explicit. Copy the exact fact names from the `section` command, and leave genuinely unknown facts out of the input file.

- **Supported** means the applicability condition and assertion both evaluate to true for the supplied case.
- **Contradicted** means the assertion evaluates to false in a case where the rule applies.
- **Inapplicable** means the applicability condition evaluates to false.
- **Undetermined** means the supplied facts do not settle the applicability condition or the assertion.

A finding describes an individual assertion. Read it alongside the rule kind. A power can exist without being exercised, and an objective has a different legal role from a duty. The same fact name should describe the same entity and event throughout one scenario.

## What the tests establish

`GrundlovenTests.lean` checks the exact section and subsection numbering, then exercises the evaluator on cases involving missing evidence, exceptions, and conflicting evidence. Its boundary tests cover vote fractions, quorum, excluded bill types, timing windows, the difference between § 42 and § 88 referendum outcomes, amendment text identity, and lineal succession priority. The build checks those tests as Lean propositions and runs a case search over every catalogued rule.

`Grundloven/Procedures.lean` contains arithmetic and sequence checks. It proves that at or below half participation there is no § 50 quorum, that an approval tally below 40% of the electorate cannot meet § 88, and that a valid modeled § 88 procedure preserves the bill text across both Folketing passages, the referendum, and royal assent. Supply the operative bill text at each of those four stages to `AmendmentTrace.valid`. The field `referendumDeadline` takes the legally determined six-month cutoff. Use timestamps on the same ordered scale, with enough precision to distinguish events occurring on the same date. [Official Danish text of § 88](https://www.ft.dk/da/dokumenter/bestil-publikationer/publikationer/grundloven/danmarks-riges-grundlov/kapitel-10/paragraf-88)

The § 42 and § 88 tally functions take the applicable majority denominator and the full eligible electorate as separate fields. Supply the official or otherwise verified counts. The model checks arithmetic consistency and distinguishes invalid data from a missed threshold. One test reproduces the § 88 threshold result for the 7 June 2009 referendum from Statistics Denmark’s revised nationwide count. Use legally counted weekdays for constitutional time windows expressed in working days. The source text delegates detailed electoral rules to statute. [Statistics Denmark’s revised count](https://www.dst.dk/valg/Valg1191213/valgopg/valgopgHL.htm)

## Scope of verification

The rule base is a first-pass formalization of the enacted text. In open-textured clauses, it takes facts such as whether the public interest required a taking, whether a derogation was legally applicable, and whether compensation was full as inputs. Administrative practice, judicial doctrine, and implementing statutes such as the Elections Act enter only as supplied conditions. The succession rules take dynasty membership, family relationships, and eligibility as case facts. The formal proofs apply to the model and its inputs. Establishing correspondence with Danish constitutional doctrine requires independent legal review.

## Sources

- [Danmarks Riges Grundlov, Act No. 169 of 5 June 1953](https://www.retsinformation.dk/eli/lta/1953/169)
- [The Danish Government’s full Danish text](https://regeringen.dk/grundloven/)
- [Folketinget’s annotated Danish text](https://www.ft.dk/da/dokumenter/bestil-publikationer/publikationer/grundloven/danmarks-riges-grundlov)
- [Consolidated Act of Succession with the 2009 amendment](https://www.retsinformation.dk/eli/lta/2009/847/pdf)
- [Folketinget’s English translation](https://www.thedanishparliament.dk/-/media/sites/ft/pdf/publikationer/the-constitutional-act-of-denmark.pdf)
- [Lean installation instructions](https://lean-lang.org/install/manual/)
