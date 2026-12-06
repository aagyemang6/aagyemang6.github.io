#!/bin/sh
# Stamp every page's stylesheet link with a hash of styles.css, e.g. styles.css?v=1a2b3c4d.
# Browsers cache styles.css for up to 10 minutes on GitHub Pages; a new ?v= makes them
# fetch the new file right away. Run this after editing styles.css, before committing.
set -e
cd "$(dirname "$0")"
v=$(shasum styles.css | cut -c1-8)
for f in *.html projects/*.html; do
  sed -i.bak -E "s#(href=\"(\.\./)?styles\.css)(\?v=[0-9a-f]+)?\"#\1?v=$v\"#" "$f" && rm "$f.bak"
done
echo "styles.css?v=$v"
