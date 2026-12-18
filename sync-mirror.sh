#!/usr/bin/env bash
# Copy branches and tags of each repo in REPO_LIST from SRC_REMOTE_BASE to DST_REMOTE_BASE.
# Settings:
#   export SRC_REMOTE_BASE=git@gitlab.example.org:mygroup
#   export DST_REMOTE_BASE=git@github.com:myname
#   export REPO_LIST=~/repos.txt
set -euo pipefail
: "${SRC_REMOTE_BASE:?set SRC_REMOTE_BASE}"; : "${DST_REMOTE_BASE:?set DST_REMOTE_BASE}"
LIST=${REPO_LIST:-~/repos.txt}
CACHE=~/.mirror-cache; mkdir -p "$CACHE"

while read -r repo; do
  [ -z "$repo" ] && continue
  [ -d "$CACHE/$repo.git" ] || git clone -q --bare "$SRC_REMOTE_BASE/$repo.git" "$CACHE/$repo.git"
  git -C "$CACHE/$repo.git" fetch -q --prune origin '+refs/heads/*:refs/heads/*' '+refs/tags/*:refs/tags/*'
  git -C "$CACHE/$repo.git" push -q --prune "$DST_REMOTE_BASE/$repo.git" '+refs/heads/*:refs/heads/*' '+refs/tags/*:refs/tags/*'
  echo "synced $repo"
done < "$LIST"
