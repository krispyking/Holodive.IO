# Deploying holodive.io

The site is plain static files — no build step, no dependencies. Whatever is in this
repo root **is** the deployment.

## Deploy

```bash
npx wrangler login      # once
./deploy.sh             # production
./deploy.sh preview     # preview URL only
```

## Verify

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://holodive.io/demo/            # 200
curl -s -o /dev/null -w '%{http_code}\n' https://holodive.io/nope/            # 404
```

## History and why there is no CI

`.github/workflows/deploy.yml` deployed with `wrangler pages deploy` on every push to
`main`. Its `CF_API_TOKEN` secret stopped working around 24 June 2026 — Cloudflare
returns `Invalid access token [code: 9109]` — and every deploy after that failed while
the site stayed on the June build. The workflow was removed on 2026-11-29 rather than
left failing on every commit.

To restore push-to-deploy, either:

1. **Deploy from a machine** (current): `./deploy.sh`.
2. **Restore CI**: create a Cloudflare API token with *Account → Cloudflare Pages: Edit*
   and save it as the repo secret `CF_API_TOKEN`, then re-add a workflow running
   `npx wrangler pages deploy . --project-name holodive-io --branch main`.
3. **Git integration**: connect this repo to the `holodive-io` Pages project in the
   Cloudflare dashboard, then no token is needed at all — pushes build automatically.

## Project facts

| Item | Value |
|---|---|
| Pages project | `holodive-io` |
| Account ID | `700722ca3307aa5d8a9895e98fbf57c6` |
| Domains | holodive.io, www.holodive.io, holodive-io.pages.dev |
| Demo | `/demo/` — self-contained, `?lens=` / `?run=` deep links |
