#import "/src/sjabloon.typ": naar, toon

#let titel = "Technisch ontwerp"
#let inhoud = [
  Dit document is geschreven voor studenten Software Developer aan Firda Sneek.
  Het omschrijft hoe een technisch ontwerp eruit moet zien.

  De kopjes in dit document zijn de kopjes die horen in het technisch ontwerp.
  Die zijn dus één op één over te nemen.
  De begeleidende tekst is de uitleg wat er in jouw document moet komen te staan in dat kopje.

  == Inleiding

  In de inleiding geef je een korte beschrijving van het technisch ontwerp.
  Je legt uit wat de aanleiding is voor het ontwerp, welke oplossing ontwikkeld wordt en waarom deze technisch is opgebouwd zoals deze is.

  Beschrijf hier kort en helder:

  - wat het project inhoudt;
  - welke doelstellingen technisch worden gerealiseerd;
  - welke belangrijke keuzes zijn gemaakt in de architectuur;
  - welke problemen met de huidige situatie worden opgelost.

  De bovengenoemde punten kunnen ook worden beantwoord door te verwijzen naar voorgaande documenten.

  Het is belangrijk dat de inleiding niet te technisch wordt.
  De lezer moet eerst begrijpen wat het systeem doet en waarom het op deze manier is opgebouwd.

  == Plan van aanpak

  In dit hoofdstuk beschrijf je hoe je het systeem technisch gaat realiseren.
  Je geeft een overzicht van de aanpak, de gemaakte keuzes en de structuur van het project.

  Het plan van aanpak laat zien dat je een doordachte en haalbare oplossing hebt bedacht.
  Je beschrijft hier niet alles in extreme detail, maar je geeft wel voldoende informatie om de architectuur en de uitvoering te begrijpen.

  === Op te leveren producten

  Beschrijf hier welke producten of onderdelen je gaat opleveren.
  Dat kunnen bijvoorbeeld zijn:

  - een webapplicatie;
  - een mobiele app;
  - een API;
  - een database;
  - een adminpaneel;
  - een koppeling met een bestaand systeem.

  Leg uit wat elk onderdeel precies doet en hoe deze onderdelen samenhangen.
  Je kunt dit opschrijven als een lijst of als korte beschrijvingen per component.

  Het doel is om te laten zien wat er concreet gebouwd gaat worden en welke onderdelen in het project thuishoren.

  === Planning

  In de planning beschrijf je hoe de technische ontwikkeling wordt georganiseerd.
  Dit is een vervolg of herziening van de planning in het #naar("projectplan#pp-planning")[projectplan] of #naar("functioneel-ontwerp#fo-planning")[functioneel ontwerp].
  Je geeft aan welke onderdelen in welke volgorde worden gebouwd en welke mijlpalen belangrijk zijn.

  Je kunt hier denken aan:

  - ontwerp van de architectuur;
  - ontwikkeling van de basisfunctionaliteit;
  - koppelingen met externe systemen;
  - beveiliging en validatie;
  - testen en acceptatie;
  - oplevering en beheer.

  De planning moet logisch en realistisch zijn.
  Gebruik hiervoor een overzichtelijke tabel of een stapsgewijze opbouw van de belangrijkste taken.

  == Interfaces

  Hier beschrijf je alle interfaces die het systeem heeft met gebruikers, andere systemen of componenten.
  Een interface is een manier waarop onderdelen met elkaar communiceren.

  Je legt hier uit:

  - welke gebruikersinterfaces er zijn;
  - welke schermen of pagina's er zijn;
  - welke API-endpoints of koppelingen bestaan;
  - welke parameters of data worden uitgewisseld;
  - hoe de interactie tussen systemen werkt.

  Je kunt hierbij denken aan:

  - webpagina's;
  - formuliervelden;
  - REST API's;
  - import/export van bestanden;
  - koppelingen met externe systemen of databases.

  Het is belangrijk dat je duidelijk maakt wat de invoer is, wat het systeem doet en welke output wordt teruggegeven.

  Dit hoofdstuk gaat om de overdracht naar ontwikkelaars.
  Dus hier zullen ook klassendiagrammen, sequentiediagrammen, wireframes, schetsen, styling-documentatie of andere benodigde zaken staan die een programmeur moet weten voor hij aan het werk kan.

  == Ontwikkelomgeving

  In dit hoofdstuk beschrijf je de omgeving waarin het systeem wordt ontwikkeld en getest.
  Je geeft hier inzicht in de technische basis van de oplossing.

  === Technische infrastructuur

  Beschrijf hier de technische infrastructuur die nodig is om het project te laten werken.
  Denk hierbij aan:

  - serveromgeving;
  - hostingoplossing;
  - netwerk en beveiliging;
  - opslag van data;
  - cloudservices of lokale omgeving;
  - vereiste software en runtime.

  Je moet laten zien dat je hebt nagedacht over de omgeving waarin het systeem draait.

  ==== Schema's

  Hier kun je schema's of diagrammen opnemen die de architectuur of de gegevensstromen duidelijk maken.
  Bijvoorbeeld:

  - systeemarchitectuur;
  - componentdiagram.

  De schema's moeten ondersteunend zijn en de uitleg verduidelijken.
  Gebruik geen overbodige afbeeldingen, maar wel duidelijke visuele representaties van de belangrijkste onderdelen.

  ==== Database-ontwerp

  Beschrijf hier hoe de gegevens in het systeem worden opgeslagen.
  Leg uit welke tabellen, velden of objecten nodig zijn en wat de relatie tussen die gegevens is.

  Je kunt schrijven over:

  - de belangrijkste entiteiten;
  - velden en datatypes;
  - primaire en vreemde sleutels;
  - relaties tussen tabellen of objecten;
  - beperkingen en validatieregels.

  Het database-ontwerp laat zien dat je de gegevensstructuur goed hebt doordacht en dat deze past bij de functionaliteit van het systeem.

  === Ontwikkeltools

  Beschrijf welke tools je gebruikt om het systeem te bouwen.
  Denk hierbij aan:

  - programmeertaal;
  - framework of library;
  - versiebeheersysteem;
  - IDE;
  - testtools;
  - documentatie- en projectmanagementtools.

  Leg uit *waarom* deze tools geschikt zijn voor de opdracht.
  Je hoeft niet alles op te sommen, maar je moet wel laten zien welke keuzes je hebt gemaakt en waarom die relevant zijn voor het project.
  De waarom vragen beantwoorden komt vaak voort uit niet-functionele eisen in het #naar("functioneel-ontwerp")[functioneel ontwerp].

  == Beveiliging

  In dit hoofdstuk beschrijf je hoe je de veiligheid van het systeem hebt aangepakt.
  Beveiliging is een belangrijk onderdeel van een technisch ontwerp, omdat een systeem niet alleen functioneel, maar ook veilig moet werken.

  === Autorisatie

  Beschrijf hier wie toegang heeft tot welke onderdelen van het systeem.
  Je benoemt bijvoorbeeld:

  - verschillende gebruikersrollen;
  - rechten per rol;
  - toegang tot data en functies;
  - controlepunten voor het verlenen van toegang.

  Leg uit hoe de autorisatie is geregeld en waarom deze aanpak passend is voor de opdracht.

  === Ongewenst gebruik

  Beschrijf welke maatregelen je hebt getroffen om misbruik of ongewenst gebruik te voorkomen.
  Denk hierbij aan:

  - validatie van invoer;
  - controle van rechten;
  - bescherming tegen SQL-injectie of andere aanvalsvormen;
  - foutafhandeling;
  - beperking van ongeoorloofde acties.

  Je laat hiermee zien dat je niet alleen aan de basisfunctionaliteit hebt gedacht, maar ook aan bescherming en betrouwbaarheid.

  == Beheer

  In dit hoofdstuk beschrijf je hoe het systeem later beheerd en onderhouden wordt.
  Je laat zien dat je hebt nagedacht over de levenscyclus van het systeem na oplevering.

  === Back-up

  Beschrijf hoe gegevens worden beveiligd tegen verlies.
  Je kunt hierbij benoemen:

  - hoe vaak back-ups worden gemaakt;
  - waar back-ups worden opgeslagen;
  - hoe herstel plaatsvindt;
  - welke data of systemen beschermd moeten worden.

  Het doel is om aan te tonen dat je rekening hebt gehouden met continuïteit en herstelbaarheid.

  === Content

  Hier beschrijf je hoe content of gegevens binnen het systeem worden beheerd.
  Dat kan gaan om:

  - het toevoegen, wijzigen en verwijderen van gegevens;
  - beheer van gebruikerscontent;
  - mediabestanden;
  - configuratie van het systeem;
  - content die door beheerders wordt gecontroleerd.

  Leg uit hoe content in de praktijk onderhouden wordt en welke regels daarbij gelden.

  == Conclusie

  In de conclusie vat je kort samen wat het technisch ontwerp inhoudt en waarom de gekozen architectuur passend is.
  Je herhaalt de belangrijkste keuzes en laat zien dat deze keuzes bijdragen aan een werkbare, veilige en onderhoudbare oplossing.

  De conclusie is kort, maar duidelijk.
  Je sluit af met een samenvatting van de kern van het ontwerp en de verwachting van de oplossing.
]

#toon(titel, inhoud, "projectdocumentatie/technisch-ontwerp")
