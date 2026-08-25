#!/usr/bin/env bash
set -euo pipefail

# Preserve signed sessions and links during migration from the official app.
# This label is a stable but undocumented umbrelOS compatibility detail.
APP_SVJ_PAPERLESS_LEGACY_SECRET_KEY="$(derive_entropy "app-paperless-seed")"
export APP_SVJ_PAPERLESS_LEGACY_SECRET_KEY
APP_SVJ_PAPERLESS_LEGACY_ADMIN_PASSWORD="$(derive_entropy "app-paperless-seed-APP_PASSWORD")"
export APP_SVJ_PAPERLESS_LEGACY_ADMIN_PASSWORD

for directory in \
  "${UMBREL_ROOT}/home/svj-paperless" \
  "${UMBREL_ROOT}/home/svj-paperless/consume" \
  "${UMBREL_ROOT}/home/svj-paperless/export"
do
  mkdir -p -- "$directory"
  chown 1000:1000 -- "$directory"
done
