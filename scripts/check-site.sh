#!/bin/sh
# Site integrity check (D3511): fails if the published files still reference Manus or its CloudFront storage.
# Run from the repo root: sh scripts/check-site.sh
set -u
fail=0
for s in 'cloudfront.net' 'manus' '__manus__' 'leadconnectorhq' 'msgsndr'; do
  hits=$(grep -rIil --exclude-dir=.git --exclude-dir=.github --exclude-dir=scripts --exclude=README.md -- "$s" . || true)
  if [ -n "$hits" ]; then echo "FORBIDDEN '$s' in: $hits"; fail=1; fi
done
grep -q 'shortfilmlist' index.html || { echo "MISSING Film.io shortfilmlist iframe"; fail=1; }
[ "$(grep -o '\.pdf' index.html | wc -l)" -ge 2 ] || { echo "MISSING the two PDF links"; fail=1; }
for a in assets/filmio-logo.webp assets/hero-background.png assets/hollyshorts-logo-white.png; do [ -f "$a" ] || { echo "MISSING $a"; fail=1; }; done
[ $fail = 0 ] && echo "site check passed"
exit $fail
