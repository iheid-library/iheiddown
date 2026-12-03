// IHEID conference poster for Quarto and Typst.
// Three layouts, after the R Markdown posters of iheiddown:
// - "columns": a title band and the text in columns (iheiddown_poster());
// - "betterland": landscape, with the main finding in a red band in the
//   middle and the text at the sides (iheiddown_betterland());
// - "betterport": portrait, with the main finding in a red band under
//   the title and the text in two columns under it (iheiddown_betterport()).
// Colours and fonts follow the visual identity of the Institute (March 2025).

#let iheid-red = rgb("#E2001A")
#let iheid-grey = rgb("#404040")
// Arial is on Windows and macOS. Elsewhere, install it or set `mainfont`.
#let iheid-fonts = ("Arial",)

#let poster(
  title: none,
  subtitle: none,
  authors: (),
  affiliations: (),
  main-findings: (),
  layout: "columns",
  paper: "a0",
  columns: 3,
  logo: none,
  accent: iheid-red,
  font: iheid-fonts,
  fontsize: 26pt,
  lang: "en",
  doc,
) = {
  let landscape = layout == "betterland" or (layout == "columns" and columns > 2)
  set document(title: title) if title != none
  set page(paper: paper, flipped: landscape, margin: 2cm, numbering: none)
  set text(font: font, size: fontsize, lang: lang)
  set par(justify: true, leading: 0.6em, spacing: 1em)
  show link: set text(fill: accent)
  show ref: set text(fill: accent)
  set figure(gap: 0.6em)
  show figure.caption: set text(size: 0.8em)

  show heading: set text(fill: accent, weight: "bold")
  show heading.where(level: 1): it => block(above: 1.2em, below: 0.6em,
    text(size: 1.4em, it.body))
  show heading.where(level: 2): it => block(above: 1em, below: 0.5em,
    text(size: 1.1em, it.body))

  // The authors as "Name¹, Name²" and the affiliations as "¹ Department"
  let author-line = authors.map(a => {
    a.name
    if a.at("affiliation", default: none) != none {
      super(str(a.affiliation))
    }
  }).join(", ")
  let affiliation-lines = affiliations.enumerate().map(((i, a)) =>
    [#super(str(i + 1)) #a]).join(linebreak())

  let title-block(fill: none, color: black) = {
    set text(fill: color)
    text(size: 2.6em, weight: "bold", fill: if fill == none { accent } else { color }, title)
    if subtitle != none {
      linebreak()
      text(size: 1.4em, subtitle)
    }
    v(0.4em)
    text(size: 1.2em, weight: "bold", author-line)
    if affiliations.len() > 0 {
      linebreak()
      text(size: 0.9em, affiliation-lines)
    }
  }

  // The main finding: large white text on the institutional red
  let findings-band(size) = block(width: 100%, height: 100%, fill: accent,
                                  inset: 2cm, {
    set text(fill: white, size: size, weight: "bold")
    set par(justify: false, leading: 0.5em)
    align(center + horizon, main-findings.join(v(1em)))
  })

  if layout == "betterland" {
    // The red band fills the middle half of the page, behind the text.
    // The text runs in two columns, one on each side of the band.
    set page(background: place(center + horizon,
      box(width: 50%, height: 100%, findings-band(3em))))
    set page(foreground: if logo != none {
      place(center + bottom, dy: -2cm,
        box(fill: white, inset: 0.6cm, image(logo, width: 12cm)))
    })
    std.columns(2, gutter: 50% + 4cm, {
      title-block()
      v(1em)
      doc
    })
  } else if layout == "betterport" {
    grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      title-block(),
      if logo != none { image(logo, width: 12cm) })
    v(1cm)
    block(width: 100% + 4cm, height: 30%, inset: 0pt, outset: (x: 0pt),
      move(dx: -2cm, findings-band(2.6em)))
    v(1cm)
    std.columns(2, gutter: 2cm, doc)
  } else {
    block(width: 100%, inset: (bottom: 0.8cm), stroke: (bottom: 4pt + accent),
      grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
        title-block(),
        if logo != none { image(logo, width: 14cm) }))
    v(1cm)
    if main-findings.len() > 0 {
      block(width: 100%, fill: accent, inset: 1cm, {
        set text(fill: white, size: 1.4em, weight: "bold")
        align(center, main-findings.join(linebreak()))
      })
      v(0.5cm)
    }
    std.columns(columns, gutter: 2cm, doc)
  }
}
