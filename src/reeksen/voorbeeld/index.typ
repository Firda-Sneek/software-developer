#import "/src/sjabloon.typ": naar, toon

#let titel = "Voorbeeldreeks"
#let inhoud = [
  Dit is een placeholder-reeks om de mapstructuur en de build te bewijzen. Hier komt later echte lesinhoud.

  Bij deze placeholder hoort een #naar("handout")[voorbeeldhandout].
]

#toon(titel, inhoud, "reeksen/voorbeeld/index")
