#!/usr/bin/env bats
#
# Tests of build.sh, which builds the GitHub Pages site. Each test runs a
# copy of the site folder in a temporary tree with small specification
# files. pandoc and npm are fakes on PATH, so no test converts a real
# specification or reaches the network. The fake pandoc writes its
# arguments, one per line, to the output file it was asked for.

setup() {
  ROOT="${BATS_TEST_TMPDIR}/repo"
  BIN="${BATS_TEST_TMPDIR}/bin"
  OUT="${BATS_TEST_TMPDIR}/out"
  export STATE="${BATS_TEST_TMPDIR}/state"
  mkdir -p "${ROOT}/whitepapers/img" "${ROOT}/certification" "${BIN}" "${STATE}"
  cp -R "${BATS_TEST_DIRNAME}" "${ROOT}/site"

  for spec in OCPP16 OCPP201 OCPP21; do
    echo "# ${spec}" > "${ROOT}/${spec}.md"
  done
  printf '# Smart Charging Guide\n\nText.\n\n# Second heading\n' > "${ROOT}/whitepapers/smart-charging.md"
  echo "# Load Balancing" > "${ROOT}/whitepapers/load-balancing.md"
  echo "figure" > "${ROOT}/whitepapers/img/figure.png"
  echo "# Test Plan 1.6" > "${ROOT}/certification/test-plan-16.md"

  cat > "${BIN}/pandoc" <<'EOF'
#!/usr/bin/env bash
if [[ -e "${STATE}/pandoc-fails" ]]; then
  echo "pandoc: failed" >&2
  exit 5
fi
args=("$@")
out=""
while [[ $# -gt 0 ]]; do
  if [[ "$1" == "--output" ]]; then
    out="$2"
  fi
  shift
done
printf '%s\n' "${args[@]}" > "${out}"
EOF

  # npm: "npm pack --silent mermaid@<version>" writes the package archive
  # into the current folder, as the real one does.
  cat > "${BIN}/npm" <<'EOF'
#!/usr/bin/env bash
echo "$*" > "${STATE}/npm-args"
mkdir -p package/dist
echo "mermaid stand-in" > package/dist/mermaid.min.js
tar czf mermaid-0.0.0.tgz package
rm -r package
echo mermaid-0.0.0.tgz
EOF
  chmod +x "${BIN}/pandoc" "${BIN}/npm"
  export PATH="${BIN}:${PATH}"
}

# build runs the copy of the script with ${OUT} as the output folder.
build() {
  run bash "${ROOT}/site/build.sh" "${OUT}"
}

# has_arg checks that the page file $1 was built with the pandoc argument
# $2 (a whole line of the file).
has_arg() {
  grep -qxF -- "$2" "${OUT}/$1"
}

@test "it writes one page per specification, list page and document" {
  build
  [ "${status}" -eq 0 ]
  for page in index.html ocpp16.html ocpp201.html ocpp21.html 404.html \
    whitepapers.html certification.html \
    whitepapers/smart-charging.html whitepapers/load-balancing.html \
    certification/test-plan-16.html; do
    [ -f "${OUT}/${page}" ]
  done
}

@test "it copies the style, the scripts, the assets and the white paper images" {
  build
  [ "${status}" -eq 0 ]
  for asset in style.css diagrams.js notice.js favicon.svg og-image.png; do
    [ -f "${OUT}/assets/${asset}" ]
  done
  [ -f "${OUT}/whitepapers/img/figure.png" ]
  [ -f "${OUT}/.nojekyll" ]
}

@test "it works when the white papers have no image folder" {
  rm -r "${ROOT}/whitepapers/img"
  build
  [ "${status}" -eq 0 ]
  [ ! -e "${OUT}/whitepapers/img" ]
}

@test "it copies Mermaid into the site at the pinned version" {
  build
  [ "${status}" -eq 0 ]
  [ "$(cat "${OUT}/assets/mermaid.min.js")" = "mermaid stand-in" ]
  version="$(sed -n 's/^MERMAID_VERSION="\(.*\)"$/\1/p' "${ROOT}/site/build.sh")"
  [ -n "${version}" ]
  [ "$(cat "${STATE}/npm-args")" = "pack --silent mermaid@${version}" ]
}

@test "it removes what an earlier build left in the output folder" {
  mkdir -p "${OUT}"
  echo old > "${OUT}/old.html"
  build
  [ "${status}" -eq 0 ]
  [ ! -e "${OUT}/old.html" ]
}

@test "a specification page gets its source, canonical address and the link filter" {
  build
  [ "${status}" -eq 0 ]
  has_arg ocpp16.html "${ROOT}/OCPP16.md"
  has_arg ocpp16.html "canonical=https://aasanchez.github.io/ocpp.md/ocpp16.html"
  has_arg ocpp16.html "source=https://github.com/aasanchez/ocpp.md/blob/main/OCPP16.md"
  has_arg ocpp16.html "${ROOT}/site/links.lua"
  has_arg ocpp16.html "${ROOT}/site/template.html"
}

@test "a white paper page takes its title from the first heading and sits one folder down" {
  build
  [ "${status}" -eq 0 ]
  page="whitepapers/smart-charging.html"
  has_arg "${page}" "pagetitle=Smart Charging Guide - OCA white paper"
  has_arg "${page}" "base=../"
  has_arg "${page}" "canonical=https://aasanchez.github.io/ocpp.md/whitepapers/smart-charging.html"
  has_arg "${page}" "source=https://github.com/aasanchez/ocpp.md/blob/main/whitepapers/smart-charging.md"
}

@test "a certification page takes its title from the first heading and sits one folder down" {
  build
  [ "${status}" -eq 0 ]
  page="certification/test-plan-16.html"
  has_arg "${page}" "pagetitle=Test Plan 1.6 - OCPP certification"
  has_arg "${page}" "base=../"
  has_arg "${page}" "canonical=https://aasanchez.github.io/ocpp.md/certification/test-plan-16.html"
}

@test "the 404 page uses the site path as base and is kept out of search" {
  build
  [ "${status}" -eq 0 ]
  has_arg 404.html "base=/ocpp.md/"
  has_arg 404.html "noindex=true"
}

@test "the sitemap lists the home page first, then every page but 404" {
  build
  [ "${status}" -eq 0 ]
  site="https://aasanchez.github.io/ocpp.md/"
  [ "$(grep -c '<url>' "${OUT}/sitemap.xml")" -eq 9 ]
  [ "$(sed -n 3p "${OUT}/sitemap.xml")" = "  <url><loc>${site}</loc></url>" ]
  for page in ocpp16.html ocpp201.html ocpp21.html whitepapers.html certification.html \
    whitepapers/smart-charging.html whitepapers/load-balancing.html \
    certification/test-plan-16.html; do
    grep -qxF "  <url><loc>${site}${page}</loc></url>" "${OUT}/sitemap.xml"
  done
  run grep -q '404' "${OUT}/sitemap.xml"
  [ "${status}" -ne 0 ]
}

@test "the sitemap is a urlset with an XML declaration" {
  build
  [ "${status}" -eq 0 ]
  [ "$(sed -n 1p "${OUT}/sitemap.xml")" = '<?xml version="1.0" encoding="UTF-8"?>' ]
  [ "$(sed -n 2p "${OUT}/sitemap.xml")" = '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' ]
  [ "$(tail -n 1 "${OUT}/sitemap.xml")" = '</urlset>' ]
}

@test "robots.txt allows every robot and names the sitemap" {
  build
  [ "${status}" -eq 0 ]
  expected=$'User-agent: *\nAllow: /\n\nSitemap: https://aasanchez.github.io/ocpp.md/sitemap.xml'
  [ "$(cat "${OUT}/robots.txt")" = "${expected}" ]
}

@test "the build fails when pandoc fails" {
  : > "${STATE}/pandoc-fails"
  build
  [ "${status}" -eq 5 ]
  [ ! -e "${OUT}/sitemap.xml" ]
}

@test "the output folder defaults to _site in the repository" {
  run bash "${ROOT}/site/build.sh"
  [ "${status}" -eq 0 ]
  [ -f "${ROOT}/_site/index.html" ]
  [ -f "${ROOT}/_site/sitemap.xml" ]
}
