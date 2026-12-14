#!/usr/bin/env bash
# Build the GitHub Pages site: one HTML page per specification file.
# Needs pandoc and npm. Usage: site/build.sh [output-dir]
set -euo pipefail

MERMAID_VERSION="12.4.1"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-$root/_site}"
site="$root/site"
repo_url="https://github.com/aasanchez/ocpp.md"

rm -rf "$out"
mkdir -p "$out/assets"
cp "$site/style.css" "$site/diagrams.js" "$out/assets/"
touch "$out/.nojekyll"

# Mermaid is copied into the site, so the pages load no third-party script.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
(cd "$tmp" && npm pack --silent "mermaid@$MERMAID_VERSION" >/dev/null && tar xzf mermaid-*.tgz package/dist/mermaid.min.js)
cp "$tmp/package/dist/mermaid.min.js" "$out/assets/mermaid.min.js"

page() { # page <source.md> <output.html> <title>
  pandoc --from gfm --to html5 --standalone \
    --template "$site/template.html" \
    --metadata pagetitle="$3" \
    --variable source="$repo_url/blob/master/$1" \
    --output "$out/$2" "$root/$1"
}

page OCPP16.md ocpp16.html "OCPP 1.6"
page OCPP201.md ocpp201.html "OCPP 2.0.1"
page OCPP21.md ocpp21.html "OCPP 2.1"
page site/index.md index.html "OCPP specifications"
