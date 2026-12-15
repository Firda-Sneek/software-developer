#import "/src/sjabloon.typ": naar, toon

#let titel = "Projectdocumentatie"
#let inhoud = [
  Dit hoofdstuk bundelt de handleidingen voor de projectdocumentatie die je als student Software Developer aan Firda Sneek bij het examen oplevert.
  Elke pagina is één document, in de volgorde waarin je ze schrijft.
  Per document staan de kopjes die erin horen, met uitleg wat je onder elk kopje schrijft.

  + #naar("projectplan")[Projectplan]
  + #naar("functioneel-ontwerp")[Functioneel ontwerp]
  + #naar("technisch-ontwerp")[Technisch ontwerp]
  + #naar("testplan")[Testplan]
  + #naar("testcases")[Testcases]
  + #naar("testrapport")[Testrapport]
  + #naar("acceptatietestcases")[Acceptatie testcases]
  + #naar("acceptatietestrapport")[Acceptatie testrapport]
  + #naar("reflectieverslag")[Reflectieverslag]

  Testcases tot en met reflectieverslag zijn nog niet uitgewerkt.
]

#toon(titel, inhoud, "projectdocumentatie/index")
