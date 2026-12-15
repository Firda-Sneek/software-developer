#import "/src/sjabloon.typ": naar, toon

#let titel = "Pagina niet gevonden"
#let inhoud = [
  Deze pagina bestaat niet (meer). Ga terug naar de #naar("index")[startpagina] en kijk daar voor de nieuwste versie.
]

#toon(titel, inhoud, "404", met-pdf: false)
