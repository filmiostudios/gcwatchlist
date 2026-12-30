# Film.io Secret Short Film Gem List

Static source for <https://gcwatchlist.filmio.host/>.

- The Film.io `shortfilmlist` iframe is preserved.
- The PDF remains an immediate, ungated download.
- Visual assets are stored locally in this repository.
- GHL and automation integrations are managed separately and are not invoked by this page.

## Hosting

Hosted on Cloudflare Pages (project `filmio-gcwatchlist`) at <https://gcwatchlist.filmio.host/>. Cloudflare runs `scripts/check-site.sh` and publishes `index.html`, `assets/` and the other root web files after each merge to `main`. Pull requests run the same site check in GitHub Actions. The address moved from Manus to Cloudflare Pages on 24 Dec 2026.
