#!/usr/bin/env bash
# Publish the contents of site/ to the live website https://kalender.jinxi.de
# Usage:  ./deploy.sh
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/site/"
DEST="/var/www/kalender/"

# Warn if there are uncommitted changes (deploying is still allowed)
if ! git -C "$SRC" diff --quiet HEAD -- . 2>/dev/null || [ -n "$(git -C "$SRC" ls-files --others --exclude-standard -- .)" ]; then
  echo "⚠  Note: site/ has changes that are not committed to git yet."
fi

# Copy files; --delete removes files on the server that no longer exist in site/
rsync -rt --delete --chmod=D755,F644 "$SRC" "$DEST"

echo "✓ Deployed $(git -C "$SRC" rev-parse --short HEAD 2>/dev/null || echo '(no commit)') to https://kalender.jinxi.de"
