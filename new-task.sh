#!/usr/bin/env bash
# Usage: new-task.sh <repo-name> "<one-line purpose>"
# Settings (set once in ~/.bashrc or ~/.zshrc):
#   export TEMPLATES_DIR=~/dev-templates                   # folder with these templates
#   export GIT_REMOTE_BASE=git@gitlab.example.org:mygroup   # where new repos are pushed (empty = no push)
#   export REPO_LIST=~/repos.txt                            # list used by the mirror script (optional)
set -euo pipefail
NAME=$1; PURPOSE=$2
T=${TEMPLATES_DIR:-$(cd "$(dirname "$0")" && pwd)}
REMOTE=${GIT_REMOTE_BASE:-}
TODAY=$(date +%F)

mkdir -p "$NAME"/{docs,notebooks,src,scripts,results/figures,.claude/commands,.githooks}
cd "$NAME"

fill() { sed -e "s|<repo>|$NAME|g" -e "s|<one-line purpose>|$PURPOSE|g" \
             -e "s|<one line>|$PURPOSE|g" -e "s|<date>|$TODAY|g" "$1"; }

fill "$T/README.md"   > README.md
fill "$T/CLAUDE.md"   > CLAUDE.md
fill "$T/PROGRESS.md" > PROGRESS.md
cp "$T/explaining.md" .claude/explaining.md
cp "$T/wrap.md"       .claude/commands/wrap.md
cp "$T/glossary.md"   docs/glossary.md
cp "$T/gitignore"     .gitignore
cp "$T/githooks/pre-commit" .githooks/pre-commit
chmod +x .githooks/pre-commit
echo "# results: which script or notebook made each file" > results/README.md

git init -q -b main
git config core.hooksPath .githooks
git add .
git commit -qm "init: $NAME"

if [ -n "$REMOTE" ]; then
  git remote add origin "$REMOTE/$NAME.git"
  git push -u origin main
  [ -n "${REPO_LIST:-}" ] && echo "$NAME" >> "$REPO_LIST"
else
  echo "GIT_REMOTE_BASE not set: created locally only."
fi
echo "Created $NAME. Fill in the <...> fields in CLAUDE.md first."
