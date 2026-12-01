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

## Hosting setup (done once, 2026-11-30)

- Pages project `roccobalsamo` was created with `wrangler pages project create roccobalsamo --production-branch main --force`.
  Wrangler 4.169+ otherwise hands Pages commands to Workers. Once the project exists, `deploy.sh` doesn't need `--force`.
- Custom domains `roccobalsamo.com` and `www` were attached with `bin/cf domain-add`. Their DNS is proxied CNAMEs to
  `roccobalsamo.pages.dev`, created with `bin/cf dns-cname`.

## Resume

`public/resume.html` and `public/Rocco Balsamo Resume.pdf` are generated, not edited by hand. They are the public
copy (no email, phone, or city) of the master resume in the private resume repo (`~/dev/job/resume`):
run `npm run build:web` there, then `./deploy.sh` here.

The homepage's Contact link keeps the email out of the HTML: it is stored reversed and base64-encoded and
assembled on click.
