// IHEID problem set for Quarto and Typst.
// The layout follows the LaTeX template of iheiddown::problemset_pdf().
// Colours and fonts follow the visual identity of the Institute (March 2025):
// the institutional red for titles, Arial for internal documents.

#let iheid-red = rgb("#E2001A")
// Arial is on Windows and macOS. Elsewhere, install it or set `mainfont`.
#let iheid-fonts = ("Arial",)

#let problemset(
  title: none,
  course: none,
  authors: (),
  date: none,
  accent: iheid-red,
  font: iheid-fonts,
  fontsize: 11pt,
  lang: "en",
  doc,
) = {
  let full-title = if course != none [#course: #title] else [#title]
  let names = authors.join(", ", last: " and ")

  set document(title: full-title)
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2cm, x: 1.5cm),
    numbering: "1",
    // The header shows the authors and the title, from page 2 on
    header: context if counter(page).get().first() > 1 {
      set text(size: 9pt)
      grid(columns: (1fr, auto), names, full-title)
      v(-0.6em)
      line(length: 100%, stroke: 0.5pt)
    },
  )
  set text(font: font, size: fontsize, lang: lang)
  set par(first-line-indent: (amount: 4em, all: false), spacing: 1em,
          justify: true)
  set math.equation(numbering: "(1)")
  show link: set text(fill: accent)
  show heading: set block(above: 1.6em, below: 0.9em)
  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 2): set text(size: 12pt)
  show figure: set block(above: 1.5em, below: 1.5em)

  align(center)[
    #text(size: 17pt, weight: "bold", fill: accent, full-title)
    #v(0.6em)
    #text(size: 12pt, names)
    #if date != none {
      v(0.3em)
      text(size: 12pt, date)
    }
  ]
  v(1em)

  doc
}
