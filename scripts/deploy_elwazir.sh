#!/usr/bin/env bash
# Deploy the static site to https://battles.elwazir.org (self-hosted Caddy).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG=battles
HOST=admin@ssh.elwazir.org
DEST=/mnt/ZFS/elwazir-apps/www/$SLUG
SSH='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT

# Plain HTML site: no build step. Ship only runtime files.
cp index.html manifest.json "$OUT"/
cp -R icons audio "$OUT"/
find "$OUT" -name '.*' -exec rm -rf {} +

chmod -R u=rwX,go=rX "$OUT"
[ -f "$OUT/index.html" ] || { echo "index.html missing, refusing to deploy" >&2; exit 1; }

eval "$SSH" "$HOST" "mkdir -p '$DEST'"
rsync -az --delete -e "$SSH" "$OUT"/ "$HOST:$DEST/"
echo "Deployed to https://$SLUG.elwazir.org/"
