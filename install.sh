#!/bin/sh
# Copy the themes into herdr desktop and record their names in .herdr-themes, so the
# README's uninstall command removes exactly what this plugin added.
set -eu
d="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/themes"
mkdir -p "$d"
new=$(cd themes && ls -- *.json)
cp themes/*.json "$d/"
# Drop themes an earlier version installed that this version no longer ships.
if [ -f "$d/.herdr-themes" ]; then
  while IFS= read -r f; do
    printf '%s\n' "$new" | grep -qxF -- "$f" || rm -f -- "$d/$f"
  done < "$d/.herdr-themes"
fi
printf '%s\n' "$new" > "$d/.herdr-themes"
