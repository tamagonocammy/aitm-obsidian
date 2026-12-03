#!/bin/bash
# Copies the live Obsidian vault into a fresh clone of the GitHub backup and pushes it
# as a NEW branch (never main, never forced). You review and merge it on GitHub.
set -euo pipefail

VAULT="$HOME/Downloads/Escritura Creativa/Into the Mists"
BRANCH="vault-sync-$(date +%Y-%m-%d-%H%M)"
WORK="$(mktemp -d)"

git clone https://github.com/tamagonocammy/aitm-obsidian.git "$WORK/repo"
cd "$WORK/repo"
git checkout -b "$BRANCH"

# Copy only. No --delete, so nothing already in the backup is removed.
rsync -a \
  --exclude='.git' --exclude='.DS_Store' --exclude='.obsidian/' --exclude='.venv/' \
  --exclude='90 Sources/' --exclude='_backup_*' \
  --exclude='99 Archive/*.pdf' --exclude='99 Archive/*.docx' \
  --exclude='catppuccin-bandito-mocha/' --exclude='*.terminal' \
  "$VAULT/" ./

git add -A
if git diff --cached --quiet; then
  echo "Nothing to push: the backup already matches the vault."
  exit 0
fi

echo
echo "Files that will be pushed:"
git diff --cached --stat | tail -n 60
echo

git commit -q -m "Sync the live vault to the backup"
git push -u origin "$BRANCH"

echo
echo "Done. Branch: $BRANCH"
echo "Open https://github.com/tamagonocammy/aitm-obsidian/pull/new/$BRANCH to review and merge."
