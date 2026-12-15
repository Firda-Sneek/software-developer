// Een pagina is zelf een document, zodat Tinymist hem los kan previewen.
// Bij `typst compile --input bundel=1` slaat `toon` die preview over.
// `plaats` schrijft alleen HTML. De ene PDF van de hele site is `src/boek.typ`.

#import "@local/firda-template:0.4.2": firda-callout, firda-template

#let site = toml("/site.toml")

// De zijbalk is de inhoudsopgave. Een knoop zonder `pad` is een groepskop,
// geen pagina. De volgorde is dezelfde als de hoofdstukken in `src/boek.typ`.
#let inhoudsopgave = (
  (pad: "index", titel: "Start"),
  (
    titel: "Jaren",
    kinderen: (
      (pad: "jaren/sd1", titel: "SD1"),
      (pad: "jaren/sd2", titel: "SD2"),
    ),
  ),
  (
    titel: "Reeksen",
    kinderen: (
      (
        pad: "reeksen/voorbeeld/index",
        titel: "Voorbeeldreeks",
        kinderen: ((pad: "reeksen/voorbeeld/handout", titel: "Handout"),),
      ),
    ),
  ),
  (
    pad: "projectdocumentatie/index",
    titel: "Projectdocumentatie",
    kinderen: (
      (pad: "projectdocumentatie/projectplan", titel: "Projectplan"),
      (pad: "projectdocumentatie/functioneel-ontwerp", titel: "Functioneel ontwerp"),
      (pad: "projectdocumentatie/technisch-ontwerp", titel: "Technisch ontwerp"),
      (pad: "projectdocumentatie/testplan", titel: "Testplan"),
      (pad: "projectdocumentatie/testcases", titel: "Testcases"),
      (pad: "projectdocumentatie/testrapport", titel: "Testrapport"),
      (pad: "projectdocumentatie/acceptatietestcases", titel: "Acceptatie testcases"),
      (pad: "projectdocumentatie/acceptatietestrapport", titel: "Acceptatie testrapport"),
      (pad: "projectdocumentatie/reflectieverslag", titel: "Reflectieverslag"),
    ),
  ),
  (pad: "presentaties/index", titel: "Presentaties"),
  (pad: "projectopdrachten/index", titel: "Projectopdrachten"),
)

#let lettertypen = (
  "WorkSans-Light.woff2",
  "WorkSans-Regular.woff2",
  "WorkSans-Italic.woff2",
  "WorkSans-Medium.woff2",
  "WorkSans-SemiBold.woff2",
  "WorkSans-Bold.woff2",
  "WorkSans-BoldItalic.woff2",
  "LibertinusSerif-Regular.woff2",
)

// Volgorde is de cascade: basis, Firda, daarna alleen de documentatie-opbouw.
#let stijlbladen = (
  "css/basis.css",
  "css/firda.css",
  "css/documentatie.css",
)

// Koppen van de huidige pagina. `kop` vult deze staat; de rechterkolom leest
// haar ná de tekst. Een query op heading mist ze, omdat HTML geen heading
// meer is maar een h-element. Een gedeeld label mag niet: in een bundle
// bestaat een label maar één keer.
#let koppen-staat = state("op-deze-pagina", ())

// Pad van het hoofdstuk dat nu gezet wordt, alleen tijdens de boek-compilatie.
#let pagina-pad = state("pagina-pad", "index")

// Relatief HTML-pad van de pagina `van` naar de pagina `doel` (pad zonder extensie).
#let rel-naar(van, doel) = {
  let van-delen = van.split("/")
  let dir = if van-delen.len() <= 1 { () } else { van-delen.slice(0, -1) }
  let doel-delen = doel.split("/")
  let i = 0
  while i < dir.len() and i < doel-delen.len() and dir.at(i) == doel-delen.at(i) {
    i = i + 1
  }
  let omhoog = dir.len() - i
  let rest = doel-delen.slice(i)
  "../" * omhoog + rest.join("/") + ".html"
}

// `rel` (zoals `naar` hem krijgt) oplossen tegen het hoofdstukpad `van`.
#let los-op(van, rel) = {
  let delen = rel.split("#")
  let bestand = delen.first()
  let anker = if delen.len() > 1 { delen.at(1) } else { none }
  let van-delen = van.split("/")
  let dir = if van-delen.len() <= 1 { () } else { van-delen.slice(0, -1) }
  let acc = dir
  for deel in bestand.split("/") {
    if deel == ".." {
      acc = if acc.len() == 0 { () } else { acc.slice(0, -1) }
    } else if deel != "." and deel != "" {
      acc = acc + (deel,)
    }
  }
  (pad: acc.join("/"), anker: anker)
}

#let hoofdstuk-label(pad) = label("p-" + pad.replace("/", "-"))

#let bevat(knoop, pad) = {
  if knoop.at("pad", default: none) == pad {
    return true
  }
  for kind in knoop.at("kinderen", default: ()) {
    if bevat(kind, pad) {
      return true
    }
  }
  false
}

#let nav-item(knoop, pad) = {
  let doel = knoop.at("pad", default: none)
  let kinderen = knoop.at("kinderen", default: ())
  let open = bevat(knoop, pad)
  let koppeling = if doel == none {
    html.elem("span", attrs: (class: "groep"), knoop.titel)
  } else if doel == pad {
    html.elem("a", attrs: (href: rel-naar(pad, doel), aria-current: "page"), knoop.titel)
  } else {
    html.elem("a", attrs: (href: rel-naar(pad, doel)), knoop.titel)
  }
  let onder = if open and kinderen.len() > 0 {
    html.elem("ul", kinderen.map(kind => nav-item(kind, pad)).join())
  } else {
    []
  }
  html.elem("li", koppeling + onder)
}

#let nav-lijst(pad) = html.elem(
  "ul",
  inhoudsopgave.map(knoop => nav-item(knoop, pad)).join(),
)

#let verzamel(knoop) = {
  let doel = knoop.at("pad", default: none)
  let hier = if doel != none { ((doel, knoop.titel),) } else { () }
  let onder = knoop.at("kinderen", default: ()).map(verzamel).join()
  hier + onder
}

#let plat = inhoudsopgave.map(verzamel).join()

#let kruimel-pad(knoop, pad) = {
  let doel = knoop.at("pad", default: none)
  if doel == pad {
    return ((doel, knoop.titel),)
  }
  for kind in knoop.at("kinderen", default: ()) {
    let sub = kruimel-pad(kind, pad)
    if sub != none {
      return ((doel, knoop.titel),) + sub
    }
  }
  none
}

#let kruimels-van(pad) = {
  for knoop in inhoudsopgave {
    let sub = kruimel-pad(knoop, pad)
    if sub != none {
      return sub
    }
  }
  ()
}

#let kruimels(pad) = {
  let spoor = kruimels-van(pad)
  if spoor.len() == 0 {
    return []
  }
  html.elem("nav", attrs: (class: "kruimels", aria-label: "Broodkruimels"))[
    #html.elem(
      "ol",
      spoor
        .enumerate()
        .map(paar => {
          let i = paar.at(0)
          let doel = paar.at(1).at(0)
          let naam = paar.at(1).at(1)
          let laatste = i + 1 == spoor.len()
          let binnen = if laatste or doel == none {
            html.elem("span", naam)
          } else {
            html.elem("a", attrs: (href: rel-naar(pad, doel)), naam)
          }
          html.elem("li", binnen)
        })
        .join(),
    )
  ]
}

#let buren(pad) = {
  let i = plat.position(item => item.at(0) == pad)
  (
    vorige: if i != none and i > 0 { plat.at(i - 1) } else { none },
    volgende: if i != none and i + 1 < plat.len() { plat.at(i + 1) } else { none },
  )
}

#let einde-link(pad, relatie, item) = {
  let doel = item.at(0)
  let naam = item.at(1)
  let label = if relatie == "prev" [Vorige] else [Volgende]
  html.elem("a", attrs: (href: rel-naar(pad, doel), rel: relatie))[
    #html.elem("span", label)
    #html.elem("span", naam)
  ]
}

#let pagina-einde(pad) = {
  let paar = buren(pad)
  if paar.vorige == none and paar.volgende == none {
    return []
  }
  html.elem("nav", attrs: (class: "pagina-einde", aria-label: "Vorige en volgende"))[
    #if paar.vorige != none { einde-link(pad, "prev", paar.vorige) }
    #if paar.volgende != none { einde-link(pad, "next", paar.volgende) }
  ]
}

// Staat na de tekst in het document, zodat `get` de koppen van deze pagina ziet.
// CSS zet de kolom visueel rechts.
#let op-deze-pagina() = context {
  let items = koppen-staat.get()
  if items.len() == 0 {
    return []
  }
  html.elem("aside", attrs: (class: "op-deze-pagina", aria-label: "Op deze pagina"))[
    #html.elem("p", [Op deze pagina])
    #html.elem(
      "ul",
      items
        .map(item => {
          let niveau = item.at(0)
          let tekst = item.at(1)
          let id = item.at(2)
          html.elem(
            "li",
            attrs: (data-niveau: str(niveau)),
            html.elem("a", attrs: (href: "#" + id), tekst),
          )
        })
        .join(),
    )
  ]
}

#let html-pagina(titel, lichaam, pad) = {
  let wortel = "../" * (pad.split("/").len() - 1)
  html.elem("html", attrs: (lang: site.taal))[
    #html.elem("head")[
      #html.elem("meta", attrs: (charset: "utf-8"))
      #html.elem("meta", attrs: (name: "viewport", content: "width=device-width, initial-scale=1"))
      #html.elem("meta", attrs: (name: "description", content: site.beschrijving))
      #html.elem("title", titel)
      #for blad in stijlbladen {
        html.elem("link", attrs: (rel: "stylesheet", href: wortel + blad))
      }
    ]
    #html.elem("body")[
      #html.elem("header")[
        #html.elem("a", attrs: (href: rel-naar(pad, "index")))[
          #html.elem("img", attrs: (src: wortel + "firda-logo.svg", alt: "Firda"))
        ]
        #html.elem("form", attrs: (class: "zoek", role: "search"))[
          #html.elem("input", attrs: (
            id: "zoekveld",
            type: "search",
            placeholder: "Zoeken",
            aria-label: "Zoeken",
            autocomplete: "off",
            data-index: wortel + "zoekindex.json",
            data-wortel: wortel,
          ))
          #html.elem("ul", attrs: (class: "zoek-resultaten", hidden: "hidden"))
        ]
      ]
      #html.elem("div", attrs: (class: "docs"))[
        #html.elem("nav", attrs: (aria-label: "Inhoud"))[
          #html.elem("p")[
            #link(rel-naar(pad, "index"))[#site.titel]
          ]
          #nav-lijst(pad)
          #html.elem("p", attrs: (class: "download"))[
            #link(wortel + "software-developer.pdf")[Download PDF]
          ]
        ]
        // Typst zet een heading in HTML een niveau lager. Zelf de tag kiezen
        // houdt de paginatitel op h1 en de koppen daaronder op h2, h3, …
        // Niet ook het HTML-sjabloon van firda-template: dat schuift nog een
        // niveau op en zet er een firda-nr bij.
        #html.elem("main")[
          #kruimels(pad)
          #show heading: it => html.elem("h" + str(it.level), it.body)
          #heading(level: 1, titel)
          #koppen-staat.update(())
          #lichaam
          #pagina-einde(pad)
        ]
        #op-deze-pagina()
      ]
      #html.elem("footer")[
        #html.elem("p", site.beschrijving)
      ]
      #html.elem("script", attrs: (src: wortel + "zoek.js"))
    ]
  ]
}

// PDF via firda-template, alleen als Tinymist één pagina previewt.
// Geen hoofdstukpagina en geen kopnummers: een sitepagina is geen leshoofdstuk.
// Het template geldt alleen hier. Op de HTML-tak zou het de kopniveaus verschuiven.
// De gebundelde PDF zet het template zelf, in `src/boek.typ`.
#let pdf-pagina(titel, lichaam) = [
  #show: firda-template.with(
    title: titel,
    authors: site.auteurs,
    lang: site.taal,
    pagebreak-h1: false,
    heading-numbering: none,
  )
  #counter(heading).update(0)
  #heading(level: 1, titel)
  #lichaam
]

#let toon(titel, lichaam, pad) = {
  if sys.inputs.at("bundel", default: none) == none {
    context if target() == "html" {
      html-pagina(titel, lichaam, pad)
    } else {
      pdf-pagina(titel, lichaam)
    }
  }
}

#let plaats(pad, titel, lichaam) = document(
  pad + ".html",
  title: titel,
  author: site.auteurs,
  description: site.beschrijving,
)[
  #html-pagina(titel, lichaam, pad)
]

// Eén hoofdstuk in de gebundelde PDF. Het pad wordt gezet vóór de tekst,
// zodat `naar` een relatieve link naar een label in dit document kan maken.
#let hoofdstuk(pad, titel, lichaam) = [
  #pagebreak(weak: true)
  #pagina-pad.update(pad)
  #heading(level: 1, titel)#hoofdstuk-label(pad)
  #lichaam
]

#let assets() = [
  #for blad in stijlbladen {
    asset(blad, read("/assets/" + blad, encoding: none))
  }
  #asset("firda-logo.svg", read("/assets/firda-logo.svg", encoding: none))
  #asset("zoek.js", read("/assets/zoek.js", encoding: none))
  #for naam in lettertypen {
    asset("fonts/" + naam, read("/assets/fonts/" + naam, encoding: none))
  }
]

// Kop met een anker. Het anker bestaat één keer: een id in HTML, een label in PDF.
// Niveau 2 en 3 gaan ook de rechterkolom in.
#let kop(niveau, tekst, id: none) = [
  #if id != none and niveau >= 2 {
    koppen-staat.update(lijst => lijst + ((niveau, tekst, id),))
  }
  #context {
    if id != none and target() == "html" {
      html.elem("h" + str(niveau), attrs: (id: id), tekst)
    } else if id != none {
      [#heading(level: niveau, tekst)#label(id)]
    } else {
      heading(level: niveau, tekst)
    }
  }
]

#let anker(id, tekst) = context {
  if target() == "html" {
    link("#" + id, tekst)
  } else {
    link(label(id), tekst)
  }
}

// Link naar een andere pagina. `rel` is relatief, zonder extensie, optioneel met `#anker`.
// In het boek wordt dat een label: de losse pagina-PDF's bestaan daar niet.
#let naar(rel, tekst) = context {
  let delen = rel.split("#")
  let anker = if delen.len() > 1 { delen.at(1) } else { none }
  if target() == "html" {
    let bestand = delen.first() + ".html"
    let doel = if anker != none { bestand + "#" + anker } else { bestand }
    link(doel, tekst)
  } else if sys.inputs.at("boek", default: none) != none {
    let opgelost = los-op(pagina-pad.get(), rel)
    if opgelost.anker != none {
      link(label(opgelost.anker), tekst)
    } else {
      link(hoofdstuk-label(opgelost.pad), tekst)
    }
  } else {
    link(delen.first() + ".pdf", tekst)
  }
}

#let bijschrift(id, tekst) = context {
  let regel = emph(tekst)
  if target() == "html" {
    html.elem("p", attrs: (id: id, class: "bijschrift"), regel)
  } else {
    [#regel#label(id)]
  }
}

// Kader. HTML: aside met data-type, zodat firda.css het label en de rand zet.
// PDF: het kader van firda-template.
#let noot(lichaam) = firda-callout(soort: "info", lichaam)
