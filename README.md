# Avatar: Into the Mists (AITM)

Avatar: Into the Mists is a fan alternate universe set on Pandora, written by Millie. It follows the Astikasya Clan at Sheltering Falls, a clan formed from loss, migration, and adaptation by three families: Samaya, Haykxa, and Ngotxì. Characters from several anime are reimagined as Na'vi, fully adapted to Pandoran life, culture, and spirituality, alongside original characters, many of them children. The tone is poetic, intimate, and queer, built on trauma, healing, found family, and the connection to Eywa.

This repository is a private backup of Millie's Obsidian vault, also called "Into the Mists". It is written for Millie and for the assistants (Claude, ChatGPT, Gemini) that help her.

## The vault wins

The Obsidian vault on Millie's computer is the single source of truth for AITM. This repository is a copy of it and a read-only window for assistants. Nothing flows from GitHub back into the vault.

- If a note here disagrees with the vault, the vault is right.
- If a project document, chat, or older file disagrees with the vault, the vault is right.
- Do not edit canon through this repository. Changes are made in the vault, and the next backup carries them here.
- Never force push, rebase, or auto-resolve conflicts in this repository.

The copy is made by `tools/push-vault-to-github.sh` (kept with Millie's project files, not in this repository). It copies the vault into a fresh clone, adds files without deleting anything, and pushes a new branch named `vault-sync-<date>`. Millie reviews it and merges it into `main` on GitHub.

## Folder map

| Folder | What lives there |
|---|---|
| `00 Home` | Home, `INDEX`, `Canon Rules`, `Rulings Log`, `Open Questions`, and `How This Vault Works` |
| `10 Characters` | One note per person, named by the Na'vi name alone. Facts sit in the properties at the top of each note |
| `20 Groups` | Families, factions, the clan, and `Relationship Lore` |
| `30 World` | Places, customs, and technology |
| `40 Story` | `Timeline`, plus `Arcs`, `Eras`, and `Scenes` |
| `50 Language` | Na'vi references: the Reykunyu lexicon, case forms, family terms, proverbs, accent notes, Reef Na'vi, and the name audit |
| `60 Meta` | Notes about the project itself. `_admin` holds `CHECKPOINT`, `Operations Protocol`, and the canon check script |
| `99 Archive` | The original files from before the migration of 2026-11-11, untouched |
| `_inbox` | New ideas as dated notes, waiting for a ruling |
| `_templates` | Templates for Character, Group, Place, Arc, and Scene notes |
| `tools` | Scripts that build the NotebookLM and Gemini bundles from the notes |
| `.github` | The workflow that builds those bundles on each push to `main` |

`GEMINI.md` at the top level holds the rules Gemini loads when it opens the vault. `90 Sources` (PDFs and backup tarballs) exists only on Millie's computer and is not in this repository.

## Where to look first

1. `60 Meta/_admin/CHECKPOINT.md` says where the last writer stopped and who is writing now.
2. `00 Home/Canon Rules.md` holds the rules every note and scene must follow.
3. `00 Home/INDEX.md` gives the reading order and a roster of characters.
4. `00 Home/Rulings Log.md` records every decision Millie has approved. It wins over older text.
5. `00 Home/Open Questions.md` lists what is still waiting on Millie. None of it is canon.

After that, read only the notes the question needs. The vault is large, and one question rarely needs more than a few notes.

## Proposals and canon

Millie is the only canon authority.

- A new idea, from any chat or any assistant, is a proposal. It goes into `_inbox` as a dated note, such as `2026-11-28 Navigating - The Walk Up to the Falls.md`.
- A proposal becomes canon only when Millie approves it and it is entered in the Rulings Log. Then the note is filed in its folder.
- Anything marked `tentative`, proposal, or speculation stays that way until she rules.
- In a note's properties, an empty field means "not established". It never means cis, and nobody fills it in to tidy up.
- Only one writer works on the vault at a time. A writer updates `CHECKPOINT` before stopping.

## Canon rules in short

The full list is in `00 Home/Canon Rules.md`. These are the ones assistants break most often.

- The Three Laws of Eywa override everything else: never set stone upon stone, never use the turning wheel, never use the metals of the ground.
- Na'vi have no written language. Nobody Na'vi reads or writes.
- Na'vi never use contractions in speech. Sänrri does not either. Humans, Recoms, and avatar drivers do.
- Never invent Na'vi words. Check them against the lexicon in `50 Language` and Reykunyu. A word is canon only after Millie confirms it.
- Always use Na'vi names, never the original anime names.

`60 Meta/_admin/canon_check.py` is a read-only lint for these rules. It reports findings and never fixes anything. The newest full report is in `60 Meta/_admin/reports`.

## Credits

Rawìl, Notä, and the Jeturk twins (Tulìpey and Eantu) are original characters by `@lindholm_lizzie`. That credit stays attached wherever they appear.

The character source series are Witch from Mercury, Chainsaw Man, Bocchi the Rock!, MyGO!!!!!, Ave Mujica, Jujutsu Kaisen, Soul Eater, Alien Stage, Zombie Stage, Gurren Lagann, and Madoka Magica. Tamtey Kataru'ite comes from Avatar: Frontiers of Pandora. Avatar and Pandora belong to their creators, and this is an unofficial fan work.
