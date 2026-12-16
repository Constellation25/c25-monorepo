#!/usr/bin/env bash
set -e
REPO="$1"
if [ -z "$REPO" ]; then echo "Usage: ./hydrate_dependent.sh <owner/repo>"; exit 1; fi
DEST="$HOME/github_sync/$REPO"
if [ ! -d "$DEST/.git" ]; then
  echo "[C25 HYDRATE] Dependent $REPO was pruned for storage. Cloning from GitHub..."
  mkdir -p "$(dirname "$DEST")"
  gh repo clone "$REPO" "$DEST"
fi
echo "$DEST"
