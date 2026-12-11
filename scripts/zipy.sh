#!/usr/bin/env bash
# Zabalí každý skill do zipu pro claude.ai a desktopovou aplikaci Claude
# (Nastavení → Možnosti → Skills → nahrát). Zip obsahuje složku skillu,
# bez evalů. Výsledek je v dist/.
set -euo pipefail

koren="$(cd "$(dirname "$0")/.." && pwd)"
rm -rf "$koren/dist"
mkdir -p "$koren/dist"
cd "$koren/plugins/lustro/skills"
for skill in */; do
  skill="${skill%/}"
  [ -f "$skill/SKILL.md" ] || continue
  zip -qr "$koren/dist/$skill.zip" "$skill" -x "$skill/evals/*" '*.DS_Store'
  echo "dist/$skill.zip"
done
