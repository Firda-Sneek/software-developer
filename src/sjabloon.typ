// Een pagina is zelf een document, zodat Tinymist hem los kan previewen.
// Bij `typst compile --input bundel=1` slaat `toon` die preview over en
// maakt `plaats` per pagina een HTML-bestand en een PDF.

#let site = toml("/site.toml")

#let navigatie = (
  ("index", "Start"),
  ("jaren/sd1", "SD1"),
  ("jaren/sd2", "SD2"),
  ("reeksen/voorbeeld/index", "Voorbeeldreeks"),
  ("projectdocumentatie/index", "Projectdocumentatie"),
  ("presentaties/index", "Presentaties"),
  ("projectopdrachten/index", "Projectopdrachten"),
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

#let nav-van(pad) = html.elem(
  "nav",
  navigatie
    .map(item => {
      let (doel, naam) = item
      let href = rel-naar(pad, doel)
      if pad == doel {
        html.elem("a", attrs: (href: href, aria-current: "page"), naam)
      } else {
        link(href, naam)
      }
    })
    .join(),
)

#let html-pagina(titel, lichaam, pad, met-pdf) = {
  let wortel = "../" * (pad.split("/").len() - 1)
  html.elem("html", attrs: (lang: site.taal))[
    #html.elem("head")[
      #html.elem("meta", attrs: (charset: "utf-8"))
      #html.elem("meta", attrs: (name: "viewport", content: "width=device-width, initial-scale=1"))
      #html.elem("meta", attrs: (name: "description", content: site.beschrijving))
      #html.elem("title", titel)
      #html.elem("link", attrs: (rel: "stylesheet", href: wortel + "site.css"))
    ]
    #html.elem("body")[
      #html.elem("header")[
        #html.elem("a", attrs: (href: rel-naar(pad, "index")))[
          #html.elem("img", attrs: (src: wortel + "firda-logo.svg", alt: "Firda"))
        ]
        #html.elem("p", attrs: (class: "merk"))[
          #link(rel-naar(pad, "index"))[#site.titel]
        ]
        #nav-van(pad)
        #if met-pdf {
          html.elem("p", attrs: (class: "pdf"))[
            #link(pad.split("/").last() + ".pdf")[PDF]
          ]
        }
      ]
      // Typst zet een heading in HTML een niveau lager. Zelf de tag kiezen
      // houdt de paginatitel op h1 en de koppen daaronder op h2, h3, …
      #html.elem("main")[
        #show heading: it => html.elem("h" + str(it.level), it.body)
        #heading(level: 1, titel)
        #lichaam
      ]
    ]
  ]
}

#let pdf-pagina(titel, lichaam) = [
  #set document(title: titel, author: site.auteurs, description: site.beschrijving)
  #set page(paper: "a4", margin: 2cm, numbering: "1")
  #set text(lang: site.taal, size: 11pt, font: "Libertinus Serif")
  #set par(leading: 0.75em)
  #set heading(numbering: none)
  #show heading.where(level: 1): set text(size: 20pt)
  #show heading.where(level: 2): set text(size: 16pt)
  #show link: set text(fill: rgb("#3a5757"))
  #counter(heading).update(0)
  #image("/assets/firda-logo.svg", width: 3.4cm, alt: "Firda")
  #heading(level: 1, titel)
  #lichaam
]

#let pagina(titel, lichaam, pad: "index", met-pdf: true) = context {
  if target() == "html" {
    html-pagina(titel, lichaam, pad, met-pdf)
  } else {
    pdf-pagina(titel, lichaam)
  }
}

#let toon(titel, lichaam, pad, met-pdf: true) = {
  if sys.inputs.at("bundel", default: none) == none {
    pagina(titel, lichaam, pad: pad, met-pdf: met-pdf)
  }
}

#let plaats(pad, titel, lichaam, met-pdf: true) = {
  let html = document(
    pad + ".html",
    title: titel,
    author: site.auteurs,
    description: site.beschrijving,
  )[
    #pagina(titel, lichaam, pad: pad, met-pdf: met-pdf)
  ]
  if met-pdf {
    html + document(
      pad + ".pdf",
      title: titel,
      author: site.auteurs,
      description: site.beschrijving,
    )[
      #pagina(titel, lichaam, pad: pad, met-pdf: met-pdf)
    ]
  } else {
    html
  }
}

#let assets() = [
  #asset("site.css", read("/assets/site.css", encoding: none))
  #asset("firda-logo.svg", read("/assets/firda-logo.svg", encoding: none))
  #for naam in lettertypen {
    asset("fonts/" + naam, read("/assets/fonts/" + naam, encoding: none))
  }
]

// Kop met een anker. Het anker bestaat één keer: een id in HTML, een label in PDF.
#let kop(niveau, tekst, id: none) = context {
  if id != none and target() == "html" {
    html.elem("h" + str(niveau), attrs: (id: id), tekst)
  } else if id != none {
    [#heading(level: niveau, tekst)#label(id)]
  } else {
    heading(level: niveau, tekst)
  }
}

#let anker(id, tekst) = context {
  if target() == "html" {
    link("#" + id, tekst)
  } else {
    link(label(id), tekst)
  }
}

// Link naar een andere pagina. `rel` is relatief, zonder extensie, optioneel met `#anker`.
#let naar(rel, tekst) = context {
  let delen = rel.split("#")
  let bestand = delen.first() + if target() == "html" { ".html" } else { ".pdf" }
  let doel = if target() == "html" and delen.len() > 1 {
    bestand + "#" + delen.at(1)
  } else {
    bestand
  }
  link(doel, tekst)
}

#let bijschrift(id, tekst) = context {
  let regel = emph(tekst)
  if target() == "html" {
    html.elem("p", attrs: (id: id, class: "bijschrift"), regel)
  } else {
    [#regel#label(id)]
  }
}

#let noot(lichaam) = context {
  if target() == "html" {
    html.elem("aside", attrs: (class: "noot"), lichaam)
  } else {
    block(
      inset: (left: 1em, y: 0.6em),
      stroke: (left: 3pt + rgb("#3a5757")),
      fill: rgb("#f2f5f3"),
      lichaam,
    )
  }
}
