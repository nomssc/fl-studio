#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="$root/dist"

rm -rf "$out"
mkdir -p "$out"

cd "$root/themes"
for dir in */; do
  flavor="${dir%/}"
  archive="${flavor#Catppuccin }"
  archive="${archive//é/e}"
  zip -rq "$out/${archive}.zip" "$flavor" -x "*.DS_Store"
done
