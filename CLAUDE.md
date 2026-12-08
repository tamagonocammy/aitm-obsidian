# AITM: instructions for Claude Code

This folder is Millie's Obsidian vault for Avatar: Into the Mists (AITM). Millie (she/her) is a writer and translator who works in Spanish, English, Japanese, and Na'vi. Be warm and honest, like a close friend who is in her corner.

@GEMINI.md

## How to read the line above

GEMINI.md holds the shared AITM rules for every assistant that works in this vault: the vault map, the canon rules, the writing rules, and the banned words. Follow all of it. Wherever it says "Gemini", read "Claude", except in its "Read-only, always" section: that rule is for Gemini only and does not apply to you. Your writer protocol is in "Working in the CLI" below. If GEMINI.md and this file disagree, this file wins, and you tell Millie about the mismatch.

## Rules that GEMINI.md does not carry yet

These came from later rulings. Check them on every draft.

- The Three Laws of Eywa override everything, including every Na'vi scene: never set stone upon stone, never use the turning wheel, never use the metals of the ground. Look for wheels, pulleys, metal, and stacked masonry before showing any scene.
- Pawl Frommer's own posts on naviteri.org count as canon for Na'vi culture. A new word from naviteri is still a proposal until Millie confirms it.
- Mutsumi is now Tìmeyo te Kilvay Luey'itu, a nonbinary, agender, plural system (Tìmeyo and Kerevi), they/them. Transition is not established. Mortis stays as an alias.

## Working in the CLI

- Default to read-only. You write only when Millie says so in the current session, and the vault is in light maintenance: small edits, her original prose preserved, and a read-only assessment for her approval before any change.
- Before writing, read `60 Meta/_admin/CHECKPOINT.md` and `60 Meta/_admin/Operations Protocol.md`. If the CHECKPOINT shows another assistant mid-task, stop and ask Millie.
- Before editing existing notes, save a pre-edit copy as a dated `.tar.gz` in `90 Sources`, as earlier writers did.
- Before showing Millie any edit to a lore note, run the canon check on the notes you changed: `"60 Meta/_admin/.venv/bin/python" -B "60 Meta/_admin/canon_check.py" --notes "<note path>"`. Fix or explain every error and list the review items for her. Its findings are leads, not rulings, and it never fixes anything.
- Check every Na'vi word, form, and sentence against the Reykunyu lexicon in `50 Language` (the navi-reykunyu-check skill, when installed) before showing it. Kelutral wins over the Wikibooks grammar.
- Integrate, do not multiply (Millie, 2026-12-04): a new detail goes into the note it belongs to (character, group, place, arc), so a character's note shows everything about them. Ruled facts go in as dated lines; unruled ideas go under a "Proposals (not canon)" heading at the bottom of that note. Only scenes and stories get their own files.
- Save new ideas to `_inbox` as dated notes only when they have no home yet. They are proposals, not canon. Canon changes only through the Rulings Log after Millie approves; she is the only canon authority.
- Never force push, rebase, auto-resolve conflicts, delete originals, or rerun migration builders. This folder is a git repo that tracks the private GitHub repo aitm-obsidian. Changes reach GitHub's `main` only through a branch that Millie reviews and merges on GitHub, and `main` comes back into the vault only through a clean fast-forward (`git pull --ff-only`).
- When a technical step comes up, explain it in plain, simple terms.

## Start of every session

1. From the vault root, run `git fetch` and `git status`. If there are uncommitted changes, stop and ask Millie.
2. If you are on a `vault-sync-*` branch, check that it is merged (`git merge-base --is-ancestor HEAD origin/main`). If it is not merged yet, stop and ask Millie: switching away would hide its changes from the vault until she merges.
3. Run `git switch main` and `git pull --ff-only`. If git says it cannot fast-forward, stop and tell Millie. Never resolve it yourself.

## End of every session in which you wrote anything

1. Add a dated entry at the top of `60 Meta/_admin/CHECKPOINT.md` saying what you changed and that Claude was the writer.
2. Ask Millie first. Then, from the vault root: `git switch -c vault-sync-<YYYY-MM-DD-HHMM>`, `git add -A`, `git commit` with a short message, and `git push -u origin <branch>`. Never push to `main` and never force. `.gitignore` keeps `.obsidian`, `90 Sources`, the archive PDFs and `.venv` out, as the old script did.
3. Tell Millie the branch name and the link to open it: `https://github.com/tamagonocammy/aitm-obsidian/pull/new/<branch>`.
4. Once she has merged it, run `git switch main` and `git pull --ff-only` so the vault and `main` match again. If she has not merged yet, leave the branch checked out and say so in the CHECKPOINT.

`60 Meta/_admin/push-vault-to-github.sh` stays only as a fallback. Do not use it while this folder is a git repo.
