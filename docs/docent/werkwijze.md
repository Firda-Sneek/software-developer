# Werkwijze in deze repo

Dit document is voor Sven (en voor agents die hier meewerken). Het is de enige bron voor hoe we in deze repo werken: `AGENTS.md` en de skill (`.agents/skills/software-developer/SKILL.md`) verwijzen hiernaar en herhalen het niet.

Het staat bewust niet op de studentensite: het ligt buiten `src/` en staat niet in `src/site.typ`. Uitwerkingen, lesverloop en andere docentnotities horen in de privé-repo `software-developer.docent`, niet hier.

## 1. De repo in vogelvlucht

| Map of bestand | Wat |
| --- | --- |
| `src/site.typ` | De paginalijst. Elke pagina krijgt een `plaats`-aanroep. Met de hand, zoals een inhoudsopgave. |
| `src/boek.typ` | Dezelfde pagina's als één PDF, zonder de 404, in de volgorde van de zijbalk. |
| `src/sjabloon.typ` | Opmaak voor HTML, de inhoudsopgave in de zijbalk, en de losse PDF-preview. |
| `src/` | De pagina's, in Typst. |
| `site.toml` | Titel, taal, auteurs en beschrijving. Typst leest dit bestand zelf. |
| `voorbeelden/` | De voorbeeldcode. Een pagina leest een bestand met `raw(read(...))`. Niet gecompileerd of gerund. |
| `assets/` | CSS (basis, Firda, documentatie), lettertypen, logo en foto's. |
| `scripts/` | `git-hooks.rs`, `zoekindex.rs` en `vendor-releases.rs` (die laatste ongewijzigd overnemen). |
| `vendor/` | Gekopieerde release van firda-template. Niet committen. |
| `docs/docent/` | Dit document. Niet op de site. |
| `.agents/skills/` | De repo-skill voor agents. |
| `.githooks/` | De hooks (`pre-commit` en `commit-msg`). Aanzetten: `mise run hooks`. |
| `out/` | Bouw. Niet committen. |

## 2. Hoe we werken

- Werk op een branch en open een PR. De review door het team Docenten is verplicht (CODEOWNERS).
- Een branch heet naar zijn issue: `<issuenummer>-korte-omschrijving`, bijvoorbeeld `24-issue-branches`. Maak hem met `gh issue develop <n> --checkout`. Een PR die op een nog open PR verder bouwt, vertakt van die branch en krijgt die branch als base (`gh pr create --base <branch>`). `gh issue develop` vertakt van `main` en is daar dus niet de juiste stap.
- Commits: Nederlandse tekst, `Refs #n` (nooit `Closes` of `Fixes`) en `Signed-off-by` (`git commit -s`).
- In de PR-beschrijving staat `Closes #n`. GitHub sluit het issue dan zodra de PR in `main` is gemerged.
- Lokaal controleren de git-hooks (na `mise run hooks`) de branchnaam en het commitbericht. Direct committen op `main` wordt geweigerd. Merge-commits en `fixup!`/`squash!` slaat de commit-msg hook over.
- De workflow `pr-regels.yml` controleert bij elke PR naar `main` de branchnaam en of de beschrijving `Closes #n` bevat (check: `PR-regels / Branchnaam en Closes`). `Closes #n` zit niet in de lokale hooks: een hook ziet de PR-beschrijving niet. Branches van Dependabot zijn uitgezonderd. Zet die check als required status check in de branch protection, dan kan een PR zonder die afspraak niet worden gemerged.
- Agents mergen nooit zelf. Tags en releases doe jij.
- GitHub Pages staat aan; de deploy draait alleen vanaf `main`. Agents veranderen de deploy-job niet zonder jouw ok. De artifact-map is `out/`.
- Lesinhoud stem je af met Tess. Verzin geen curriculum.
- Geen leerlinggegevens in de repo, ook niet in voorbeelden of screenshots. Alleen fictieve gegevens.

## 3. Site en PDF uit dezelfde tekst

Typst compileert `src/site.typ` als bundle (`--format bundle --features bundle,html`). Per pagina schrijft dat een `.html` naar `out/`. De tekst staat één keer in het paginabestand. Een tweede compilatie, `src/boek.typ`, schrijft `out/software-developer.pdf`: alle pagina's behalve de 404, in de volgorde van de zijbalk, elk hoofdstuk op een nieuwe pagina, met een inhoudsopgave vooraan. Twee compilaties, omdat een label in één compilatie maar één keer mag bestaan. `src/sjabloon.typ` kiest de opmaak.

De HTML heeft drie lagen, in deze volgorde: `css/basis.css`, `css/firda.css` (de algemene Firda-CSS: kleuren, lettertypen, semantische elementen) en `css/documentatie.css` (alleen de opbouw: inhoudsopgave links, de pagina, koppen van deze pagina rechts, zoekveld in de kop). De documentatielaag zet geen kleuren of lettertypen. De header houdt het Firda-logo met de jade driehoek als eerste kind; het zoekveld is het tweede. De inhoudsopgave staat in `nav > ul > li`, met `aria-current` op de huidige pagina. Groepen zonder eigen pagina (Jaren, Reeksen) zijn een `span`. Kinderen staan open als de huidige pagina in die tak zit. Geen `<main data-nummering>`: de HTML-tak gebruikt het template niet, en een nummering erbovenop zou dubbele nummers geven.

Zoeken is statisch. Na de compilatie leest `scripts/zoekindex.rs` de HTML en schrijft `out/zoekindex.json`. `zoek.js` filtert die lijst in de browser. Geen server. `mise run bekijk` bouwt alleen de HTML opnieuw; de index ververst bij `mise run bouw`.

De gebundelde PDF gebruikt `firda-document` uit `@local/firda-template` 0.4.2, met cover (`cover: true`). De subtitel is `site.beschrijving` en staat in het gele balkje. De koppen zijn genummerd (`1.`) en elk hoofdstuk begint op een nieuwe pagina. `pagebreak-h1` staat uit. De inhoudsopgave van `firda-document` staat uit; we zetten er zelf een met diepte 2, zodat een h3 niet in de inhoudsopgave komt en de titel ervan niet als hoofdstuk telt. Een losse Tinymist-preview van één pagina gebruikt `firda-template`, zonder cover, zonder kopnummers en zonder hoofdstukpagina. Het logo en de paginanummer-driehoek komen uit het template. Work Sans komt uit de release (`--font-path`). Koppen vallen terug op Libertinus, hetzelfde als de website. Zet `firda-systeemfonts` niet standaard aan: op Windows wordt de kop dan Constantia en wijkt de PDF af van de site. Larken zet je zelf aan met `FIRDA_FONT_PATH` en `FIRDA_LARKEN=1`.

`mise install` haalt firda-template 0.4.2 op als GitHub-release en `scripts/vendor-releases.rs` zet die in `vendor/typst/local/firda-template/0.4.2/`. De versie in dat pad en in de import moet dezelfde zijn als in `mise.toml`. De CSS is een kopie uit template.firda-css (commit `baa7d912a2edce3b14edc6b8ddd052eb7278a3e8`), omdat release 0.1.0 geen bestanden heeft. Een pin via mise hoort bij issue #45, niet hier.

HTML- en bundle-export zijn experimenteel. Typst waarschuwt daar zelf voor. We blijven op Typst 0.15.1. Geen tweede generator ernaast.

Een pagina ziet er zo uit:

```typst
#import "/src/sjabloon.typ": toon

#let titel = "SD1"
#let inhoud = [
  Tekst van de pagina.
]

#toon(titel, inhoud, "jaren/sd1")
```

`toon` rendert de pagina als je haar los opent, zodat Tinymist een PDF-preview kan maken. `mise run bouw` zet `--input bundel=1`; dan slaat `toon` die preview over en maakt `plaats` in `src/site.typ` het HTML-bestand. Dezelfde vlag op `src/boek.typ` houdt die preview ook uit de gebundelde PDF.

Tinymist is de taalserver (highlighting, preview, opmaak). De site bouw je met `mise run bouw` of `mise run bekijk`, niet met een export-knop van de editor. `.vscode/settings.json` zet de features aan en pint geen entrypoint: de documentatie van Tinymist zegt dat een vast entrypoint de diagnostiek in andere bestanden weghaalt.

Links naar een andere pagina gaan via `naar`, relatief en zonder extensie. In HTML komt er `.html` achter. In de gebundelde PDF wordt het een label in dat ene document (`--input boek=1`). In een losse preview blijft het een verwijzing naar het `.pdf`-bestand van die pagina.

```typst
#naar("projectplan")[het projectplan]
#naar("projectplan#pp-planning")[de planning]
```

Een kop waarnaar je verwijst maak je met `kop`, zodat het anker in HTML een id is en in de PDF een label. Die koppen (niveau 2 en 3) komen in de rechterkolom "Op deze pagina". Gewone koppen zijn `==` en `===`; die staan daar niet.

Voorbeeldcode staat in `voorbeelden/` en komt de pagina in met `raw(read("/voorbeelden/…"), lang: "kotlin", block: true)`. Het hele bestand, geen fragmenten en geen markers.

## 4. De checks en de git-hooks

`mise run hooks` doet `git config core.hooksPath .githooks`. `mise run setup` doet hetzelfde. De hookbestanden roepen `rust-script scripts/git-hooks.rs` aan. Er staan geen `.sh`- of `.ps1`-scripts met logica in de repo.

De pre-commit hook weigert een commit op `main` of op een branch die niet `<issuenummer>-korte-omschrijving` heet (een detached HEAD, bijvoorbeeld tijdens een rebase, laat hij door). `.githooks/commit-msg` eist `Refs #n` en een `Signed-off-by:`-regel. Merge-commits en berichten die met `fixup!`, `squash!` of `amend!` beginnen slaat hij over.

De unittests van het script draai je met `mise run test-scripts`.

## 5. Een nieuwe pagina

1. Stem de inhoud af met Tess.
2. Maak `src/…/naam.typ` met `titel`, `inhoud` en `toon`. Het derde argument van `toon` is het pad zonder extensie, bijvoorbeeld `jaren/sd1`.
3. Importeer het bestand in `src/site.typ` en roep `plaats` aan met hetzelfde pad. Zonder `plaats` komt de pagina niet in de bouw.
4. Link ernaartoe vanaf de pagina waar ze bij hoort, met `naar`.
5. Zet haar op dezelfde plek in `inhoudsopgave` in `src/sjabloon.typ` en als `hoofdstuk` in `src/boek.typ`. Zonder die twee staat ze niet in de zijbalk en niet in de PDF.
6. Draai `mise run bouw`. Kijk of `out/…html` er staat, of `out/software-developer.pdf` de pagina bevat, en of `out/zoekindex.json` de titel noemt.

## 6. Zo dicht mogelijk bij gewone Typst

- De paginalijst is `src/site.typ`, met de hand. Geen generator. Typst kan een import niet uit een string laten komen.
- Config die geen pagina is, staat in `site.toml`. Typst leest TOML zelf. Geen PKL en geen tussenstap.
- Lettertypen voor de site zijn de WOFF2-bestanden in `assets/fonts/`. De CSS verwijst daarnaar. Herkomst en SHA-256's staan in `assets/fonts/README.md`.
- Eigen tooling is er alleen voor wat Typst niet zelf schrijft: `scripts/git-hooks.rs` en `scripts/zoekindex.rs`.
- Geen Go, geen Python, geen Node.

## 7. Als er iets misgaat

| Melding | Oorzaak en oplossing |
| --- | --- |
| `bundle export is experimental` | Verwachte waarschuwing van Typst 0.15. De bouw gaat door. |
| `file not found` bij een import of `read` | Het pad klopt niet. Paden die met `/` beginnen, tellen vanaf de repowortel (`--root .`). |
| `unknown variable: titel` in `site.typ` | De pagina exporteert `titel` en `inhoud` niet, of de importnaam wijkt af. |
| Tinymist kent `html` of `document` niet | `.vscode/settings.json` zet `--features=html,bundle`. Herlaad het venster nadat mise de binary heeft geïnstalleerd. |
| `rust-script: command not found` | Draai `mise install` en start via `mise run …`. |
