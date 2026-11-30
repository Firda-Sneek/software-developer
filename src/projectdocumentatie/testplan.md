# Testplan

Dit document is geschreven voor studenten Software Developer aan Firda Sneek.
Het omschrijft hoe een testplan eruit moet zien.

De kopjes in dit document zijn de kopjes die horen in het testplan.
Die zijn dus één op één over te nemen.
De begeleidende tekst is de uitleg wat er in jouw document moet komen te staan in dat kopje.
De opzet van dit testplan is gebaseerd op (van Rheenen, 2020).

## Inleiding {#tp-inleiding}

In de inleiding vertel je kort wat er getest wordt en voor wie.
Noem het project, de opdrachtgever en het systeem dat je test.
De context van het project staat al in de inleiding van het [projectplan](projectplan.md#pp-inleiding).
Verwijs daarnaar en schrijf die tekst niet opnieuw.

## Opdrachtformulering (waarom) {#tp-opdrachtformulering}

Hier beschrijf je waarom er getest wordt.
Met testen laat je zien dat het systeem doet wat er is afgesproken:

- De eisen uit de afbakening van het [projectplan](projectplan.md#pp-afbakening) zijn gerealiseerd.
- De doelen van de opdrachtgever uit het [projectplan](projectplan.md#pp-doelen) worden bereikt.

Een eis is getest als er een testcase voor is uitgevoerd.
Een doel is bereikt als de opdrachtgever dat in de acceptatietest bevestigt.

## Rapportage {#tp-rapportage}

Beschrijf hoe en aan wie je de testresultaten rapporteert.
De resultaten van jouw eigen tests komen in het testrapport.
De resultaten van de acceptatietest door de opdrachtgever komen in het acceptatietestrapport.
Vermeld wie de rapporten krijgt (opdrachtgever, begeleider) en wanneer, bijvoorbeeld na elke testronde.

## Organisatie {#tp-organisatie}

In dit hoofdstuk leg je vast wat, wie, waar en wanneer er getest wordt.

### Afbakening (wat) {#tp-afbakening}

Geef aan welke eisen wel en niet getest worden.
Gebruik de ID’s en de MoSCoW-prioriteit uit de afbakeningstabel van het [projectplan](projectplan.md#pp-afbakeningstabel).
Alle must-haves test je altijd.
Test je een eis niet, geef dan de reden, bijvoorbeeld omdat hij niet gebouwd is.

| ID | Eis | Prioriteit | Getest |
|:---|:---|:---|:---|
| E-1 | Dashboardpagina waar alle uit te voeren taken inzichtelijk zijn | Must-have | Ja |
| E-2 | Taken kunnen toevoegen | Must-have | Ja |
| E-3 | Taken op basis van werknemers kunnen filteren | Should-have | Nee, niet gebouwd in deze versie |

<a id="tp-afbakeningstabel"></a>*Tabel 1: Voorbeeld van de afbakening van de tests*

### Taken en verantwoordelijkheden (wie op welke manier) {#tp-taken}

Beschrijf wie er test en op welke manier.
Alle tests zijn handmatig; er zijn geen unit tests of geautomatiseerde tests.
Er zijn twee soorten tests:

- **Functionele tests**: jij (of je projectgroep) voert de testcases handmatig uit.
- **Acceptatietest**: de opdrachtgever voert de acceptatietestcases uit en beslist of het systeem wordt geaccepteerd.

| Wie | Taak | Manier |
|:---|:---|:---|
| Student | Functionele tests uitvoeren en bevindingen vastleggen | Handmatig, volgens de testcases |
| Opdrachtgever | Acceptatietest uitvoeren en akkoord geven | Handmatig, volgens de acceptatietestcases |
| Begeleider | Testplan en testrapporten beoordelen | Feedback op de documenten |

<a id="tp-takentabel"></a>*Tabel 2: Voorbeeld van taken en verantwoordelijkheden*

### Overzicht producten, kwaliteitseisen en stopcriteria (wat) {#tp-kwaliteit}

Noem per op te leveren product (bijvoorbeeld de webapplicatie of de API) de kwaliteitseisen.
Koppel die aan de kwaliteitskenmerken van ISO/IEC 25010 (ISO/IEC, 2023).
Kies alleen de kenmerken die voor jouw project belangrijk zijn, niet allemaal.
De kenmerken uit ISO/IEC 25010 (ISO/IEC, 2023) zijn:

- **Functionele geschiktheid**: het product doet wat de gebruiker nodig heeft, volledig en correct.
- **Prestatie-efficiëntie**: snelheid en gebruik van middelen, zoals laadtijd en geheugen.
- **Compatibiliteit**: het product werkt samen met andere systemen en kan ernaast draaien.
- **Interactiecapaciteit** (was bruikbaarheid): gebruikers kunnen het product makkelijk leren en bedienen, ook met een beperking.
- **Betrouwbaarheid**: het product werkt foutloos, is beschikbaar en herstelt na een storing.
- **Beveiliging**: gegevens zijn alleen toegankelijk voor wie daar recht op heeft.
- **Onderhoudbaarheid**: de code is goed aan te passen, te analyseren en te hergebruiken.
- **Flexibiliteit** (was overdraagbaarheid): het product is te installeren, aan te passen en op te schalen naar een andere omgeving.
- **Veiligheid**: het product voorkomt schade aan mensen, bedrijf of omgeving.

Geef per product ook de stopcriteria: wanneer ben je klaar met testen?
Bijvoorbeeld: alle must-haves zijn geslaagd en er staan geen blokkerende bevindingen meer open.

| Product | Kwaliteitskenmerk | Eis | Stopcriterium |
|:---|:---|:---|:---|
| Webapplicatie | Functionele geschiktheid | E-1 en E-2 werken volgens de testcases | Alle must-haves geslaagd |
| Webapplicatie | Interactiecapaciteit | Een nieuwe gebruiker voegt binnen 2 minuten een taak toe | Opdrachtgever akkoord in de acceptatietest |
| Webapplicatie | Beveiliging | Alleen ingelogde gebruikers zien taken | Geen blokkerende bevindingen open |

<a id="tp-kwaliteitstabel"></a>*Tabel 3: Voorbeeld van producten, kwaliteitseisen en stopcriteria*

In [Tabel 3](#tp-kwaliteitstabel) komen de kwaliteitskenmerken uit ISO/IEC 25010 (ISO/IEC, 2023).

### Documentatie {#tp-documentatie}

Noem de testdocumenten die bij het project horen en waar ze voor zijn:

- **Testcases**: de stappen en verwachte resultaten van jouw functionele tests.
- **Acceptatietestcases**: de scenario’s die de opdrachtgever doorloopt in de acceptatietest.
- **Testrapport**: de resultaten en bevindingen van de functionele tests.
- **Acceptatietestrapport**: de resultaten van de acceptatietest en het akkoord van de opdrachtgever.

### Testomgeving (waar) {#tp-testomgeving}

Beschrijf waar er getest wordt, zodat een test te herhalen is:

- hardware en besturingssysteem;
- browser(s) en versies;
- versies van de software, zoals PHP, Node.js of de database;
- de testdata, bijvoorbeeld een testaccount en voorbeeldtaken;
- lokaal of op een testserver.

> [!NOTE]
> **Voorbeeld**
>
> De functionele tests worden uitgevoerd op een laptop met Windows 11 in Chrome en Firefox (laatste versie), lokaal met PHP 8.3 en MySQL 8.
> De acceptatietest gebeurt op de testserver met een testaccount en tien voorbeeldtaken.

### Versiebeheer {#tp-versiebeheer}

Leg vast welke versie van het systeem je test.
Koppel elke testronde aan een git-tag of commit, bijvoorbeeld `v0.2.0` of `a1b2c3d`, en zet die in het testrapport.
Is een fout opgelost, dan test je opnieuw op de nieuwe versie (hertest) en noteer je die versie ook.

### Planning (wanneer) {#tp-planning}

Geef aan wanneer welke test plaatsvindt.
Sluit aan op de fasering en planning in het [projectplan](projectplan.md#pp-fasering): testen is de testing-fase van de SDLC, maar je test ook tussendoor na elke opgeleverde functie.
Plan de acceptatietests op de momenten die in de [randvoorwaarden](projectplan.md#pp-randvoorwaarden) zijn afgesproken, bijvoorbeeld elke twee weken.
Neem de testtaken op in de [planning](projectplan.md#pp-planning).

| Week | Test | Wie |
|:---|:---|:---|
| 3 | Functionele tests E-1 en E-2 | Student |
| 4 | Acceptatietest ronde 1 | Opdrachtgever |
| 6 | Hertest bevindingen en acceptatietest ronde 2 | Student en opdrachtgever |

<a id="tp-planningstabel"></a>*Tabel 4: Voorbeeld van een testplanning*

## Bronnen

ISO/IEC. (2023). *ISO/IEC 25010:2023 Systems and software engineering — Systems and software Quality Requirements and Evaluation (SQuaRE) — Product quality model*. International Organization for Standardization. <https://www.iso.org/standard/78176.html>

van Rheenen, H. (2020). *Software developer*. Boom beroepsonderwijs.
