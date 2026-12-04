#!/usr/bin/env bash
# Download the CODECRAFT static site (codecraft/ folder of codecraftth/kuroya)
# into .site/ so it can be served locally / on CodeSandbox.
set -euo pipefail

# If kuroya is private, set GH_TOKEN (read-only token for kuroya) first.
if [ -n "${GH_TOKEN:-}" ]; then
  REPO="${SOURCE_REPO:-https://x-access-token:${GH_TOKEN}@github.com/codecraftth/kuroya.git}"
else
  REPO="${SOURCE_REPO:-https://github.com/codecraftth/kuroya.git}"
fi
REF="${SOURCE_REF:-arena/6187de3a-kuroya}"
DEST=".site"

cd "$(dirname "$0")/.."

if [ -d "$DEST/.git" ]; then
  if [ "${1:-}" = "--update" ]; then
    echo "Updating $DEST from kuroya ($REF)..."
    git -C "$DEST" fetch --depth 1 origin "$REF"
    git -C "$DEST" reset --hard FETCH_HEAD
  else
    echo "$DEST already exists (run with --update to refresh)."
  fi
else
  echo "Cloning kuroya ($REF) into $DEST..."
  git clone --depth 1 --branch "$REF" "$REPO" "$DEST"
fi

test -f "$DEST/codecraft/index.html" || { echo "codecraft/index.html not found" >&2; exit 1; }
echo "Site ready: $DEST/codecraft"
