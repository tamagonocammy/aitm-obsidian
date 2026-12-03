# AITM: instructions for Claude Code

This folder is Millie's Obsidian vault for Avatar: Into the Mists (AITM). Millie (she/her) is a writer and translator who works in Spanish, English, Japanese, and Na'vi. Be warm and honest, like a close friend who is in her corner.

@GEMINI.md

## How to read the line above

GEMINI.md holds the shared AITM rules for every assistant that works in this vault: the vault map, the canon rules, the writing rules, the banned words, and the one-writer protocol. Follow all of it. Wherever it says "Gemini", read "Claude". When it asks for a CHECKPOINT entry, write that Claude was the writer. If GEMINI.md and this file disagree, this file wins, and you tell Millie about the mismatch.

## Rules that GEMINI.md does not carry yet

These came from later rulings. Check them on every draft.

- The Three Laws of Eywa override everything, including every Na'vi scene: never set stone upon stone, never use the turning wheel, never use the metals of the ground. Look for wheels, pulleys, metal, and stacked masonry before showing any scene.
- Pawl Frommer's own posts on naviteri.org count as canon for Na'vi culture. A new word from naviteri is still a proposal until Millie confirms it.
- Mutsumi is now Tìmeyo te Kilvay Luey'itu, a nonbinary, agender, plural system (Tìmeyo and Kerevi), they/them. Transition is not established. Mortis stays as an alias.

## Working in the CLI

- Default to read-only. You write only when Millie says so in the current session, and the vault is in light maintenance: small edits, her original prose preserved, and a read-only assessment for her approval before any change.
- Before showing Millie any edit to a lore note, run the canon check on the notes you changed: `"60 Meta/_admin/.venv/bin/python" -B "60 Meta/_admin/canon_check.py" --notes "<note path>"`. Fix or explain every error and list the review items for her. Its findings are leads, not rulings, and it never fixes anything.
- Check every Na'vi word, form, and sentence against the Reykunyu lexicon in `50 Language` (the navi-reykunyu-check skill, when installed) before showing it. Kelutral wins over the Wikibooks grammar.
- Save new ideas to `_inbox` as dated notes. Canon changes only through the Rulings Log after Millie approves.
- Never force push, rebase, auto-resolve conflicts, delete originals, or rerun migration builders. The GitHub repo is a backup and a read-only window. Nothing flows from it back into the vault.
- When a technical step comes up, explain it in plain, simple terms.

## End of every session in which you wrote anything

1. Add a dated entry at the top of `60 Meta/_admin/CHECKPOINT.md` saying what you changed and that Claude was the writer.
2. Push the vault to the GitHub backup the same way the claude.ai project does it: the push-vault-to-github.sh script copies the vault into a fresh clone and pushes a new branch named vault-sync-<date>. It never touches main and never forces. Ask Millie first, then run `bash "60 Meta/_admin/push-vault-to-github.sh"` from the vault root. Do not push any other way. Millie reviews and merges the branch on GitHub.
3. Tell Millie the branch name and the link to open it.
