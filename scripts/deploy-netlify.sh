#!/usr/bin/env bash
# Build the app and publish it to Netlify, served from the site root.
# Needs a one-time `npx netlify-cli login` and a linked site (.netlify/state.json, gitignored).
# Run with: pnpm deploy:netlify
set -euo pipefail

cd "$(dirname "$0")/.."

if [ ! -f .netlify/state.json ]; then
  echo "No Netlify site linked yet. Run: npx netlify-cli login, then npx netlify-cli link" >&2
  exit 1
fi

BASE_PATH=/ pnpm build
# SPA fallback: send deep links like /app/invoices to the app
echo '/*  /index.html  200' > dist/_redirects

npx --yes netlify-cli@27 deploy --prod --dir dist --no-build
