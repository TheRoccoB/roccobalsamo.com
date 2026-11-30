# Secrets

All API tokens live in the 1Password vault **roccobalsamo**, one item per token, value in the field `credential`.
Nothing about this project goes in the Simmer vaults.

Agents read them with the read-only service account **roccobalsamo-agents**. Its token is in
`~/.config/roccobalsamo/op-token` (mode 600). `bin/op-env <cmd>` resolves `.env.tpl` and runs `<cmd>`
with the secrets as env vars. Values are never written to disk, printed, or passed in argv.

Save a token (in your own terminal, after copying it in the browser): `bin/1pt <item-name>`

| Item | Service | Scope | Expiry | Reference |
|---|---|---|---|---|
| `cloudflare-token` | Cloudflare account-owned API token | roccobalsamo.com zone (Zone Read, DNS Edit) + account Pages Edit. Cloudflare name: roccobalsamo-deploy | 2027-11-30 | `op://roccobalsamo/cloudflare-token/credential` |

Wrappers that use them: `bin/cf`, `deploy.sh`. Changes made through the wrappers are logged to `logs/changes.log` (gitignored).
