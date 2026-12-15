# AGENTS.md

Korte instructie voor AI-codeeragents in deze repository.

Openbare studentensite van de opleiding Software Development (Firda Sneek): lessen, opdrachten, projectdocumentatie en voorbeeldcode. Gebouwd met Typst. Tinymist is de taalserver in de editor, niet de bouwer. `mise run bouw` compileert de HTML-bundle en, apart, één PDF van de hele site.

De site staat op <https://firda-sneek.github.io/software-developer/>. GitHub Pages staat aan (bron: GitHub Actions) en deployt alleen vanaf `main`.

## Commando's

Installeer tools met `mise install` (Typst 0.15.1, Tinymist, Rust, rust-script en firda-template 0.4.2). De postinstall-hook kopieert de template-release naar `vendor/`. Daarvoor is een `gh`-login nodig die de privé-repo `Firda-Sneek/template.firda-typst` mag lezen. Zet daarna eenmalig de pre-commit hook aan met `mise run hooks`.

| Task | Wat het doet |
| --- | --- |
| `mise run bouw` | Bouwt de site en `out/software-developer.pdf`, en daarna de zoekindex |
| `mise run bekijk` | Zelfde bouw, en een lokale server met live reload (poort 3000–3005) |
| `mise run test-scripts` | Draait de unittests van `scripts/git-hooks.rs` |
| `mise run hooks` | Zet de git-hooks aan (`git config core.hooksPath .githooks`) |
| `mise run setup` | Hetzelfde als `mise run hooks` |

CI (`.github/workflows/bouw.yml`) draait `mise run test-scripts` en `mise run bouw` en uploadt `out/` als Pages-artifact. De deploy-job draait alleen bij een push of handmatige run op `main`; op pull requests wordt hij overgeslagen. Verander de deploy-voorwaarde of de Pages-instellingen niet zonder ok van Sven.

Hulpscripts: alleen waar Typst of mise het niet zelf kan, en dan als `rust-script`-bestand (`.rs`, afhankelijkheden in het `cargo`-blok in de doc-comment). Geen Python, geen Go, geen `.sh` of `.ps1`. Blijf zo dicht mogelijk bij gewone Typst. `scripts/git-hooks.rs` controleert de branchnaam en het commitbericht. `scripts/zoekindex.rs` leest de gebouwde HTML en schrijft `out/zoekindex.json`. `scripts/vendor-releases.rs` is de ongewijzigde kopie uit Firda-Sneek/.github (via curriculum.jaarplanning) en zet releases in `vendor/`. Pas dat bestand niet aan.

De pre-commit hook weigert een commit op `main` of op een branch die niet `<issuenummer>-korte-omschrijving` heet. `.githooks/commit-msg` eist `Refs #n` en `Signed-off-by` in het commitbericht (merge-commits en `fixup!`/`squash!` slaat hij over). `Closes #n` staat in de PR-beschrijving en wordt alleen in CI gecontroleerd. Omzeil de hooks niet met `--no-verify`.

## Structuur

- `src/site.typ`: bron van de paginalijst, met de hand. Een nieuwe pagina hoort daar, via `plaats` (alleen HTML).
- `src/boek.typ`: dezelfde pagina's, zonder de 404, als één PDF. De volgorde volgt de zijbalk.
- `src/sjabloon.typ`: de pagina-opmaak voor HTML, de inhoudsopgave in de zijbalk, en de losse PDF-preview voor Tinymist. HTML laadt drie stylesheets. `firda-template` geldt alleen op een PDF-tak.
- `src/`: de pagina's. Een pagina exporteert `titel` en `inhoud` en roept `toon` aan, zodat Tinymist haar los kan previewen.
- `site.toml`: titel, taal, auteurs en beschrijving. Verder geen config.
- `assets/`: CSS, lettertypen, logo en foto's, met herkomst en licentie in `assets/README.md`. `css/basis.css` en `css/firda.css` zijn de algemene Firda-CSS. `css/documentatie.css` is alleen de documentatie-opbouw.
- `voorbeelden/`: voorbeeldprojecten (o.a. Kotlin). Alle code die in een pagina komt staat hier, nooit inline in Typst. Een pagina haalt een bestand op met `raw(read(...), lang: "…", block: true)`.
- `docs/docent/werkwijze.md`: de werkwijze voor Sven. Enige bron; niet op de site.
- `.agents/skills/software-developer/SKILL.md`: stappenplannen voor terugkerend werk. Lees die voordat je aan lessen, voorbeeldcode of de build werkt.
- `.githooks/`: de hooks (`pre-commit` en `commit-msg`). Eenmalig aanzetten met `mise run hooks`.
- `.vscode/settings.json`: Typst-root en de features `html,bundle` voor Tinymist. Geen vast entrypoint: elk paginabestand previewt op zichzelf.
- `out/`: build-output, niet committen.
- `vendor/`: gekopieerde release van firda-template, niet committen. De mapnaam `0.4.2` in het font-pad moet gelijk blijven aan de versie in `mise.toml`.

Docentmateriaal hoort in de privé-repo [software-developer.docent](https://github.com/Firda-Sneek/software-developer.docent). Link vanuit deze publieke site niet naar die repo.

## Conventies

- Lesinhoud stem je af met Tess; verzin geen curriculum.
- Paginainhoud is Typst. Config die geen inhoud is staat in `site.toml`. Uitzondering: `AGENTS.md`, de skill en `docs/docent/werkwijze.md` zijn Markdown.
- Code in het Engels (identifiers). Standaardtaal voor nieuwe code en scripts is Rust. Lesvoorbeelden volgen de taal van de les.
- CODEOWNERS: elke wijziging vraagt een review van het team Docenten.
- Repo-namen volgen `prefix.kebab-case`.

## Niet aanraken

- Gegenereerde output: `out/`.
- De deploy-job en de Pages-instellingen (alleen met ok van Sven). Alleen de artifact-map is `out/`.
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
