#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p data/clickhouse data/postgres data/redis letsencrypt
touch letsencrypt/acme.json
chmod 600 letsencrypt/acme.json

if [ -n "${CI:-}" ]; then
    npx envfill --defaults
else
    npx envfill
fi
