# Software Developer

Studentensite van de opleiding Software Development, Firda Sneek.

De site staat op <https://firda-sneek.github.io/software-developer/>.

## Lokaal bouwen

Je hebt [mise](https://mise.jdx.dev) nodig. Daarna:

    mise install
    mise run hooks
    mise run build

De gebouwde site staat in `book/`. `mise run hooks` zet de git-hooks aan: die controleren de branchnaam, het commitbericht (`Refs #n` en `Signed-off-by`) en de code-verwijzingen (regions). `mise run setup` zet die hooks ook aan en installeert de npm-pakketten voor Slidev. Node komt uit mise (zelfde versie als CI), dus nvm of een globale Node is niet nodig.

Een deck live bekijken terwijl je het schrijft:

    mise run slides                              # slides/voorbeeld/dummy.md
    mise run slides slides/<reeks>/<deck>.md

De dev-server draait op <http://localhost:3030/>; stoppen met Ctrl+C. Hoe we in deze repo werken staat in [docs/docent/werkwijze.md](docs/docent/werkwijze.md).

De workflow bouwt de site en de voorbeelden bij elke pull request en push. Alleen een push naar `main` (of een handmatige run daarop) deployt naar GitHub Pages (bron: GitHub Actions).
