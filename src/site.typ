// Inhoudsopgave van de site. Een nieuwe pagina: importeer haar hier en roep `plaats` aan.
// De zijbalk en de PDF-hoofdstukken staan in `sjabloon.typ` en `boek.typ`.
#import "/src/sjabloon.typ": assets, plaats
#import "index.typ": titel as titel-start, inhoud as inhoud-start
#import "404.typ": titel as titel-404, inhoud as inhoud-404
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

#assets()
#plaats("index", titel-start, inhoud-start)
#plaats("404", titel-404, inhoud-404)
#plaats("jaren/sd1", titel-sd1, inhoud-sd1)
#plaats("jaren/sd2", titel-sd2, inhoud-sd2)
#plaats("reeksen/voorbeeld/index", titel-voorbeeld, inhoud-voorbeeld)
#plaats("reeksen/voorbeeld/handout", titel-handout, inhoud-handout)
#plaats("projectdocumentatie/index", titel-docs, inhoud-docs)
#plaats("projectdocumentatie/projectplan", titel-plan, inhoud-plan)
#plaats("projectdocumentatie/functioneel-ontwerp", titel-fo, inhoud-fo)
#plaats("projectdocumentatie/technisch-ontwerp", titel-to, inhoud-to)
#plaats("projectdocumentatie/testplan", titel-tp, inhoud-tp)
#plaats("projectdocumentatie/testcases", titel-tc, inhoud-tc)
#plaats("projectdocumentatie/testrapport", titel-tr, inhoud-tr)
#plaats("projectdocumentatie/acceptatietestcases", titel-atc, inhoud-atc)
#plaats("projectdocumentatie/acceptatietestrapport", titel-atr, inhoud-atr)
#plaats("projectdocumentatie/reflectieverslag", titel-refl, inhoud-refl)
#plaats("presentaties/index", titel-pres, inhoud-pres)
#plaats("projectopdrachten/index", titel-opdr, inhoud-opdr)
