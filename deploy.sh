#!/usr/bin/env bash
# Deploy holodive.io to Cloudflare Pages.
#
# The repo has no build step: the working tree IS the site. Run this from the
# repo root after a `wrangler login` (one-time).
#
#   ./deploy.sh            # production
#   ./deploy.sh preview    # preview URL, does not touch holodive.io
set -euo pipefail

PROJECT="holodive-io"
MODE="${1:-production}"

if ! npx wrangler whoami >/dev/null 2>&1; then
  echo "Not logged in. Run:  npx wrangler login" >&2
  exit 1
fi

if [ "$MODE" = "preview" ]; then
  npx wrangler pages deploy . --project-name "$PROJECT" --branch "preview-$(date +%Y%m%d-%H%M)"
else
  npx wrangler pages deploy . --project-name "$PROJECT" --branch main --commit-dirty=true
fi

echo
echo "Verify:"
echo "  curl -s -o /dev/null -w '%{http_code}\\n' https://holodive.io/demo/"
echo "  curl -s -o /dev/null -w '%{http_code}\\n' https://holodive.io/this-page-does-not-exist/   # expect 404"
