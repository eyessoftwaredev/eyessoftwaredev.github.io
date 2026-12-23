#!/usr/bin/env bash
# Copies each app's public pages into this repo.
set -euo pipefail
cd "$(dirname "$0")"
for app in faunota sunsize planimark tandemshot hangvista; do
  rm -rf "$app"; mkdir -p "$app"; cp -r "../$app/server/privacy/." "$app/"
done
git status --short
