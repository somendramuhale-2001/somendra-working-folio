#!/bin/sh
# Runs on Vercel only. Puts the page (not the drawing images) in "public".
# The image address comes from folio-config.js; if that still holds the placeholder,
# it is worked out from the GitHub repository Vercel is building.
set -e
rm -rf public && mkdir public
cp index.html thumb.png public/
if grep -q "YOUR-GITHUB-USERNAME" folio-config.js && [ -n "$VERCEL_GIT_REPO_OWNER" ] && [ -n "$VERCEL_GIT_REPO_SLUG" ]; then
  OWNER=$(echo "$VERCEL_GIT_REPO_OWNER" | tr 'A-Z' 'a-z')
  echo "window.FOLIO_IMG = \"https://$OWNER.github.io/$VERCEL_GIT_REPO_SLUG/\";" > public/folio-config.js
else
  cp folio-config.js public/
fi
echo "Images from: $(cat public/folio-config.js | tail -1)"
