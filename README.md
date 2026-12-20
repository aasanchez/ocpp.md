# OCPP

Just the OCPP Documentation on Markdown

## Website

The `Pages` workflow builds an HTML version of each specification and
publishes it with GitHub Pages. To build it locally (needs `pandoc` and `npm`):

```sh
site/build.sh _site
```

Then open `_site/index.html`.

The site has no cookies, analytics or forms, and loads no third-party
resources. When a visitor clicks "I understand" on the notice banner, the
browser stores the time of the click in `localStorage`, so the banner stays
hidden for 24 hours. The files are:

- `site/build.sh`: builds the pages, `sitemap.xml`, `robots.txt` and `404.html`.
- `site/build.bats`: the tests of `site/build.sh`. Run them with `bats site`
  (needs [bats](https://github.com/bats-core/bats-core)); the `Script tests`
  workflow runs them on each push and pull request.
- `site/template.html`: the page layout, with the search and social preview tags.
- `site/style.css`: the RFC-like style.
- `site/diagrams.js`: draws the Mermaid diagrams as they come into view.
- `site/notice.js`: shows the notice banner again 24 hours after it was hidden.
- `site/links.lua`: shows the text, but no link, for targets known to be unsafe.
- `site/assets/`: the favicon and the social preview image.
- `site/whitepapers.md`: the list of white papers (`whitepapers.html`).
- `site/certification.md`: the list of certification documents (`certification.html`).

## White papers

`whitepapers/` holds the Open Charge Alliance white papers from
`spec.d/whitepapers/` as Markdown, one file per paper. Diagrams are Mermaid
charts. Photos, maps and data charts are images cut from the PDF files, in
`whitepapers/img/<paper>/`. The site builds one
page per file under `whitepapers/`. The Improved security for OCPP 1.6-J white
paper is not in this folder: it is the last part of `OCPP16.md`.

## Certification

`certification/` holds the OCPP Certification Program documents from
`spec.d/1.6/test/` and `spec.d/2.0.1/test/` as Markdown, one file per
document: the test plans for OCPP 1.6 and 2.0.1 and the OCTT test case
document for OCPP 1.6. Figures are Mermaid charts. The site builds one page per
file under `certification/`. The OCPP 2.0.1 and 2.1 test cases are not in this
folder: they are Part 6 of `OCPP201.md` and `OCPP21.md`.
