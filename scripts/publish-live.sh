#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dest="/var/www/api-jonathanhays-ai"

sudo install -d -m 0755 "$dest" "$dest/assets"
sudo install -m 0644 "$repo_root/index.html" "$dest/index.html"

for asset in "$repo_root"/assets/*; do
  if [[ -f "$asset" ]]; then
    sudo install -m 0644 "$asset" "$dest/assets/$(basename "$asset")"
  fi
done

echo "Published developer.keepsafe.ai to $dest"
