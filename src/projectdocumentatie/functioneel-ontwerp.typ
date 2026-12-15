#import "/src/sjabloon.typ": kop, naar, toon

#let titel = "Functioneel ontwerp"
#let inhoud = [
  Dit document is geschreven voor studenten Software Developer aan Firda Sneek.
  Het omschrijft hoe een functioneel ontwerp eruit moet zien.
  Dit is het vervolg op de serie voor projectdocumentatie zie #naar("projectplan")[het projectplan] voor de eerste in de serie.

  De kopjes in dit document zijn de kopjes die horen in het functioneel ontwerp.
  Die zijn dus één op één over te nemen.
  De begeleidende tekst is de uitleg wat er in jouw document moet komen te staan in dat kopje.

  == Inleiding

  In de inleiding geef je aan waar het functieontwerp over gaat.
  Je legt uit wat de aanleiding is voor het project en waarom een functioneel ontwerp nodig is.
  Beschrijf kort de opdrachtgever, het probleem dat opgelost moet worden en de context waarin het systeem gebruikt gaat worden.
  Benoem hier ook eerder geschreven documenten zodat de lezer weet dat deze eerder zijn geschreven en dat die gelezen moeten zijn voordat dit document aan de orde komt.

  Het is belangrijk dat je niet meteen in technische details duikt.
  Begin met de zakelijke en gebruikerskant van het probleem.
  Leg uit welke behoefte er is, welke processen nu moeizaam of onoverzichtelijk verlopen en waarom een nieuwe oplossing waarde toevoegt.

  == Analyse huidige situatie

  In dit hoofdstuk beschrijf je hoe de situatie er nu uitziet.
  Je laat zien welke processen, gegevens en systemen op dit moment gebruikt worden.
  Dit geeft een goed beeld van de huidige werkwijze en maakt de verbeterpunten zichtbaar.

  Bij het schrijven van deze analyse is het belangrijk om te kijken naar de praktijk, niet alleen naar een theoretisch systeem.
  Gebruik de informatie die je hebt verzameld tijdens je onderzoek, gesprekken met de opdrachtgever en observaties van de huidige situatie.

  === Informatieverwerking

  Beschrijf hier welke informatie nu wordt verzameld, verwerkt, opgeslagen en uitgewisseld.
  Kijk naar de belangrijkste gegevens die relevant zijn voor het proces, zoals klantinformatie, factuurgegevens, taken, statusinformatie of bestandsstroom.

  Leg uit:

  - welke informatie wordt gebruikt;
  - waar die informatie vandaan komt;
  - wie deze informatie in de praktijk verwerkt;
  - welke handelingen worden gedaan met die informatie;
  - waar bottlenecks of fouten ontstaan.

  Je kunt dit beschrijven in alinea's, maar een kleine tabel met gegevensstromen kan een helder overzicht geven.
  Een andere manier om dit weer te geven is een organogram.
  Een organogram is een diagram dat weergeeft hoe een bedrijfsstructuur eruit ziet.
  De bedoeling is dat de lezer begrijpt hoe de informatie nu door het systeem of de organisatie stroomt.

  === Applicaties

  Beschrijf welke applicaties of systemen nu worden gebruikt om de taken uit te voeren.
  Noem de belangrijkste tools, hun functie en waar ze overlap of problemen geven.

  Leg uit:

  - welke applicaties gebruikt worden;
  - wat de rol van elke applicatie is;
  - welke functies al beschikbaar zijn;
  - waar applicaties niet goed samenwerken;
  - welke handmatige stappen nog nodig zijn.

  De focus ligt hier op de functionele situatie: welke software wordt gebruikt en wat kan of kan niet.
  Je beschrijft dus niet alleen de tools zelf, maar ook de impact daarvan op de werkprocessen.

  === Infrastructuur

  Beschrijf hier de technische omgeving waarin de huidige processen draaien.
  Dat kan gaan over computers, netwerk, opslag, koppelingen, servers, cloudoplossingen, apparaten of externe diensten.
  Je kan hiermee veel niet-functionele eisen voor jouw te bouwen systeem ophalen.

  Je benoemt bijvoorbeeld:

  - welke hardware of servers worden gebruikt;
  - hoe data wordt opgeslagen;
  - of er koppelingen met andere systemen zijn;
  - welke beperkingen er zijn in beschikbaarheid, beveiliging of schaalbaarheid;
  - welke infrastructuurproblemen de huidige manier van werken bemoeilijken.

  Het doel is om te laten zien dat je niet alleen kijkt naar de functionaliteit, maar ook naar de onderliggende omgeving waarin het systeem moet functioneren.

  == Analyse gewenste situatie

  In dit hoofdstuk beschrijf je hoe de situatie er na implementatie uit moet zien.
  Je zet de huidige problemen om in een concreet gewenst beeld van het systeem.
  De gewenste situatie moet logisch voortkomen uit de analyse van de huidige situatie.

  Het is belangrijk dat je hierbij niet alleen beschrijft wat er technisch gebouwd moet worden, maar ook wat gebruikers in de praktijk willen kunnen doen.
  Je maakt onderscheid tussen de gewenste processen, informatiestromen, applicaties en infrastructuur.

  === Requirements

  Hier geef je een overzicht van de eisen aan het te bouwen systeem.
  Een requirement beschrijft wat het systeem moet kunnen doen of welke voorwaarden gelden.

  Je maakt meestal onderscheid tussen:

  - functionele requirements: wat het systeem moet kunnen;
  - niet-functionele requirements: kwaliteitseisen zoals snelheid, beveiliging, gebruiksvriendelijkheid, betrouwbaarheid of onderhoudbaarheid.

  Je kunt dit opbouwen met een tabel, bijvoorbeeld met kolommen voor ID, eis, type en prioriteit.
  Gebruik duidelijke, testbare formuleringen.
  Een requirement moet niet vaag zijn, maar concreet genoeg om later te kunnen toetsen.

  Voorbeelden van eisen zijn:

  - gebruikers kunnen inloggen met een rolgebaseerd account;
  - een medewerker kan een taak aanmaken en toewijzen;
  - het systeem toont een overzicht van openstaande taken;
  - het systeem reageert binnen een vaste tijdsduur bij gebruik;
  - alleen geautoriseerde gebruikers kunnen gevoelige gegevens inzien.

  === Informatieverwerking

  Beschrijf hier hoe de informatie in de gewenste situatie wordt verwerkt.
  Welke gegevens worden geregistreerd, aangepast, uitgelezen en gedeeld?
  Hoe verloopt de stroom van informatie tussen gebruikers, processen en systemen?

  Leg uit hoe de gewenste situatie de huidige problemen oplost.
  Bijvoorbeeld: gegevens worden centraal opgeslagen, statusupdates gebeuren automatisch, medewerkers krijgen juiste informatie op het juiste moment en er ontstaan minder handmatige fouten.

  Je kunt hier ook aandacht besteden aan:

  - beveiliging van gevoelige gegevens;
  - toegang tot gegevens voor verschillende rollen.

  Het doel is om te laten zien dat je de informatievoorziening goed hebt doordacht.

  Dit doe je door een use-case-diagram te maken voor het overzicht van alle informatie die in jouw systeem moet worden verwerkt.
  Vervolgens maak je voor elke use-case een use-case-tabel.

  === Applicaties

  Beschrijf hier welke applicaties of onderdelen het systeem in de gewenste situatie bevat.
  Je geeft een overzicht van de belangrijkste functionaliteiten die gebruikers kunnen uitvoeren en hoe deze met elkaar samenhangen.

  Beschrijf bijvoorbeeld:

  - welke schermen of pagina's er zijn;
  - welke gebruikersrollen er zijn;
  - welke acties een gebruiker kan uitvoeren;
  - welke interacties tussen onderdelen van het systeem plaatsvinden;
  - welke koppelingen met externe systemen nodig zijn.

  Je kunt hierbij denken aan gebruikersflow (Activiteitendiagrammen) of wireframes.
  Een duidelijk overzicht van de functionaliteiten maakt het ontwerp begrijpelijk voor opdrachtgever en beoordelaar.

  === Infrastructuur

  Beschrijf hier de technische inrichting van de gewenste situatie.
  Welke onderdelen zijn nodig om het systeem te laten werken en welke keuzes zijn gemaakt in de architectuur?

  Je kijkt hierbij naar:

  - de opbouw van het systeem;
  - server- of cloudomgeving;
  - opslag en back-up;
  - beveiliging en toegangscontroles;
  - integraties met bestaande systemen;
  - schaalbaarheid en onderhoudbaarheid.

  Het is belangrijk dat je hier niet alleen generieke termen gebruikt, maar dat je expliciet maakt hoe deze infrastructuur past bij de wensen van de opdrachtgever.

  == Consequenties

  In dit hoofdstuk beschrijf je welke gevolgen het nieuwe systeem heeft voor de organisatie en voor de technische omgeving.
  Je laat zien dat je niet alleen naar het product kijkt, maar ook naar de veranderingen die nodig zijn om het te laten werken.

  === Organisatorische consequenties

  Beschrijf welke veranderingen er binnen de organisatie optreden.
  Denk hierbij aan werkprocessen, verantwoordelijkheden, rollen, training, communicatie en gedrag.

  Leg uit:

  - wie nieuwe taken krijgt of bestaande taken wijzigt;
  - wat de invloed is op medewerkers en leidinggevenden;
  - welke zaken anders moeten worden georganiseerd;
  - of er bijscholing of instructie nodig is;
  - wat de impact is op de samenwerking en de verdeling van verantwoordelijkheden.

  De organisatorische consequenties laten zien dat het systeem niet alleen technisch werkt, maar ook past bij de manier waarop de organisatie functioneert.

  === Technische consequenties

  Beschrijf hier welke technische gevolgen het ontwerp heeft.
  Denk aan het moeten aanpassen van bestaande systemen, nieuwe interfaces, data-integraties, beveiligingsmaatregelen, migraties of onderhoud.

  Je beschrijft bijvoorbeeld:

  - welke bestaande applicaties moeten worden aangepast;
  - welke koppelingen moeten worden gebouwd;
  - welke risico's er zijn bij implementatie;
  - hoe data wordt gemigreerd of geconverteerd;
  - welke technische beslissingen zijn gemaakt en waarom.

  Het doel is om de lezer te laten zien dat je rekening hebt gehouden met de technische haalbaarheid van het ontwerp.

  == Kosten

  In dit hoofdstuk geef je een overzicht van de kosten die bij de realisatie van het project horen.
  Je maakt hierbij onderscheid tussen verschillende soorten kosten, zodat het duidelijk is wat de opdrachtgever verwacht.

  Beschrijf de kosten voor:

  - software en licenties;
  - hardware of hosting;
  - ontwikkel- en testwerk;
  - implementatie en training;
  - onderhoud en support.

  Je hoeft geen exacte offerte te geven, maar je moet wel laten zien dat je hebt nagedacht over de financiële consequenties van het ontwerp.
  Als dat passend is, kun je een globale kostenraming geven of een indicatie van het kostenplaatje op basis van risico's, duur en middelen.

  #kop(2, [Planning], id: "fo-planning")

  In de planning geef je aan hoe het werk uitgevoerd gaat worden.
  In je #naar("projectplan#pp-planning")[projectplan] heb je ook al een planning gemaakt.
  Na het schrijven van dit document zal er ongetwijfeld wat veranderd zijn.
  Hier kan je deze bijgestelde planning verwerken.
  Je maakt hierin duidelijk welke fases het project doorloopt en welke activiteiten in welke periode plaatsvinden.

  Een planning bevat vaak:

  - de belangrijkste fases van het project;
  - activiteiten per fase;
  - timing of doorlooptijd;
  - afhankelijke taken en milestones;
  - wie verantwoordelijk is voor welke onderdelen.

  Je kunt dit in een overzichtelijke tabel of als een korte planningstekst doen.
  Vaak wordt er ook gekozen om de planning via Github issues bij te houden.
  Als je daarvoor kiest is het wel belangrijk (voor school) dat je de taken kan exporteren in een format dat als document ingeleverd kan worden.
  De planning moet laten zien dat je realistisch bent over de uitvoering en dat je inzicht hebt in de volgorde van werk.

  Het is belangrijk dat de planning logisch is en past bij de scope van het project.
  Laat duidelijk zien welke onderdelen als eerste moeten worden afgerond om het project succesvol te kunnen realiseren.
]

#toon(titel, inhoud, "projectdocumentatie/functioneel-ontwerp")
