# AGENTS.md

Korte instructie voor AI-codeeragents in deze repository.

Openbare studentensite van de opleiding Software Development (Firda Sneek): lessen, opdrachten, projectdocumentatie en voorbeeldcode. Gebouwd met mdBook en sli.dev, in de Firda-huisstijl.

De site staat op <https://firda-sneek.github.io/software-developer/>. GitHub Pages staat aan (bron: GitHub Actions) en deployt alleen vanaf `main`.

## Commando's

Installeer tools met `mise install` (Java 21, Gradle, mdBook 0.5.4, Rust, rust-script en Node 26, dezelfde LTS als CI). Zet daarna eenmalig de git-hooks aan met `mise run hooks`. `mise run setup` zet die hooks ook aan en doet `npm ci` voor Slidev. Node komt uit mise, niet uit nvm of een globale installatie; de decktaken installeren de npm-pakketten zelf als `node_modules` ontbreekt.

| Task | Wat het doet |
| --- | --- |
| `mise run paginas` | Maakt ontbrekende Markdown-pagina's uit `src/SUMMARY.md` en bouwt de site |
| `mise run compile` | Compileert de voorbeeldprojecten in `voorbeelden/` |
| `mise run build` | Volledige lokale site: voorbeelden, include-check, mdBook, print-QR en decks |
| `mise run qr` | Zet de printfooter met QR in de gebouwde HTML (`scripts/print-qr.rs`) |
| `mise run decks` | Bouwt de sli.dev-decks naar `book/slides/` (roept `slidev build` direct aan; één regel per deck in `mise.toml`) |
| `mise run slides [deck]` | Opent een deck live met de Slidev dev-server op <http://localhost:3030/> (standaard `slides/voorbeeld/dummy.md`) |
| `mise run npm-install` | `npm ci`, alleen als `node_modules` ontbreekt of ouder is dan `package-lock.json` (draait vanzelf vóór `decks` en `slides`) |
| `mise run check-includes` | Controleert alle `#region`-verwijzingen in `src/` en `slides/` (exit 1 bij een fout) |
| `mise run test-scripts` | Draait de unittests van de rust-scripts (`regions.rs`, `print-qr.rs`, `git-hooks.rs`) |
| `mise run hooks` | Zet de git-hooks aan (`git config core.hooksPath .githooks`) |
| `mise run setup` | Zet de git-hooks aan (`git config core.hooksPath .githooks`) en doet `npm ci` |

CI (`.github/workflows/bouw.yml`) draait `mise run build` en uploadt `book/` als Pages-artifact. De deploy-job draait alleen bij een push of handmatige run op `main`; op pull requests wordt hij overgeslagen. Verander de deploy-voorwaarde of de Pages-instellingen niet zonder ok van Sven.

Hulpscripts: alleen waar mdBook of mise het niet zelf kan, en dan als `rust-script`-bestand (`.rs`, afhankelijkheden in het `cargo`-blok in de doc-comment). Geen Python, geen `.sh` of `.ps1`. Blijf zo dicht mogelijk bij gewone mdBook: eigen tooling is een uitzondering. De mdBook-preprocessor en include-check voor regions (`scripts/regions.rs`), de printfooter (`scripts/print-qr.rs`) en de git-hookchecks (`scripts/git-hooks.rs`) zijn de enige uitzonderingen.

De include-check draait ook in `mise run build`, in CI en bij elke `git commit` (hook in `.githooks/pre-commit`). Dezelfde hook weigert een commit op `main` of op een branch die niet `<issuenummer>-korte-omschrijving` heet. `.githooks/commit-msg` eist `Refs #n` en `Signed-off-by` in het commitbericht (merge-commits en `fixup!`/`squash!` slaat hij over). `Closes #n` staat in de PR-beschrijving en wordt alleen in CI gecontroleerd. Omzeil de hooks niet met `--no-verify`.

## Structuur

- `src/SUMMARY.md`: bron van de structuur, met de hand. Een nieuwe pagina hoort daar eerst. Ontbreekt het bestand, dan maakt mdBook het bij de build (`create-missing = true`).
- `src/`: mdBook-bron (jaren, reeksen, projectopdrachten, projectdocumentatie).
- `src/assets/`: afbeeldingen en logo's voor de site, met herkomst en licentie per bestand in `src/assets/README.md`. Verwijs vanuit een pagina met een relatief pad, bijvoorbeeld `../assets/foto.jpg`.
- `theme/`: Firda-thema en de fonts (WOFF2 staan in git; mdBook neemt `theme/fonts/` zelf mee, met `hash-files = false`).
- `slides/`: sli.dev-decks (gebouwd met de mise-taak `decks`).
- `scripts/`: rust-scripts: `regions.rs` (mdBook-preprocessor en include-check voor regions), `print-qr.rs` (printfooter) en `git-hooks.rs` (branchnaam en commitbericht).
- `voorbeelden/`: voorbeeldprojecten (o.a. Kotlin). Alle code die in pagina's of dia's komt staat hier, nooit inline in Markdown.
- `docs/docent/werkwijze.md`: de werkwijze voor Sven. Enige bron; niet op de site.
- `.agents/skills/software-developer/SKILL.md`: stappenplannen voor terugkerend werk. Lees die voordat je aan lessen, voorbeeldcode of de build werkt.
- `.githooks/`: de hooks (`pre-commit` en `commit-msg`). Eenmalig aanzetten met `mise run hooks`.
- `book/`: build-output, niet committen.

Docentmateriaal hoort in de privé-repo [software-developer.docent](https://github.com/Firda-Sneek/software-developer.docent). Link vanuit deze publieke site niet naar die repo.

## Code delen tussen handout en deck

Voorbeeldcode staat in een bronbestand onder `voorbeelden/` en markeert wat getoond mag worden met `// #region naam` … `// #endregion naam` (Python-voorbeelden in de les: `# region naam` … `# endregion naam`). Regionamen zijn Engels en uniek per bestand, het einde draagt altijd de naam.

- mdBook: `{{#include pad:naam}}` (pad relatief aan de pagina).
- Slidev: `<<< pad#naam taal` (pad relatief aan het deck, niet `@/`).

Include nooit een heel bestand uit `voorbeelden/`. Details, voorbeelden en foutmeldingen: `docs/docent/werkwijze.md`.

## Conventies

- Lesinhoud stem je af met Tess; verzin geen curriculum.
- Documentatie in Typst als je nieuwe docs toevoegt; lespagina's van de site zijn Markdown (mdBook). Uitzondering: `AGENTS.md`, de skill en `docs/docent/werkwijze.md` zijn Markdown.
- Code in het Engels (regionamen, identifiers). Standaardtaal voor nieuwe code en scripts is Rust, JavaScript alleen als dat logischer is. Lesvoorbeelden volgen de taal van de les.
- CODEOWNERS: elke wijziging vraagt een review van het team Docenten.
- Repo-namen volgen `prefix.kebab-case`.

## Niet aanraken

- De check in `scripts/regions.rs` uitzetten of omzeilen om een kapotte verwijzing te verbergen. Los de verwijzing op.
- Gegenereerde output: `book/`, `node_modules/`, `.gradle/`, `**/build/`.
- De deploy-job en de Pages-instellingen (alleen met ok van Sven).
- Echte leerlinggegevens: nooit in de repo, testdata of screenshots. Alleen fictieve gegevens.
- Nooit naar Eduarte schrijven.
- Geen wachtwoorden, tokens of codes in de chat of in de repo.
- Geen tags of releases maken; dat doet Sven.
- Niets nieuws openbaar maken (andere repo's, nieuwe sites) zonder expliciete ok van Sven. Wat op `main` komt, staat na de deploy openbaar op de site.

## Pull requests

- Elke wijziging hoort bij een issue. Geen issue? Maak er een.
- Branch vanaf `main`, genoemd naar het issue: `<issuenummer>-korte-omschrijving` (kleine letters, cijfers, streepjes). Maak hem met `gh issue develop <n> --checkout` (eventueel met `--name <n>-omschrijving`).
- Commits: `Refs #n` (nooit `Closes` of `Fixes`), en altijd `Signed-off-by` (`git commit -s`).
- PR-beschrijving: `Closes #n`, zodat GitHub het issue sluit zodra de PR in `main` is gemerged.
- Lokaal controleren de git-hooks de branchnaam en het commitbericht (aanzetten: `mise run hooks`). Direct committen op `main` wordt geweigerd.
- De check `PR-regels / Branchnaam en Closes` (`.github/workflows/pr-regels.yml`) faalt als de branchnaam of de `Closes #n` in de PR-beschrijving niet klopt. `Closes #n` zit niet in de lokale hooks: een hook ziet de PR-beschrijving niet. Branches van Dependabot zijn uitgezonderd.
- GitHub-werk van Grok Bot loopt via het account **Imbotz**, zodat Sven als controleur kan goedkeuren.
- Review en merge door Sven of een docent (verplichte review door het team Docenten). Nooit zelf mergen.
