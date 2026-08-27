#!/usr/bin/env bash
# Reverses this public OAuth branding site by deleting its GitHub repository.
# This is irreversible at GitHub level; local files are deliberately retained.
set -euo pipefail

REPO="${1:-rosv-lane/hermes-gmail-calendar-oauth}"
EXPECTED="rosv-lane/hermes-gmail-calendar-oauth"

if [[ "$REPO" != "$EXPECTED" ]]; then
  printf 'Refusing: this helper is intentionally limited to %s\n' "$EXPECTED" >&2
  exit 2
fi

printf 'About to permanently delete GitHub repository: %s\n' "$REPO"
printf 'The GitHub Pages site will stop serving once GitHub removes the repository.\n'
read -r -p "Type the exact repository name to confirm: " CONFIRM
if [[ "$CONFIRM" != "$EXPECTED" ]]; then
  printf 'Cancelled. Nothing was deleted.\n'
  exit 1
fi

gh repo delete "$REPO" --yes
printf 'Deleted %s. Local project files were retained at %s.\n' "$REPO" "$(cd "$(dirname "$0")/.." && pwd)"
