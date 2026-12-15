# Software Developer

Studentensite van de opleiding Software Development, Firda Sneek.

De site staat op <https://firda-sneek.github.io/software-developer/>.

## Lokaal bouwen

Je hebt [mise](https://mise.jdx.dev) nodig. Daarna:

    mise install
    mise run hooks
    mise run bouw

`mise run bouw` schrijft de statische site en de PDF's naar `out/`. Elke pagina is een HTML-bestand en een PDF met dezelfde tekst. `mise run hooks` zet de git-hooks aan: die controleren de branchnaam en het commitbericht (`Refs #n` en `Signed-off-by`).

De site live bekijken terwijl je schrijft:

    mise run bekijk

Typst start dan een lokale server op de eerste vrije poort in 3000–3005 en herlaadt bij een wijziging. Stoppen met Ctrl+C.

Een losse pagina preview je in de editor met [Tinymist](https://myriad-dreamin.github.io/tinymist/). Het programma komt uit mise. De aanbevolen extensie staat in `.vscode/extensions.json`; `.vscode/settings.json` zet de repowortel als Typst-root en zet de HTML- en bundle-features aan. Hoe we in deze repo werken staat in [docs/docent/werkwijze.md](docs/docent/werkwijze.md).

HTML- en bundle-export van Typst zijn experimenteel. Deze repo pint Typst op 0.15.1, dezelfde versie als de andere Firda-repo's.

De workflow bouwt de site bij elke pull request en push. Alleen een push naar `main` (of een handmatige run daarop) deployt naar GitHub Pages (bron: GitHub Actions).
