// Eén PDF van de hele site, in de volgorde van de zijbalk in `sjabloon.typ`.
// Los van de HTML-bundle: een label mag in één compilatie maar één keer bestaan.
// `--input bundel=1` zet `toon` uit, zodat een geïmporteerde pagina niet nog
// een keer zichzelf zet. `--input boek=1` laat `naar` naar labels verwijzen.
#import "@local/firda-template:0.4.2": firda-document
#import "/src/sjabloon.typ": hoofdstuk, site
#import "index.typ": titel as titel-start, inhoud as inhoud-start
#import "jaren/sd1.typ": titel as titel-sd1, inhoud as inhoud-sd1
#import "jaren/sd2.typ": titel as titel-sd2, inhoud as inhoud-sd2
#import "reeksen/voorbeeld/index.typ": titel as titel-voorbeeld, inhoud as inhoud-voorbeeld
#import "reeksen/voorbeeld/handout.typ": titel as titel-handout, inhoud as inhoud-handout
#import "projectdocumentatie/index.typ": titel as titel-docs, inhoud as inhoud-docs
#import "projectdocumentatie/projectplan.typ": titel as titel-plan, inhoud as inhoud-plan
#import "projectdocumentatie/functioneel-ontwerp.typ": titel as titel-fo, inhoud as inhoud-fo
#import "projectdocumentatie/technisch-ontwerp.typ": titel as titel-to, inhoud as inhoud-to
#import "projectdocumentatie/testplan.typ": titel as titel-tp, inhoud as inhoud-tp
#import "projectdocumentatie/testcases.typ": titel as titel-tc, inhoud as inhoud-tc
#import "projectdocumentatie/testrapport.typ": titel as titel-tr, inhoud as inhoud-tr
#import "projectdocumentatie/acceptatietestcases.typ": titel as titel-atc, inhoud as inhoud-atc
#import "projectdocumentatie/acceptatietestrapport.typ": titel as titel-atr, inhoud as inhoud-atr
#import "projectdocumentatie/reflectieverslag.typ": titel as titel-refl, inhoud as inhoud-refl
#import "presentaties/index.typ": titel as titel-pres, inhoud as inhoud-pres
#import "projectopdrachten/index.typ": titel as titel-opdr, inhoud as inhoud-opdr

// Cover uit firda-document. De eigen inhoudsopgave staat uit: die zou elke
// h3 meenemen en de titel als hoofdstuk nummeren. Diepte 2 houden we zelf.
#show: firda-document.with(
  title: site.titel,
  subtitle: site.beschrijving,
  authors: site.auteurs,
  lang: site.taal,
  cover: true,
  outline: false,
  pagebreak-h1: false,
  heading-numbering: "1.",
)

#[
  #set heading(numbering: none)
  #outline(title: [Inhoudsopgave], depth: 2)
]

#hoofdstuk("index", titel-start, inhoud-start)
#hoofdstuk("jaren/sd1", titel-sd1, inhoud-sd1)
#hoofdstuk("jaren/sd2", titel-sd2, inhoud-sd2)
#hoofdstuk("reeksen/voorbeeld/index", titel-voorbeeld, inhoud-voorbeeld)
#hoofdstuk("reeksen/voorbeeld/handout", titel-handout, inhoud-handout)
#hoofdstuk("projectdocumentatie/index", titel-docs, inhoud-docs)
#hoofdstuk("projectdocumentatie/projectplan", titel-plan, inhoud-plan)
#hoofdstuk("projectdocumentatie/functioneel-ontwerp", titel-fo, inhoud-fo)
#hoofdstuk("projectdocumentatie/technisch-ontwerp", titel-to, inhoud-to)
#hoofdstuk("projectdocumentatie/testplan", titel-tp, inhoud-tp)
#hoofdstuk("projectdocumentatie/testcases", titel-tc, inhoud-tc)
#hoofdstuk("projectdocumentatie/testrapport", titel-tr, inhoud-tr)
#hoofdstuk("projectdocumentatie/acceptatietestcases", titel-atc, inhoud-atc)
#hoofdstuk("projectdocumentatie/acceptatietestrapport", titel-atr, inhoud-atr)
#hoofdstuk("projectdocumentatie/reflectieverslag", titel-refl, inhoud-refl)
#hoofdstuk("presentaties/index", titel-pres, inhoud-pres)
#hoofdstuk("projectopdrachten/index", titel-opdr, inhoud-opdr)
