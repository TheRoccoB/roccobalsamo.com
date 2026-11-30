#!/usr/bin/env bash
# Deploys everything in public/ to Cloudflare Pages (project "roccobalsamo").
# The Cloudflare token comes from 1Password via bin/op-env (see SECRETS.md).
set -euo pipefail
cd "$(dirname "$0")"
bin/op-env npx --yes wrangler@4 pages deploy --branch main
