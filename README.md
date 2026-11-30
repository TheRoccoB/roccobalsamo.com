# roccobalsamo.com

Personal site. Plain static HTML in `public/`, no build step, hosted on Cloudflare Pages (project `roccobalsamo`).

- Deploy: `./deploy.sh` (uploads `public/` with wrangler; no GitHub connection)
- Preview locally: `python -m http.server -d public` and open http://localhost:8000
- API tokens: see SECRETS.md

## Email

`rb@roccobalsamo.com` forwards to Gmail through **Porkbun email forwarding** (configured at Porkbun).
DNS is on Cloudflare, so the zone must keep these records or forwarding breaks:

- `MX @ fwd1.porkbun.com` (priority 1)
- `MX @ fwd2.porkbun.com` (priority 1)
- `TXT @ "v=spf1 include:_spf.porkbun.com ~all"`
