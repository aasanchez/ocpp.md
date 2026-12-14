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
resources. The files are:

- `site/build.sh`: builds the pages, `sitemap.xml`, `robots.txt` and `404.html`.
- `site/template.html`: the page layout, with the search and social preview tags.
- `site/style.css`: the RFC-like style.
- `site/diagrams.js`: draws the Mermaid diagrams as they come into view.
- `site/links.lua`: shows the text, but no link, for targets known to be unsafe.
- `site/assets/`: the favicon and the social preview image.
