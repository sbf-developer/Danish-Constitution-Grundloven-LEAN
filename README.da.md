# Danmarks Riges Grundlov i Lean 4

[English README](README.md) · [Danske og engelske modelnoter](MODEL-NOTES.md)

Projektet modellerer alle 89 paragraffer i grundloven af 1953 og alle syv paragraffer i tronfølgeloven. Hver regel angiver den danske forskrift, paragraf og eventuelt stykke. Regeltekster og faktumbeskrivelser findes på både dansk og engelsk.

## Kør modellen

Åbn en terminal i projektmappen med Lean og Elan installeret. Projektet bruger Lean 4.19.0 og kræver ingen eksterne Lean-pakker.

```powershell
lake build
lake env lean --run Main.lean da list
lake env lean --run Main.lean da section 73
lake env lean --run Main.lean da check 73 section73.da.facts
lake env lean --run Main.lean da succession section 5
```

`section` viser den enkelte regels kildehenvisning samt de faste faktum-ID'er. Sagsfiler accepterer ID'er og faktumbeskrivelser på begge sprog. Værdierne `sand` og `falsk` svarer til `true` og `false`. Sæt `da` før kommandoen for dansk visning.

Ved direkte brug i Lean indlæser `parseCase` sagens tekst. Brug de faste ID'er som nøgler, hvis sagsoplysningerne opbygges direkte med `supplied`.

I eksempelsagen står det åbent, om almenvellet kræver ekspropriationen. Derfor er resultatet **uafklaret**. Tilføj eksempelvis `Almenvellet kræver ekspropriationen = sand` eller `fact.public-interest-requires-expropriation = sand`, når det forhold er afklaret. Angiv hvert faktum én gang, og udelad uafklarede forhold.

- **Underbygget** betyder, at reglen finder anvendelse, og at udsagnet er sandt i den angivne sag.
- **Modsagt** betyder, at reglen finder anvendelse, og at udsagnet er falsk i den angivne sag.
- **Finder ikke anvendelse** betyder, at reglens betingelse for anvendelse er falsk.
- **Uafklaret** betyder, at sagens oplysninger ikke afgør, om reglen finder anvendelse, eller om udsagnet er sandt.

## Hvad prøverne kontrollerer

`lake build` kontrollerer dækningen af paragraffer og stykker, oversættelser og kildehenvisninger. Prøverne læser hvert faktum under dets danske navn, engelske navn og faste ID og kontrollerer, at alle tre giver de samme sagsoplysninger. Prøverne omfatter også stemmegrænser, Folketingets beslutningsdygtighed, frister og kravet om uændret tekst ved grundlovsændring.

Den vedtagne danske ordlyd er fortolkningsgrundlaget. Modellens formuleringer forklarer, hvordan bestemmelserne er omsat til regler. [Modelnoterne](MODEL-NOTES.md) viser, hvilke retlige og faktiske vurderinger brugeren skal angive. En vurdering af overensstemmelsen med dansk statsret kræver en selvstændig juridisk gennemgang.

[Grundloven](https://www.retsinformation.dk/eli/lta/1953/169) · [Tronfølgeloven](https://www.retsinformation.dk/eli/lta/2009/847/pdf)
