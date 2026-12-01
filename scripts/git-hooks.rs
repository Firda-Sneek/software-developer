#!/usr/bin/env rust-script
//! Local git hook checks for issue-branch names and commit messages.
//!
//! Subcommands (run from the repository root, via the hooks in `.githooks/`):
//!
//! - `pre-commit`: refuses a commit on `main` or on a branch that is not
//!   `<issuenummer>-korte-omschrijving`. A detached HEAD (rebase, cherry-pick)
//!   is allowed so those flows keep working.
//! - `commit-msg <bestand>`: requires `Refs #n` (the number of the issue
//!   branch, when there is one) and a `Signed-off-by:` line. Merge commits and
//!   `fixup!` / `squash!` / `amend!` messages are skipped. Closing keywords
//!   (`Closes #n`, `Fixes #n`, `Resolves #n`) belong in the PR description, not
//!   in a commit; the hook rejects them. `Closes #n` itself is only checked in
//!   CI, because a hook cannot see the PR description.
//! - `--help`: short usage.
//!
//! Activate the hooks once per clone with `mise run hooks`.

use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};
use std::{env, fs};

const USAGE: &str = "Gebruik: rust-script scripts/git-hooks.rs <pre-commit|commit-msg [bestand]>\n\
  pre-commit          weigert main en een branch die niet naar een issue heet\n\
  commit-msg <file>   eist Refs #n en Signed-off-by in het commitbericht";

const ISSUE_BRANCH_HELP: &str =
    "Gebruik <issuenummer>-korte-omschrijving (alleen kleine letters, cijfers en streepjes), \
bijvoorbeeld 24-issue-branches. Maak hem met: gh issue develop <n> --checkout";

const MAIN_HELP: &str =
    "Je kunt niet direct op main committen. Maak een issue-branch met: gh issue develop <n> --checkout";

// ---------------------------------------------------------------------------
// Branch names
// ---------------------------------------------------------------------------

/// A branch named after its issue: `24-issue-branches`.
fn is_issue_branch(name: &str) -> bool {
    let mut chars = name.chars();
    let Some(first) = chars.next() else {
        return false;
    };
    if !first.is_ascii_digit() {
        return false;
    }
    let mut saw_hyphen = false;
    let mut after_hyphen = false;
    for c in chars {
        if !saw_hyphen {
            if c.is_ascii_digit() {
                continue;
            }
            if c == '-' {
                saw_hyphen = true;
                continue;
            }
            return false;
        }
        if c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-' {
            after_hyphen = true;
            continue;
        }
        return false;
    }
    saw_hyphen && after_hyphen
}

fn issue_number(branch: &str) -> Option<u32> {
    if !is_issue_branch(branch) {
        return None;
    }
    let digits: String = branch.chars().take_while(|c| c.is_ascii_digit()).collect();
    digits.parse().ok()
}

/// `Ok(None)` means a detached HEAD (rebase, cherry-pick): do not block.
fn check_branch(name: Option<&str>) -> Result<(), String> {
    let Some(name) = name else {
        return Ok(());
    };
    if name == "main" {
        return Err(MAIN_HELP.to_string());
    }
    if name.starts_with("dependabot/") {
        return Ok(());
    }
    if is_issue_branch(name) {
        return Ok(());
    }
    Err(format!(
        "De branch '{name}' heet niet naar een issue. {ISSUE_BRANCH_HELP}"
    ))
}

// ---------------------------------------------------------------------------
// Commit messages
// ---------------------------------------------------------------------------

fn first_line(message: &str) -> &str {
    message.lines().next().unwrap_or("").trim()
}

fn is_skippable_commit(message: &str, merge_in_progress: bool) -> bool {
    if merge_in_progress {
        return true;
    }
    let first = first_line(message);
    first.starts_with("Merge ")
        || first.starts_with("fixup!")
        || first.starts_with("squash!")
        || first.starts_with("amend!")
}

fn is_ident_char(c: char) -> bool {
    c.is_ascii_alphanumeric() || c == '_'
}

fn is_repo_char(c: char) -> bool {
    c.is_ascii_alphanumeric() || c == '_' || c == '.' || c == '-'
}

/// Walk `hay` for ASCII `needle` at a word boundary and call `each` with the
/// text after the match. `hay` may contain UTF-8; `needle` is ASCII.
fn for_each_after<'a>(hay: &'a str, needle: &str, mut each: impl FnMut(&'a str) -> bool) {
    let mut rest = hay;
    while let Some(pos) = rest.find(needle) {
        let before_ok = pos == 0
            || rest[..pos]
                .chars()
                .next_back()
                .is_none_or(|c| !is_ident_char(c));
        let after = &rest[pos + needle.len()..];
        rest = after;
        if before_ok && each(after) {
            return;
        }
    }
}

fn parse_leading_issue(after_hash: &str) -> Option<u32> {
    let digits: String = after_hash.chars().take_while(|c| c.is_ascii_digit()).collect();
    if digits.is_empty() {
        None
    } else {
        digits.parse().ok()
    }
}

fn refs_numbers(message: &str) -> Vec<u32> {
    let hay = message.to_ascii_lowercase();
    let mut nums = Vec::new();
    for_each_after(&hay, "refs", |after| {
        let after_kw = after.trim_start_matches(|c: char| c == ' ' || c == '\t');
        if let Some(after_hash) = after_kw.strip_prefix('#') {
            if let Some(n) = parse_leading_issue(after_hash) {
                nums.push(n);
            }
        }
        false
    });
    nums
}

/// Optional `owner/repo` as in `Firda-Sneek/software-developer#8`.
fn skip_optional_repo(s: &str) -> &str {
    let mut saw_slash = false;
    let mut after_slash = false;
    let mut end = 0;
    for (i, c) in s.char_indices() {
        if c == '/' {
            if saw_slash {
                return s;
            }
            saw_slash = true;
            end = i + 1;
            continue;
        }
        if is_repo_char(c) {
            if saw_slash {
                after_slash = true;
            }
            end = i + c.len_utf8();
            continue;
        }
        break;
    }
    if saw_slash && after_slash {
        match s.get(end..) {
            Some(rest) => rest,
            None => s,
        }
    } else {
        s
    }
}

fn has_closing_keyword(message: &str) -> bool {
    let hay = message.to_ascii_lowercase();
    // Longer keywords first so "closes" is not parsed as "close".
    const KEYWORDS: [&str; 9] = [
        "closes", "closed", "close", "fixes", "fixed", "fix", "resolves", "resolved", "resolve",
    ];
    for kw in KEYWORDS {
        let mut found = false;
        for_each_after(&hay, kw, |after| {
            if after.chars().next().is_some_and(is_ident_char) {
                return false;
            }
            let after = after.trim_start_matches(':').trim_start();
            let after = skip_optional_repo(after).trim_start();
            if let Some(after_hash) = after.strip_prefix('#') {
                if parse_leading_issue(after_hash).is_some() {
                    found = true;
                    return true;
                }
            }
            false
        });
        if found {
            return true;
        }
    }
    false
}

fn has_signed_off_by(message: &str) -> bool {
    for line in message.lines() {
        let line = line.trim();
        let lower = line.to_ascii_lowercase();
        let Some(rest) = lower
            .strip_prefix("signed-off-by:")
            .and_then(|_| line.split_once(':').map(|(_, r)| r))
        else {
            continue;
        };
        let rest = rest.trim();
        let Some((name, after_lt)) = rest.rsplit_once('<') else {
            continue;
        };
        if name.trim().is_empty() || !after_lt.ends_with('>') {
            continue;
        }
        let email = after_lt.trim_end_matches('>').trim();
        if email.contains('@') && !email.starts_with('@') && !email.ends_with('@') {
            return true;
        }
    }
    false
}

fn check_commit_message(
    message: &str,
    branch: Option<&str>,
    merge_in_progress: bool,
) -> Result<(), String> {
    if is_skippable_commit(message, merge_in_progress) {
        return Ok(());
    }

    if has_closing_keyword(message) {
        return Err(
            "In een commitbericht hoort 'Refs #n', niet 'Closes #n', 'Fixes #n' of 'Resolves #n'. \
Die sluitwoorden zet je in de PR-beschrijving, zodat GitHub het issue sluit bij de merge."
                .to_string(),
        );
    }

    let expected = branch.and_then(issue_number);
    let refs = refs_numbers(message);
    if refs.is_empty() {
        return Err(match expected {
            Some(n) => format!(
                "Het commitbericht bevat geen 'Refs #{n}'. Zet 'Refs #{n}' in het bericht \
(nooit Closes of Fixes) en commit met: git commit -s"
            ),
            None => "Het commitbericht bevat geen 'Refs #n'. Zet 'Refs #<issuenummer>' in het bericht \
(nooit Closes of Fixes) en commit met: git commit -s"
                .to_string(),
        });
    }
    if let Some(n) = expected {
        if !refs.contains(&n) {
            return Err(format!(
                "Het commitbericht moet 'Refs #{n}' bevatten (het issue van deze branch), \
niet alleen {}.",
                refs.iter()
                    .map(|r| format!("Refs #{r}"))
                    .collect::<Vec<_>>()
                    .join(", ")
            ));
        }
    }

    if !has_signed_off_by(message) {
        return Err(
            "Het commitbericht bevat geen 'Signed-off-by:'-regel. Commit met: git commit -s"
                .to_string(),
        );
    }

    Ok(())
}

// ---------------------------------------------------------------------------
// Git helpers
// ---------------------------------------------------------------------------

fn git_stdout(args: &[&str]) -> Result<String, String> {
    let output = Command::new("git")
        .args(args)
        .output()
        .map_err(|e| format!("git kon niet worden gestart: {e}"))?;
    if !output.status.success() {
        let stderr = String::from_utf8_lossy(&output.stderr);
        let stderr = stderr.trim();
        if stderr.is_empty() {
            return Err(format!("git {} mislukt", args.join(" ")));
        }
        return Err(format!("git {} mislukt: {stderr}", args.join(" ")));
    }
    String::from_utf8(output.stdout).map_err(|_| "git-uitvoer is geen geldige UTF-8".to_string())
}

fn current_branch() -> Result<Option<String>, String> {
    let name = git_stdout(&["branch", "--show-current"])?;
    let name = name.trim();
    if name.is_empty() {
        Ok(None)
    } else {
        Ok(Some(name.to_string()))
    }
}

fn merge_in_progress() -> bool {
    let Ok(path) = git_stdout(&["rev-parse", "--git-path", "MERGE_HEAD"]) else {
        return false;
    };
    Path::new(path.trim()).exists()
}

// ---------------------------------------------------------------------------
// Subcommands
// ---------------------------------------------------------------------------

fn run_pre_commit() -> Result<(), String> {
    let branch = current_branch()?;
    check_branch(branch.as_deref())?;
    if let Some(name) = branch {
        println!("git-hooks: branch '{name}' is goed.");
    }
    Ok(())
}

fn run_commit_msg(path: &Path) -> Result<(), String> {
    let message = fs::read_to_string(path)
        .map_err(|e| format!("commitbericht {} kon niet worden gelezen: {e}", path.display()))?;
    let branch = current_branch()?;
    check_commit_message(&message, branch.as_deref(), merge_in_progress())?;
    Ok(())
}

fn run(args: &[String]) -> Result<(), String> {
    match args.first().map(String::as_str) {
        Some("pre-commit") => run_pre_commit(),
        Some("commit-msg") => {
            let path = args.get(1).map(String::as_str).filter(|s| !s.is_empty());
            let Some(path) = path else {
                return Err("commit-msg verwacht het pad naar het commitbericht (de hook geeft $1 door).".to_string());
            };
            run_commit_msg(&PathBuf::from(path))
        }
        Some("--help") | Some("-h") => {
            println!("{USAGE}");
            Ok(())
        }
        _ => Err(USAGE.to_string()),
    }
}

fn main() -> ExitCode {
    let args: Vec<String> = env::args().skip(1).collect();
    match run(&args) {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("git-hooks.rs: FOUT: {e}");
            ExitCode::FAILURE
        }
    }
}

// ---------------------------------------------------------------------------
// Tests: `mise run test-scripts`
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn issue_branch_names() {
        assert!(is_issue_branch("24-issue-branches"));
        assert!(is_issue_branch("1-a"));
        assert!(is_issue_branch("8-logo-op-alle-paginas"));
        assert!(!is_issue_branch("main"));
        assert!(!is_issue_branch("24"));
        assert!(!is_issue_branch("24-"));
        assert!(!is_issue_branch("-issue"));
        assert!(!is_issue_branch("24_issue_branches"));
        assert!(!is_issue_branch("24-Issue-Branches"));
        assert!(!is_issue_branch("fase-0-ci"));
        assert!(!is_issue_branch("24-issue_branches"));
        assert!(!is_issue_branch(""));
        assert_eq!(issue_number("24-issue-branches"), Some(24));
        assert_eq!(issue_number("main"), None);
    }

    #[test]
    fn branch_check_allows_issue_and_dependabot_skips_detached() {
        assert!(check_branch(None).is_ok());
        assert!(check_branch(Some("24-issue-branches")).is_ok());
        assert!(check_branch(Some("dependabot/npm_and_yarn/foo")).is_ok());
        assert!(check_branch(Some("main")).is_err());
        assert!(check_branch(Some("fase-0-ci")).is_err());
        let err = check_branch(Some("main")).unwrap_err();
        assert!(err.contains("niet direct op main"));
    }

    fn ok_msg(refs: &str) -> String {
        format!(
            "Korte uitleg.\n\n{refs}\n\nSigned-off-by: Imbotz <360191180+Imbotz@users.noreply.github.com>\n"
        )
    }

    #[test]
    fn good_message_on_issue_branch() {
        assert!(check_commit_message(&ok_msg("Refs #24"), Some("24-issue-branches"), false).is_ok());
    }

    #[test]
    fn message_may_have_other_refs_if_branch_number_is_present() {
        assert!(check_commit_message(
            &ok_msg("Refs #24\nRefs #8"),
            Some("24-issue-branches"),
            false
        )
        .is_ok());
    }

    #[test]
    fn missing_refs_is_an_error() {
        let msg = "Korte uitleg.\n\nSigned-off-by: Imbotz <imbotz@example.com>\n";
        let err = check_commit_message(msg, Some("24-issue-branches"), false).unwrap_err();
        assert!(err.contains("Refs #24"));
    }

    #[test]
    fn wrong_refs_number_is_an_error() {
        let err = check_commit_message(&ok_msg("Refs #8"), Some("24-issue-branches"), false)
            .unwrap_err();
        assert!(err.contains("Refs #24"));
        assert!(err.contains("Refs #8"));
    }

    #[test]
    fn missing_signed_off_by_is_an_error() {
        let err = check_commit_message("Uitleg\n\nRefs #24\n", Some("24-issue-branches"), false)
            .unwrap_err();
        assert!(err.contains("Signed-off-by"));
    }

    #[test]
    fn closes_in_commit_is_an_error() {
        let err = check_commit_message(&ok_msg("Refs #24\nCloses #24"), Some("24-issue-branches"), false)
            .unwrap_err();
        assert!(err.contains("Closes"));
        assert!(check_commit_message(
            &ok_msg("Refs #24\nFixes Firda-Sneek/software-developer#24"),
            Some("24-issue-branches"),
            false
        )
        .is_err());
    }

    #[test]
    fn skip_merge_and_fixup_and_squash() {
        let merge = "Merge branch '24-issue-branches'\n";
        assert!(check_commit_message(merge, Some("24-issue-branches"), false).is_ok());
        assert!(check_commit_message("fixup! Eerdere commit\n", Some("24-issue-branches"), false).is_ok());
        assert!(check_commit_message("squash! Eerdere commit\n", Some("24-issue-branches"), false).is_ok());
        assert!(check_commit_message("amend! Eerdere commit\n", Some("24-issue-branches"), false).is_ok());
        assert!(check_commit_message("zonder refs", Some("24-issue-branches"), true).is_ok());
    }

    #[test]
    fn detached_head_accepts_any_refs_number() {
        assert!(check_commit_message(&ok_msg("Refs #99"), None, false).is_ok());
        assert!(check_commit_message(
            "Uitleg\n\nSigned-off-by: A <a@b.c>\n",
            None,
            false
        )
        .is_err());
    }

    #[test]
    fn refs_is_case_insensitive() {
        assert!(check_commit_message(&ok_msg("refs #24"), Some("24-issue-branches"), false).is_ok());
    }

    #[test]
    fn signed_off_by_requires_name_and_email() {
        assert!(!has_signed_off_by("Signed-off-by:\n"));
        assert!(!has_signed_off_by("Signed-off-by: Imbotz\n"));
        assert!(!has_signed_off_by("Signed-off-by: <imbotz@example.com>\n"));
        assert!(has_signed_off_by(
            "Signed-off-by: Imbotz <360191180+Imbotz@users.noreply.github.com>\n"
        ));
    }

    #[test]
    fn prose_with_fix_is_not_a_closing_keyword() {
        assert!(!has_closing_keyword("This fix is documented. Refs #24"));
        assert!(has_closing_keyword("Fixes #24"));
        assert!(has_closing_keyword("closes: #8"));
        assert!(has_closing_keyword("Resolves Firda-Sneek/software-developer#8"));
    }
}
