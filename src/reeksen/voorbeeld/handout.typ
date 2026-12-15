#import "/src/sjabloon.typ": toon

#let titel = "Voorbeeldhandout"
#let inhoud = [
  Dit is een placeholder-handout om te bewijzen dat voorbeeldcode uit de map voorbeelden in de pagina komt. Geen lesinhoud.

  Afdrukken doe je via de PDF. Kijk voor de nieuwste versie op deze pagina.

  De code hieronder komt uit een bronbestand in `voorbeelden/`, niet uit een kopie in deze pagina.

  #raw(
    read("/voorbeelden/voorbeeld/hello/src/main/kotlin/voorbeeld/Hello.kt"),
    lang: "kotlin",
    block: true,
  )
]

#toon(titel, inhoud, "reeksen/voorbeeld/handout")
