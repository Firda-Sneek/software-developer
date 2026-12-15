#import "/src/sjabloon.typ": anker, bijschrift, kop, noot, toon

#let titel = "Projectplan"
#let inhoud = [
  Dit document is geschreven voor studenten Software Developer aan Firda Sneek.
  Het omschrijft hoe een projectplan eruit moet zien.

  De kopjes in dit document zijn de kopjes die horen in het projectplan.
  Die zijn dus één op één over te nemen.
  De begeleidende tekst is de uitleg wat er in jouw document moet komen te staan in dat kopje.

  #image(
    "/assets/project-management.jpg",
    alt: "Een hand legt gekleurde planningskaarten, zoals User Journey, Persona en Landing Page, in rijen op een witte tafel, naast een notitieboek en markeerstiften.",
  )
  _Een project plannen_

  #kop(2, [Inleiding], id: "pp-inleiding")

  In de inleiding introduceer je het project.
  Je begint bij het geven van context over de opdracht.
  Context is vertellen wie de opdrachtgever is en vertellen wat het probleem is waar de opdrachtgever tegenaan loopt.
  Maar context is ook wat voor branche of werkgebied de opdrachtgever in werkt.
  Vertel zo veel mogelijk over de opdrachtgever en het probleem, zonder in te gaan op de inhoud van jouw project.

  #kop(2, [Projectomschrijving], id: "pp-projectomschrijving")

  De projectomschrijving is het hoofdstuk waar wordt omschreven wat het project precies inhoudt.
  Dat doe je door een aantal vragen te beantwoorden.
  De vragen die beantwoord moeten worden zijn verdeeld over een aantal kopjes, namelijk:

  - Het beschrijft *waarom* dit project opgestart moet worden in #anker("pp-projectomschrijving")[_Projectomschrijving_].
  - Het beschrijft *wat* een succes is voor de opdrachtgever in #anker("pp-doelen")[_Doelen_].
  - Het beschrijft *hoe* het opgelost kan worden in #anker("pp-resultaat")[_Resultaat_].
  - Het beschrijft *wat* er gemaakt wordt in #anker("pp-afbakening")[_Afbakening_].
  - Het beschrijft *wanneer* het af is in #anker("pp-fasering")[_Fasering_] en #anker("pp-planning")[_Planning_].
  - Het beschrijft *wat* jij nodig hebt van de opdrachtgever in #anker("pp-randvoorwaarden")[_Randvoorwaarden_].

  Beschrijf in dit kopje het probleem nog een keer wat je in de inleiding in verhalende vorm al hebt verteld.
  Beantwoord ook waarom het project is opgestart.
  Meestal is dat een probleem dat de opdrachtgever heeft dat moet worden opgelost.

  #kop(3, [Doelen], id: "pp-doelen")

  De doelen van het project worden hier omschreven.
  Een doel is vaak een bedrijfsdoel: klanten sneller helpen, meer werk aankunnen, hogere omzet draaien, enzovoort.
  Het is de reden waarom je de opdracht uitvoert.
  Dit is waar de klant voor betaalt.

  De doelen komen voort uit de tekst die je in #anker("pp-projectomschrijving")[_Projectomschrijving_] hebt geschreven.
  Je hebt in het vorige kopje geschreven wat de problemen zijn die de opdrachtgever ondervindt.
  Deze problemen ga je omzetten naar doelen.
  Een doel is dus een probleem van de opdrachtgever omgezet in een zin of paragraaf die opgelost kan worden.

  Hoe zet je zo'n probleem nu om in een doel?

  Stel je opdrachtgever heeft aangegeven dat ze geen zicht hebben welke taken allemaal nog uitgevoerd moeten worden het is allemaal super vaag.
  Dan is het probleem dus dat de opdrachtgever geen overzicht meer heeft en verlangt naar duidelijkheid.
  Uit deze casus kan je twee doelen halen namelijk:

  - Het creëren van overzicht voor de opdrachtgever;
  - en het zorgen voor duidelijkheid van de opdrachtgever.

  Je formuleert dus eigenlijk een lijst met zaken die je opdrachtgever nodig heeft.
  Met deze lijst kan je verder met het ontwerpen van je opdracht.

  #kop(3, [Resultaat], id: "pp-resultaat")

  In het vorige kopje heb je omschreven wat de te behalen doelen zijn voor dit project.
  Nu kan je gaan nadenken hoe je die doelen kan gaan oplossen.
  Heb je ook al gemerkt dat de doelen helemaal niet echt technisch zijn?
  Dat zijn ze vaak niet.
  Je lost namelijk problemen uit de echte wereld op met software, geen technische problemen.
  De echte problemen is waar een opdrachtgever voor betalen wilt.

  In het resultaat ga je omschrijven hoe je alle problemen die de opdrachtgever heeft op gaat lossen.
  Dit is de basis van je technische oplossing.
  Als je dit verhaal aan de opdrachtgever geeft kan je onderbouwen dat alle problemen die hij jou heeft voorgelegd opgelost gaan worden.

  #kop(3, [Afbakening], id: "pp-afbakening")

  Ofwel, Programma van Eisen.
  De afbakening is een opsomming van alle eisen van het te bouwen systeem die je hebt beschreven in #anker("pp-resultaat")[_Resultaat_].

  Je zet alle eisen onder elkaar.
  Daarna ga je een MoSCoW-analyse uitvoeren.
  Met een MoSCoW-analyse ga je kijken naar alle eisen van het te bouwen systeem en ga je een prioriteit geven aan de eis.
  Er zijn vier opties waaruit je kan kiezen, dat zijn:

  - Must
  - Should
  - Could
  - Would (Won't)

  Het heet dan ook een MoSCoW-analyse omdat de hoofdletters in het woord MoSCoW de eerste letters van de opties zijn waaruit je kan kiezen.

  Wat belangrijk is bij het kiezen van een prioriteit voor een eis is dat je goed de doelen van de opdrachtgever in je achterhoofd houdt.
  Als een functionaliteit niet strikt noodzakelijk is om de doelen van de opdrachtgever behalen, dan komt de eis dus niet in je must-haves.
  Soms zijn er gehele doelen van de opdrachtgever minder belangrijk dan anderen.
  Bespreek dat en laat dat ook terugkomen in de prioriteiten.

  Hieronder in #anker("pp-afbakeningstabel")[Tabel 1] volgt een voorbeeld van hoe je de afbakening in je document kan verwerken.

  #table(
    columns: (auto, 1fr, auto),
    [*ID*], [*Eis*], [*Prioriteit*],
    [E-1], [Dashboardpagina waar alle uit te voeren taken inzichtelijk zijn], [Must-have],
    [E-2], [Taken kunnen toevoegen], [Must-have],
    [E-3], [Taken op basis van werknemers kunnen filteren], [Should-have],
  )
  #bijschrift("pp-afbakeningstabel")[Tabel 1: Voorbeeld van een afbakeningstabel (MoSCoW)]

  #kop(3, [Risico's], id: "pp-risicos")

  Bij het werken aan een project kunnen er ook zaken fout gaan.
  Deze fouten zijn risico's voor de opdrachtgever.
  In dit kopje ga je alle risico's waarmee je te maken krijgt toelichten.

  #kop(3, [Randvoorwaarden], id: "pp-randvoorwaarden")

  Randvoorwaarden zijn zaken die je nodig hebt van je opdrachtgever om de opdracht op tijd af te kunnen maken.
  Benoem deze randvoorwaarden hier.
  Zorg ervoor dat de opdrachtgever *aantoonbaar* van deze lijst op de hoogte is gesteld.

  #noot[
    *Voorbeeld*

    Voorbeelden van randvoorwaarden kunnen zijn:

    - De opdrachtgever is elke week 30 minuten beschikbaar voor het beantwoorden van vragen.
    - De opdrachtgever is gedurende het project elke twee weken beschikbaar voor het uitvoeren van een acceptatietest.
  ]

  De fasering en planning zorgen ervoor dat je je project op tijd af hebt.
  Zou het zijn dat je te kort in tijd hebt vanwege onverhoopte risico's (#anker("pp-risicos")[_Risico's_]) dan heb je de belangrijkste zaken wel op orde vanwege de afbakening op prioriteit (#anker("pp-afbakening")[_Afbakening_]).

  #kop(2, [Fasering], id: "pp-fasering")

  Volg de Software Development Life Cycle (SDLC).

  + Requirements
    + Opstellen Programma Van Eisen
  + Design
  + Coding
  + Testing
  + Deployment

  #kop(2, [Planning], id: "pp-planning")

  In de planning ga je de fasering uitwerken in detail.
  Met de planning beantwoord je de volgende vragen:

  - Wie doet welke taak?
  - Wanneer wordt de taak uitgevoerd?
  - Wanneer is het af?
  - Hoe lang duurt de taak?

  De planning behoort realistisch en gedetailleerd te zijn.
  Met realistisch wordt bedoeld dat elke persoon wordt ingepland op basis van de beschikbare uren
  en met gedetailleerd wordt bedoeld dat er taken van maximaal een uur in de planning komen te staan.
]

#toon(titel, inhoud, "projectdocumentatie/projectplan")
