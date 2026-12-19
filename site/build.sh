#!/usr/bin/env bash
# Build the GitHub Pages site: one HTML page per specification file.
# Needs pandoc and npm. Usage: site/build.sh [output-dir]
set -euo pipefail

MERMAID_VERSION="12.4.1"
SITE_URL="https://aasanchez.github.io/ocpp.md/"
BASE_PATH="/ocpp.md/"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-$root/_site}"
site="$root/site"
repo_url="https://github.com/aasanchez/ocpp.md"

rm -rf "$out"
mkdir -p "$out/assets"
cp "$site/style.css" "$site/diagrams.js" "$site/notice.js" "$site"/assets/* "$out/assets/"
touch "$out/.nojekyll"

# Mermaid is copied into the site, so the pages load no third-party script.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
(cd "$tmp" && npm pack --silent "mermaid@$MERMAID_VERSION" >/dev/null && tar xzf mermaid-*.tgz package/dist/mermaid.min.js)
cp "$tmp/package/dist/mermaid.min.js" "$out/assets/mermaid.min.js"

pages=()

page() { # page <source.md> <output.html> <title> <description>
  pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
    --template "$site/template.html" \
    --metadata pagetitle="$3" \
    --variable description="$4" \
    --variable siteurl="$SITE_URL" \
    --variable canonical="$SITE_URL$2" \
    --variable source="$repo_url/blob/main/$1" \
    --output "$out/$2" "$root/$1"
  pages+=("$SITE_URL$2")
}

page OCPP16.md ocpp16.html \
  "OCPP 1.6 specification (Edition 2) with OCPP-J 1.6 and the security white paper" \
  "Unofficial copy of the Open Charge Point Protocol 1.6 Edition 2 and OCPP-J 1.6 specifications and the Improved security for OCPP 1.6-J white paper (edition 4) as one plain HTML page, with errata as marked notes."
page OCPP201.md ocpp201.html \
  "OCPP 2.0.1 specification (Edition 4), Parts 0 to 6" \
  "Unofficial copy of the Open Charge Point Protocol 2.0.1 Edition 4 specification, Parts 0 to 6, as one plain HTML page, with errata as marked notes."
page OCPP21.md ocpp21.html \
  "OCPP 2.1 specification (Edition 2), Parts 0 to 6" \
  "Unofficial copy of the Open Charge Point Protocol 2.1 Edition 2 specification, Parts 0 to 6, as one plain HTML page, with errata as marked notes."

# White papers: one page per Markdown file in whitepapers/, under
# whitepapers/ on the site, plus the list page whitepapers.html.
mkdir -p "$out/whitepapers"
if [ -d "$root/whitepapers/img" ]; then
  cp -R "$root/whitepapers/img" "$out/whitepapers/img"
fi
for md in "$root"/whitepapers/*.md; do
  name="$(basename "$md" .md)"
  title="$(sed -n 's/^# //p' "$md" | head -n 1)"
  pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
    --template "$site/template.html" \
    --metadata pagetitle="$title - OCA white paper" \
    --variable description="Unofficial copy of the Open Charge Alliance white paper \"$title\" as plain HTML." \
    --variable siteurl="$SITE_URL" \
    --variable canonical="${SITE_URL}whitepapers/$name.html" \
    --variable source="$repo_url/blob/main/whitepapers/$name.md" \
    --variable base="../" \
    --output "$out/whitepapers/$name.html" "$md"
  pages+=("${SITE_URL}whitepapers/$name.html")
done

pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
  --template "$site/template.html" \
  --metadata pagetitle="OCA white papers about OCPP as plain HTML" \
  --variable description="Unofficial copy of the Open Charge Alliance white papers and application notes about OCPP as plain, searchable HTML. The Open Charge Alliance owns all copyrights." \
  --variable siteurl="$SITE_URL" \
  --variable canonical="${SITE_URL}whitepapers.html" \
  --output "$out/whitepapers.html" "$site/whitepapers.md"
pages+=("${SITE_URL}whitepapers.html")

# Certification documents: one page per Markdown file in certification/,
# under certification/ on the site, plus the list page certification.html.
mkdir -p "$out/certification"
for md in "$root"/certification/*.md; do
  name="$(basename "$md" .md)"
  title="$(sed -n 's/^# //p' "$md" | head -n 1)"
  pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
    --template "$site/template.html" \
    --metadata pagetitle="$title - OCPP certification" \
    --variable description="Unofficial copy of the Open Charge Alliance OCPP certification document \"$title\" as plain HTML." \
    --variable siteurl="$SITE_URL" \
    --variable canonical="${SITE_URL}certification/$name.html" \
    --variable source="$repo_url/blob/main/certification/$name.md" \
    --variable base="../" \
    --output "$out/certification/$name.html" "$md"
  pages+=("${SITE_URL}certification/$name.html")
done

pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
  --template "$site/template.html" \
  --metadata pagetitle="OCPP certification test plans and test cases as plain HTML" \
  --variable description="Unofficial copy of the Open Charge Alliance OCPP certification documents (test procedures, test plans and test cases) as plain, searchable HTML. The Open Charge Alliance owns all copyrights." \
  --variable siteurl="$SITE_URL" \
  --variable canonical="${SITE_URL}certification.html" \
  --output "$out/certification.html" "$site/certification.md"
pages+=("${SITE_URL}certification.html")

pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
  --template "$site/template.html" \
  --metadata pagetitle="OCPP specifications: OCPP 1.6, 2.0.1 and 2.1 as plain HTML" \
  --variable description="Unofficial copy of the Open Charge Point Protocol (OCPP) 1.6, 2.0.1 and 2.1 specifications as plain, searchable HTML. The Open Charge Alliance owns all copyrights." \
  --variable siteurl="$SITE_URL" \
  --variable canonical="$SITE_URL" \
  --output "$out/index.html" "$site/index.md"
pages=("$SITE_URL" "${pages[@]}")

# GitHub Pages serves 404.html with HTTP status 404 for any missing path,
# so its links must not depend on the path that was asked for.
pandoc --from gfm --to html5 --standalone --section-divs --wrap=none --lua-filter "$site/links.lua" \
  --template "$site/template.html" \
  --metadata pagetitle="Page not found - OCPP specifications" \
  --variable description="This page does not exist." \
  --variable siteurl="$SITE_URL" \
  --variable base="$BASE_PATH" \
  --variable noindex=true \
  --output "$out/404.html" "$site/404.md"

{
  echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
  for url in "${pages[@]}"; do
    echo "  <url><loc>$url</loc></url>"
  done
  echo '</urlset>'
} >"$out/sitemap.xml"

printf 'User-agent: *\nAllow: /\n\nSitemap: %ssitemap.xml\n' "$SITE_URL" >"$out/robots.txt"
