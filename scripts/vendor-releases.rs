#!/usr/bin/env rust-script
//! Kopieert release-bestanden van privé-afhankelijkheden uit de mise-installatiemappen
//! naar vendor/ (niet in git). Draait als mise postinstall-hook.
//!
//! Canonieke versie: Firda-Sneek/.github, scripts/vendor-releases.rs.
//! Neem dit bestand ongewijzigd over.
//!
//! - Asset met "-typst-" in de naam (asset_pattern): Typst-package.
//!   De installatiemap moet local/ bevatten; de inhoud komt in vendor/typst/local/<naam>/.
//! - Ander asset, zoals template.firda-css: vendor/<naam zonder prefix>/, dus vendor/firda-css/.
//!
//! Gebruik (vanuit de repo-root):
//!   rust-script scripts/vendor-releases.rs           kopiëren
//!   rust-script scripts/vendor-releases.rs --check   alleen controleren of vendor/ klopt
//!
//! Exitcode is niet 0 bij een fout: een release is niet geïnstalleerd, een Typst-asset
//! heeft geen local/, mise.toml is onleesbaar, of --check ziet een verschil.
//!
//! ```cargo
//! [package]
//! edition = "2021"
//! ```

use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};
use std::process::{exit, Command};

const PREFIX: &str = "github:Firda-Sneek/";

struct Dep {
    repo: String,
    version: String,
    pattern: String,
}

fn fail(msg: &str) -> ! {
    eprintln!("vendor-releases: fout: {msg}");
    exit(1)
}

fn unquote(s: &str) -> String {
    let s = s.trim().trim_end_matches(',').trim();
    let s = s.split(" #").next().unwrap_or(s).trim();
    s.trim_matches('"').trim_matches('\'').to_string()
}

/// Leest de Firda-Sneek-afhankelijkheden uit [tools], zowel
/// "github:Firda-Sneek/x" = ... als [tools."github:Firda-Sneek/x"].
fn deps(toml: &str) -> Vec<Dep> {
    let mut out: Vec<Dep> = Vec::new();
    let mut in_tools = false;
    let mut table: Option<usize> = None; // index in out van de huidige tabelvorm
    for raw in toml.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        if line.starts_with('[') {
            table = None;
            let header = line.trim_start_matches('[').trim_end_matches(']').trim();
            in_tools = header == "tools";
            if let Some(rest) = header.strip_prefix("tools.") {
                let key = unquote(rest);
                if let Some(repo) = key.strip_prefix(PREFIX) {
                    out.push(Dep { repo: repo.to_string(), version: String::new(), pattern: String::new() });
                    table = Some(out.len() - 1);
                }
            }
            continue;
        }
        let Some((k, v)) = line.split_once('=') else { continue };
        let (k, v) = (k.trim(), v.trim());
        if let Some(i) = table {
            match unquote(k).as_str() {
                "version" => out[i].version = unquote(v),
                "asset_pattern" => out[i].pattern = unquote(v),
                _ => {}
            }
            continue;
        }
        if !in_tools {
            continue;
        }
        let key = unquote(k);
        let Some(repo) = key.strip_prefix(PREFIX) else { continue };
        let (mut version, mut pattern) = (String::new(), String::new());
        if v.starts_with('{') {
            for part in v.trim_matches(|c| c == '{' || c == '}').split(',') {
                if let Some((pk, pv)) = part.split_once('=') {
                    match pk.trim() {
                        "version" => version = unquote(pv),
                        "asset_pattern" => pattern = unquote(pv),
                        _ => {}
                    }
                }
            }
        } else {
            version = unquote(v);
        }
        out.push(Dep { repo: repo.to_string(), version, pattern });
    }
    out
}

fn copy_dir(from: &Path, to: &Path) -> std::io::Result<()> {
    fs::create_dir_all(to)?;
    for entry in fs::read_dir(from)? {
        let entry = entry?;
        let source = entry.path();
        let target = to.join(entry.file_name());
        if source.is_dir() {
            copy_dir(&source, &target)?;
        } else if source.is_file() {
            fs::copy(&source, &target)?;
        }
    }
    Ok(())
}

/// Relatief pad -> inhoud, voor gewone bestanden.
fn files(root: &Path) -> BTreeMap<PathBuf, Vec<u8>> {
    fn walk(base: &Path, dir: &Path, out: &mut BTreeMap<PathBuf, Vec<u8>>) {
        let Ok(rd) = fs::read_dir(dir) else { return };
        for e in rd.flatten() {
            let p = e.path();
            if p.is_dir() {
                walk(base, &p, out);
            } else if p.is_file() {
                if let Ok(b) = fs::read(&p) {
                    out.insert(p.strip_prefix(base).unwrap().to_path_buf(), b);
                }
            }
        }
    }
    let mut out = BTreeMap::new();
    walk(root, root, &mut out);
    out
}

fn install_dir(root: &Path, repo: &str) -> Option<PathBuf> {
    let tool = format!("{PREFIX}{repo}");
    match Command::new("mise").args(["where", &tool]).current_dir(root).output() {
        Ok(o) if o.status.success() => {
            let p = PathBuf::from(String::from_utf8_lossy(&o.stdout).trim().to_string());
            p.is_dir().then_some(p)
        }
        _ => None,
    }
}

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let check = match args.as_slice() {
        [] => false,
        [a] if a == "--check" => true,
        _ => fail("onbekend argument; gebruik geen argument of --check"),
    };
    let root = std::env::current_dir().unwrap_or_else(|_| fail("werkmap onbekend"));
    let toml = fs::read_to_string(root.join("mise.toml"))
        .unwrap_or_else(|_| fail("mise.toml niet gevonden in de huidige map; draai vanuit de repo-root"));
    let deps = deps(&toml);
    if deps.is_empty() {
        fail("geen github:Firda-Sneek/... afhankelijkheden in [tools] van mise.toml");
    }

    // Eerst alles controleren, dan pas schrijven.
    let mut plan: Vec<(Dep, PathBuf, bool)> = Vec::new();
    let mut errors = Vec::new();
    for d in deps {
        if d.version.is_empty() {
            errors.push(format!("{}: geen versie in mise.toml", d.repo));
            continue;
        }
        let Some(install) = install_dir(&root, &d.repo) else {
            errors.push(format!("{}@{} is niet geïnstalleerd; draai mise install", d.repo, d.version));
            continue;
        };
        // Controleer dat de installatiemap bij de vastgezette versie hoort.
        let norm = |v: &str| v.strip_prefix('v').unwrap_or(v).to_string();
        let real = fs::canonicalize(&install).unwrap_or_else(|_| install.clone());
        let dir_version = real.file_name().map(|n| n.to_string_lossy().to_string()).unwrap_or_default();
        if norm(&dir_version) != norm(&d.version) {
            errors.push(format!(
                "{}@{} is niet geïnstalleerd (mise where geeft versie {}); draai mise install",
                d.repo, d.version, dir_version
            ));
            continue;
        }
        let is_typst = if d.pattern.is_empty() {
            // Zonder asset_pattern: Typst-package als de installatiemap local/ heeft.
            install.join("local").is_dir()
        } else {
            d.pattern.contains("-typst-")
        };
        if is_typst && !install.join("local").is_dir() {
            errors.push(format!(
                "{}@{}: Typst-asset zonder local/; gebruik het asset met de indeling local/<naam>/<versie>/",
                d.repo, d.version
            ));
            continue;
        }
        plan.push((d, install, is_typst));
    }
    if !errors.is_empty() {
        for e in &errors {
            eprintln!("vendor-releases: fout: {e}");
        }
        exit(1);
    }

    let vendor = root.join("vendor");
    let mut problems = Vec::new();

    if !check {
        // Verouderde inhoud opruimen: vendor/typst en de mappen van niet-Typst-releases.
        let _ = fs::remove_dir_all(vendor.join("typst"));
        for name in ["firda-css"] {
            let listed = plan.iter().any(|(d, _, t)| !t && d.repo.split_once('.').map(|(_, n)| n) == Some(name));
            if !listed {
                let _ = fs::remove_dir_all(vendor.join(name));
            }
        }
        for (d, _, is_typst) in &plan {
            if !is_typst {
                let name = d.repo.split_once('.').map(|(_, n)| n).unwrap_or(&d.repo);
                let _ = fs::remove_dir_all(vendor.join(name));
            }
        }
    }

    let mut expected_typst: BTreeMap<PathBuf, Vec<u8>> = BTreeMap::new();
    for (d, install, is_typst) in &plan {
        if *is_typst {
            let local = install.join("local");
            if check {
                for (p, b) in files(&local) {
                    expected_typst.insert(p, b);
                }
            } else {
                for name in fs::read_dir(&local).unwrap_or_else(|_| fail("local/ lezen")).flatten() {
                    let target = vendor.join("typst/local").join(name.file_name());
                    let _ = fs::remove_dir_all(&target);
                    copy_dir(&name.path(), &target).unwrap_or_else(|e| fail(&format!("kopiëren: {e}")));
                }
                println!("vendor-releases: {}@{} -> vendor/typst/local", d.repo, d.version);
            }
        } else {
            let name = d.repo.split_once('.').map(|(_, n)| n).unwrap_or(&d.repo).to_string();
            let target = vendor.join(&name);
            if check {
                if files(install) != files(&target) {
                    problems.push(format!("vendor/{name} komt niet overeen met {}@{}", d.repo, d.version));
                }
            } else {
                copy_dir(install, &target).unwrap_or_else(|e| fail(&format!("kopiëren: {e}")));
                println!("vendor-releases: {}@{} -> vendor/{name}", d.repo, d.version);
            }
        }
    }

    if check {
        let has_typst = plan.iter().any(|(_, _, t)| *t);
        let actual = files(&vendor.join("typst/local"));
        if has_typst || vendor.join("typst").exists() {
            if expected_typst != actual {
                problems.push("vendor/typst komt niet overeen met de vastgezette Typst-releases".to_string());
            }
        }
        for name in ["firda-css"] {
            let listed = plan.iter().any(|(d, _, t)| !t && d.repo.split_once('.').map(|(_, n)| n) == Some(name));
            if !listed && vendor.join(name).exists() {
                problems.push(format!("vendor/{name} bestaat nog, maar {} hoort niet meer bij de vastgezette releases", name));
            }
        }
        if !problems.is_empty() {
            for p in &problems {
                eprintln!("vendor-releases: fout: {p}");
            }
            eprintln!("vendor-releases: draai mise install of rust-script scripts/vendor-releases.rs");
            exit(1);
        }
        println!("vendor-releases: vendor/ klopt met de vastgezette releases");
    }
}
