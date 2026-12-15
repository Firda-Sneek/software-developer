---
name: software-developer
description: Werken in de repo Firda-Sneek/software-developer (studentensite in Typst, site en PDF). Gebruik dit bij een nieuwe pagina of handout, bij voorbeeldcode die in een pagina moet komen, bij bouwen van de site, en bij het openen van een PR in deze repo.
---

# Skill: software-developer

Stappenplan voor terugkerend werk in deze repo. De uitleg en de reden achter de regels staan in `docs/docent/werkwijze.md`; lees dat eerst als iets onduidelijk is. Houd je aan de vaste regels in `AGENTS.md`.

## Vooraf

- Lesinhoud verzin je niet. Stem af met Tess of Sven.
- Geen leerlinggegevens, nooit. Alleen fictieve data.
- Code en identifiers in het Engels. Standaardtaal voor nieuwe code en scripts is Rust. Losse hulptools zijn `rust-script`-bestanden, alleen als Typst of mise het niet zelf kan. Geen Python, geen Go, geen `uv`.
- Draai commando's via `mise run …` vanuit de repowortel. Eerst `mise install` (dat haalt firda-template 0.4.2 op; daarvoor een `gh`-login die `Firda-Sneek/template.firda-typst` mag lezen) en `mise run hooks`.
- Hook aan? Controleer met `git config core.hooksPath`. Staat die niet op `.githooks`, draai `mise run hooks`.

## Workflow A: een pagina toevoegen

1. Maak `src/…/naam.typ` met `titel`, `inhoud` en `#toon(titel, inhoud, "pad/zonder-extensie")`. Geen Markdown.
   Afbeeldingen gaan in `assets/` (pad vanaf de repowortel, bijvoorbeeld `/assets/foto.jpg`), met herkomst en licentie in `assets/README.md`.
2. Importeer de pagina in `src/site.typ` en roep `plaats` aan met hetzelfde pad. Zet haar ook in `inhoudsopgave` in `src/sjabloon.typ` en als `hoofdstuk` in `src/boek.typ`. De 404 hoort niet in die twee.
3. `mise run bouw` en kijk of `out/pad.html` er staat. De site levert één PDF, `out/software-developer.pdf`, en een zoekindex `out/zoekindex.json`.

## Workflow B: voorbeeldcode in een pagina

Code staat nooit inline in Typst. Altijd een bronbestand.

1. Zet of vind de code in `voorbeelden/<reeks>/<project>/…` (een gewoon bronbestand; het wordt niet gecompileerd, alleen getoond).
2. In de pagina, pad vanaf de repowortel:

```typst
#raw(read("/voorbeelden/<reeks>/<project>/…/Bestand.kt"), lang: "kotlin", block: true)
```

3. `mise run bouw`.
4. Controleer in `out/…html` dat de code uit het bronbestand komt.

Niet doen: een fragment uit een bestand knippen met markers, of de code overtypen in de pagina.

## Workflow C: controleren voor een commit

1. `mise run bouw`.
2. `mise run test-scripts` als je `scripts/git-hooks.rs` hebt aangepast.

Geen `--no-verify`. Los de fout op.

## Workflow D: commit en PR

1. Zorg voor een issue (geen issue? Maak er een) en maak de branch vanaf `main` met `gh issue develop <n> --checkout`. De naam is `<issuenummer>-korte-omschrijving`, bijvoorbeeld `24-issue-branches` (`--name` als de voorgestelde naam te lang is). De pre-commit hook weigert een commit op `main` of op een andere naam. Een PR bovenop een nog open PR vertakt van die branch, niet via `gh issue develop`, en de PR krijgt die branch als base.
2. Commit in het Nederlands, met `Refs #n` (nooit `Closes` of `Fixes`) en `Signed-off-by` (`git commit -s`). De commit-msg hook controleert dat. Merge-commits en `fixup!`/`squash!` slaat hij over.
3. Open een PR met `Closes #n` in de beschrijving, vraag review van `SvenImholz`. `Closes #n` wordt alleen in CI gecontroleerd (een hook ziet de PR-beschrijving niet). De check `PR-regels / Branchnaam en Closes` moet groen zijn; rood betekent een verkeerde branchnaam of een ontbrekende `Closes #n`. Een verkeerde branchnaam los je op met een nieuwe branch en een nieuwe PR. GitHub-werk van Grok Bot loopt via Imbotz.
4. Nooit zelf mergen. Geen tags of releases. De deploy naar Pages draait alleen vanaf `main`; verander de deploy-job niet zonder ok van Sven.

## Als de bouw faalt

| Melding | Doen |
| --- | --- |
| `bundle export is experimental` | Waarschuwing, geen fout. |
| `file not found` | Relatief pad of `/`-pad vanaf de repowortel klopt niet. |
| package niet gevonden, of `unknown font family: Work Sans` | `mise install`, daarna moet `vendor/typst/local/firda-template/0.4.2/` er staan. De versie in het font-pad is dezelfde als in `mise.toml`. |
| `unknown variable` | De pagina exporteert `titel` en `inhoud`, en `site.typ` importeert die namen. |
| `rust-script: command not found` | `mise install`, en draai via `mise run …`. |

## Niet aanraken

`out/`, de Pages-deploy-job (alleen met ok van Sven). Uitwerkingen en lesverloop horen in de privé-repo `software-developer.docent`; link daar niet naar vanaf de site.
