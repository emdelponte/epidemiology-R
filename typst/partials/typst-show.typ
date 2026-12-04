#import "@preview/orange-book:0.7.1": book, part, chapter, appendices

// ---------- Title page (folha de rosto), right after the cover ----------
// Same layout as the FIP 606 book: author on top, title and subtitle in the
// middle, place and year at the bottom. Passed to orange-book as `copyright`,
// which it prints on the page after the cover.
#let r4pd-title-page = page(paper: "a4", margin: (x: 2.5cm, top: 4cm, bottom: 3cm),
                            header: none, footer: none, numbering: none)[
  #set text(font: ("Inter", "Segoe UI"), fill: rgb("#24301f"), lang: "en")
  #set par(justify: false)
  #align(center)[#text(size: 14pt, weight: "semibold")[Emerson M. Del Ponte]]
  #v(1fr)
  #align(center)[
    #text(size: 30pt, weight: "bold", tracking: -0.01em,
          par(leading: 0.45em)[R for Plant Disease \ Epidemiology])
    #v(0.7em)
    #line(length: 3.2cm, stroke: 2.5pt + rgb("#c9dba0"))
    #v(0.7em)
    #text(size: 14pt, fill: rgb("#5f7132"))[Visualize, Describe and Model \ Epidemiological Data in R]
    #v(1.2em)
    #text(size: 12pt, fill: rgb("#6f7668"))[Second edition]
  ]
  #v(1.3fr)
  #align(center)[#text(size: 11pt, fill: rgb("#6f7668"))[Viçosa, MG, Brazil \ 2026]]
]

#show: book.with(
$if(title)$
  title: [],
$endif$
$if(subtitle)$
  subtitle: [],
$endif$
$if(by-author)$
  author: "",
$endif$
$if(date)$
  date: "$date$",
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
  main-color: rgb("#5f7132"),
  cover: image("cover.png", width: 100%, height: 100%, fit: "contain"),
  cover-background: none,
  copyright: r4pd-title-page,
  logo: {
    let logo-info = brand-logo.at("medium", default: none)
    if logo-info != none { image(logo-info.path, alt: logo-info.at("alt", default: none)) }
  },
$if(toc-depth)$
  outline-depth: $toc-depth$,
$endif$
$if(lof)$
  list-of-figure-title: "$if(crossref.lof-title)$$crossref.lof-title$$else$$crossref-lof-title$$endif$",
$endif$
$if(lot)$
  list-of-table-title: "$if(crossref.lot-title)$$crossref.lot-title$$else$$crossref-lot-title$$endif$",
$endif$
$if(margin-geometry)$
  padded-heading-number: false,
$endif$
)

$if(margin-geometry)$
// Configure marginalia page geometry for book context
// Geometry computed by Quarto's meta.lua filter (typstGeometryFromPaperWidth)
// IMPORTANT: This must come AFTER book.with() to override the book format's margin settings
#import "@preview/marginalia:0.3.1" as marginalia

#show: marginalia.setup.with(
  inner: (
    far: $margin-geometry.inner.far$,
    width: $margin-geometry.inner.width$,
    sep: $margin-geometry.inner.separation$,
  ),
  outer: (
    far: $margin-geometry.outer.far$,
    width: $margin-geometry.outer.width$,
    sep: $margin-geometry.outer.separation$,
  ),
  top: $if(margin.top)$$margin.top$$else$1.25in$endif$,
  bottom: $if(margin.bottom)$$margin.bottom$$else$1.25in$endif$,
  // CRITICAL: Enable book mode for recto/verso awareness
  book: true,
  clearance: $margin-geometry.clearance$,
)
$endif$
