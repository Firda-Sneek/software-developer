# Software Developer

Studentensite van de opleiding Software Development, Firda Sneek.

De site staat op <https://firda-sneek.github.io/software-developer/>.

## Lokaal bouwen

Je hebt [mise](https://mise.jdx.dev) nodig. Daarna:

    mise install
    mise run hooks
    mise run bouw

`mise run bouw` schrijft de statische site naar `out/`. Elke pagina is een HTML-bestand. Daarnaast komt er één PDF, `out/software-developer.pdf`, met alle pagina's in de volgorde van de zijbalk. `mise run hooks` zet de git-hooks aan: die controleren de branchnaam en het commitbericht (`Refs #n` en `Signed-off-by`).

De site live bekijken terwijl je schrijft:

    mise run bekijk

Typst start dan een lokale server op de eerste vrije poort in 3000–3005 en herlaadt bij een wijziging. Stoppen met Ctrl+C.

Een losse pagina preview je in de editor met [Tinymist](https://myriad-dreamin.github.io/tinymist/). Het programma komt uit mise. De aanbevolen extensie staat in `.vscode/extensions.json`; `.vscode/settings.json` zet de repowortel als Typst-root en zet de HTML- en bundle-features aan. Hoe we in deze repo werken staat in [docs/docent/werkwijze.md](docs/docent/werkwijze.md).

HTML- en bundle-export van Typst zijn experimenteel. Deze repo pint Typst op 0.15.1, dezelfde versie als de andere Firda-repo's.

De opmaak ligt in drie lagen. De website laadt `css/basis.css` en `css/firda.css` (de algemene Firda-CSS, gekopieerd uit template.firda-css) en daarna `css/documentatie.css` (alleen de opbouw van een documentatiewebsite: inhoudsopgave, rechterkolom en zoekveld). De PDF gebruikt `firda-document` uit `@local/firda-template` 0.4.2, met cover. Die release komt via mise in `vendor/`; `vendor/` staat niet in git. `mise install` heeft een `gh`-login nodig die de privé-repo `Firda-Sneek/template.firda-typst` mag lezen. Release 0.1.0 van template.firda-css heeft nog geen bestanden, daarom staat de CSS in deze repo. Vastpinnen van die CSS via een release hoort bij issue #45.

De workflow bouwt de site bij elke pull request en push. Alleen een push naar `main` (of een handmatige run daarop) deployt naar GitHub Pages (bron: GitHub Actions).
