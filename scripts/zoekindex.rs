#!/usr/bin/env rust-script
//! Bouwt `out/zoekindex.json` uit de HTML in `out/`.
//!
//! Typst zet geen metadata in de HTML, dus dit script leest de titel, de
//! tekst van `<main>` en elke `h2`/`h3` met een id. De 404 hoort er niet in.
//! Losse pagina-PDF's van een eerdere bouw gaan weg; de site levert
//! `software-developer.pdf`.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::ExitCode;

struct Item {
    titel: String,
    pad: String,
    anker: String,
    tekst: String,
}

fn main() -> ExitCode {
    let root = PathBuf::from("out");
    if !root.is_dir() {
        eprintln!("zoekindex: map out/ ontbreekt. Draai eerst de Typst-bouw.");
        return ExitCode::from(1);
    }

    let mut html = Vec::new();
    if let Err(err) = verzamel(&root, &root, &mut html) {
        eprintln!("zoekindex: {err}");
        return ExitCode::from(1);
    }
    html.sort();

    let mut items = Vec::new();
    for pad in html {
        let tekst = match fs::read_to_string(&pad) {
            Ok(tekst) => tekst,
            Err(err) => {
                eprintln!("zoekindex: {}: {err}", pad.display());
                return ExitCode::from(1);
            }
        };
        lees_pagina(&tekst, &relatief(&root, &pad), &mut items);
    }

    if let Err(err) = fs::write(root.join("zoekindex.json"), json(&items)) {
        eprintln!("zoekindex: {err}");
        return ExitCode::from(1);
    }

    if let Err(err) = verwijder_oude_pdfs(&root) {
        eprintln!("zoekindex: {err}");
        return ExitCode::from(1);
    }

    ExitCode::SUCCESS
}

fn verzamel(dir: &Path, root: &Path, gevonden: &mut Vec<PathBuf>) -> Result<(), String> {
    let entries = fs::read_dir(dir).map_err(|err| format!("{}: {err}", dir.display()))?;
    for entry in entries {
        let entry = entry.map_err(|err| err.to_string())?;
        let pad = entry.path();
        if pad.is_dir() {
            verzamel(&pad, root, gevonden)?;
            continue;
        }
        if pad.extension().and_then(|ext| ext.to_str()) != Some("html") {
            continue;
        }
        if pad.file_name().and_then(|naam| naam.to_str()) == Some("404.html") {
            continue;
        }
        gevonden.push(pad);
    }
    Ok(())
}

fn relatief(root: &Path, pad: &Path) -> String {
    pad.strip_prefix(root)
        .unwrap_or(pad)
        .components()
        .map(|deel| deel.as_os_str().to_string_lossy())
        .collect::<Vec<_>>()
        .join("/")
}

fn lees_pagina(html: &str, pad: &str, items: &mut Vec<Item>) {
    let Some(titel) = tussen(html, "<title>", "</title>") else {
        return;
    };
    let Some(main) = blok(html, "<main", "</main>") else {
        return;
    };
    let paginatekst = knip(&strip(&main), 500);
    items.push(Item {
        titel: titel.clone(),
        pad: pad.to_string(),
        anker: String::new(),
        tekst: paginatekst,
    });

    for kop in koppen(&main) {
        items.push(Item {
            titel: kop.titel,
            pad: pad.to_string(),
            anker: kop.id,
            tekst: kop.tekst,
        });
    }
}

struct Kop {
    id: String,
    titel: String,
    tekst: String,
}

fn koppen(main: &str) -> Vec<Kop> {
    let bytes = main.as_bytes();
    let mut starts = Vec::new();
    let mut i = 0;
    while i + 4 < bytes.len() {
        if bytes[i] == b'<' && (main[i..].starts_with("<h2") || main[i..].starts_with("<h3")) {
            if let Some(tag_end) = main[i..].find('>') {
                let tag = &main[i..i + tag_end];
                let close = if main[i..].starts_with("<h2") { "</h2>" } else { "</h3>" };
                let content_start = i + tag_end + 1;
                if let Some(id) = attribuut(tag, "id") {
                    if let Some(rel_close) = main[content_start..].find(close) {
                        let titel = strip(&main[content_start..content_start + rel_close]);
                        let na = content_start + rel_close + close.len();
                        if !id.is_empty() && !titel.is_empty() {
                            starts.push((na, id, titel));
                        }
                        i = na;
                        continue;
                    }
                }
            }
        }
        i += 1;
    }

    let mut koppen = Vec::new();
    for (index, (na, id, titel)) in starts.iter().enumerate() {
        let einde = starts.get(index + 1).map(|(volgende, _, _)| *volgende).unwrap_or(main.len());
        // Het volgende startpunt ligt op de `<h`, dus de snippet loopt tot daar.
        let mut tot = if index + 1 < starts.len() {
            main[..einde].rfind("<h").unwrap_or(einde)
        } else {
            einde
        };
        if tot < *na {
            tot = einde;
        }
        let tekst = knip(&strip(&main[*na..tot]), 280);
        koppen.push(Kop {
            id: id.to_string(),
            titel: titel.clone(),
            tekst,
        });
    }
    koppen
}

fn attribuut<'a>(tag: &'a str, naam: &str) -> Option<&'a str> {
    let sleutel = format!("{naam}=\"");
    let start = tag.find(&sleutel)? + sleutel.len();
    let rest = &tag[start..];
    let einde = rest.find('"')?;
    Some(&rest[..einde])
}

fn tussen(html: &str, open: &str, dicht: &str) -> Option<String> {
    let start = html.find(open)? + open.len();
    let einde = html[start..].find(dicht)? + start;
    let tekst = strip(&html[start..einde]);
    if tekst.is_empty() { None } else { Some(tekst) }
}

fn blok<'a>(html: &'a str, open: &str, dicht: &str) -> Option<&'a str> {
    let ruw = html.find(open)?;
    let start = html[ruw..].find('>')? + ruw + 1;
    let einde = html[start..].find(dicht)? + start;
    Some(&html[start..einde])
}

fn strip(bron: &str) -> String {
    let mut uit = String::new();
    let mut in_tag = false;
    for teken in bron.chars() {
        if teken == '<' {
            in_tag = true;
            continue;
        }
        if teken == '>' {
            in_tag = false;
            uit.push(' ');
            continue;
        }
        if !in_tag {
            uit.push(teken);
        }
    }
    collapse(&decode(&uit))
}

fn decode(bron: &str) -> String {
    bron.replace("&amp;", "&")
        .replace("&lt;", "<")
        .replace("&gt;", ">")
        .replace("&quot;", "\"")
        .replace("&#39;", "'")
        .replace("&apos;", "'")
}

fn collapse(bron: &str) -> String {
    let mut uit = String::new();
    let mut spatie = false;
    for teken in bron.chars() {
        if teken.is_whitespace() {
            spatie = !uit.is_empty();
            continue;
        }
        if spatie {
            uit.push(' ');
            spatie = false;
        }
        uit.push(teken);
    }
    uit
}

fn knip(bron: &str, max: usize) -> String {
    if bron.chars().count() <= max {
        return bron.to_string();
    }
    let mut einde = 0;
    for (gehad, (index, _)) in bron.char_indices().enumerate() {
        if gehad == max {
            einde = index;
            break;
        }
    }
    let mut kort = bron[..einde].to_string();
    kort.push('…');
    kort
}

fn json_escape(bron: &str) -> String {
    let mut uit = String::new();
    for teken in bron.chars() {
        match teken {
            '"' => uit.push_str("\\\""),
            '\\' => uit.push_str("\\\\"),
            '\n' => uit.push_str("\\n"),
            '\r' => uit.push_str("\\r"),
            '\t' => uit.push_str("\\t"),
            c if c.is_control() => uit.push_str(&format!("\\u{:04x}", c as u32)),
            c => uit.push(c),
        }
    }
    uit
}

fn json(items: &[Item]) -> String {
    let mut uit = String::from("{\n  \"items\": [\n");
    for (index, item) in items.iter().enumerate() {
        if index > 0 {
            uit.push_str(",\n");
        }
        uit.push_str("    {");
        uit.push_str(&format!("\"titel\": \"{}\", ", json_escape(&item.titel)));
        uit.push_str(&format!("\"pad\": \"{}\", ", json_escape(&item.pad)));
        uit.push_str(&format!("\"anker\": \"{}\", ", json_escape(&item.anker)));
        uit.push_str(&format!("\"tekst\": \"{}\"", json_escape(&item.tekst)));
        uit.push('}');
    }
    uit.push_str("\n  ]\n}\n");
    uit
}

fn verwijder_oude_pdfs(dir: &Path) -> Result<(), String> {
    let entries = fs::read_dir(dir).map_err(|err| format!("{}: {err}", dir.display()))?;
    for entry in entries {
        let entry = entry.map_err(|err| err.to_string())?;
        let pad = entry.path();
        if pad.is_dir() {
            verwijder_oude_pdfs(&pad)?;
            continue;
        }
        if pad.extension().and_then(|ext| ext.to_str()) != Some("pdf") {
            continue;
        }
        if pad.file_name().and_then(|naam| naam.to_str()) == Some("software-developer.pdf") {
            continue;
        }
        fs::remove_file(&pad).map_err(|err| format!("{}: {err}", pad.display()))?;
    }
    Ok(())
}
