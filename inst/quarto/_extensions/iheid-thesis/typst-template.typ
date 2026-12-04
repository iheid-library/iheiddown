// IHEID thesis for Quarto and Typst.
// The layout follows the LaTeX template of iheiddown::thesis_pdf(),
// which is based on the Oxford thesis template by Keith A. Gillow,
// Sam Evans, John McManigle and Ulrik Lyngs (MIT License).
// Typst comes with Quarto, so this format needs no LaTeX installation.

#let iheid-red = rgb("#E2001A")

#let thesis(
  title: none,
  subtitle: none,
  firstnames: none,
  lastnames: none,
  thesisno: none,
  phd: false,
  department: none,
  degreeyear: none,
  supervisor: none,
  secondreader: none,
  examiner: none,
  abstract: none,
  dedication: none,
  acknowledgements: none,
  ai-title: none,
  ai-text: none,
  logo: none,
  secretariat-document: none,
  toc: true,
  toc-depth: 2,
  lof: true,
  lot: true,
  draft: false,
  sectionnumbering: "1.1",
  lang: "en",
  // Libertinus Serif comes with Typst. Arial is on Windows and macOS.
  font: ("Libertinus Serif",),
  sansfont: ("Arial",),
  fontsize: 11pt,
  accent: iheid-red,
  doc,
) = {
  let name = [#firstnames #lastnames]
  let year = if degreeyear != none { degreeyear } else {
    datetime.today().display("[year]")
  }
  let sans(body) = text(font: sansfont, body)

  set document(title: title)
  set text(font: font, size: fontsize, lang: lang)
  set page(
    paper: "a4",
    margin: (x: 3.1cm, top: 3.3cm, bottom: 2.7cm),
    header-ascent: 0.8cm,
  )
  set par(justify: true, leading: 0.9em, spacing: 1.2em)
  show link: set text(fill: accent)
  show ref: set text(fill: accent)
  // Chapters are numbered 1, 2, 3 and appendices A, B, C.
  // Figures, tables and equations are numbered in their chapter: 4.1, A.2.
  let in-appendix = state("iheid-appendix", false)
  let chapter-number() = {
    let n = counter(heading).get().first()
    if in-appendix.get() { numbering("A", n) } else { str(n) }
  }
  set heading(numbering: (..n) => if sectionnumbering != none {
    let style = if in-appendix.get() { "A.1" } else { "1.1" }
    numbering(style, ..n)
  })
  set figure(numbering: n => chapter-number() + "." + str(n))
  set math.equation(numbering: n => "(" + chapter-number() + "." + str(n) + ")")
  show heading: set text(font: sansfont, weight: "bold", fill: black)
  show heading.where(level: 2): set text(size: 1.15em)
  show heading.where(level: 3): set text(size: 1.05em)
  show heading: set block(above: 1.6em, below: 1em)
  show outline.entry.where(level: 1): set text(weight: "bold")

  // Each chapter starts on a new page, as in LaTeX's report class
  show heading.where(level: 1): it => {
    // Quarto marks the start of the appendices with this heading. It shows
    // in the table of contents, but not on a page of its own.
    if it.at("label", default: none) == <appendices> {
      in-appendix.update(true)
      counter(heading).update(0)
      return
    }
    pagebreak(weak: true)
    v(2.5cm)
    set text(font: sansfont, weight: "bold")
    if it.numbering != none {
      let word = if in-appendix.get() [Appendix] else [Chapter]
      text(size: 1.3em)[#word #context chapter-number()]
      v(0.6em)
    }
    text(size: 1.8em, it.body)
    v(1.5cm)
  }

  // A title page: no header, no page number
  let title-page(body) = page(header: none, footer: none, numbering: none,
                              body)
  let maketitle = align(center, sans[
    #v(3cm)
    #text(size: 1.5em, weight: "bold", title)
    #if subtitle != none [ \ #text(weight: "bold", subtitle)]
    #v(1cm)
    #text(size: 1.15em)[*THESIS* \
      submitted at the Geneva Graduate Institute \
      in fulfillment of the requirements of the \
      #department]
    #v(0.5cm)
    #text(size: 1.15em)[by #v(0.3cm) #name]
  ])
  let institute = align(center, sans[
    INSTITUT DE HAUTES ETUDES INTERNATIONALES ET DU DEVELOPPEMENT \
    GENEVA GRADUATE INSTITUTE
  ])

  title-page[
    #if logo != none { move(dx: -1.25cm, image(logo, width: 40%)) }
    #maketitle
    #align(center, sans[
      #v(1cm)
      #if phd [Thesis No. #thesisno]
      #v(1cm)
      *Supervisor: #supervisor* \
      *Second Reader: #secondreader*
      #if phd [\ *External Examiner: #examiner*]
      #v(1cm)
      *Geneva* \
      *#year*
    ])
  ]
  if phd {
    title-page[]
    title-page(align(center, sans[
      #v(5cm)
      #text(size: 1.5em, weight: "bold", title)
      #v(10cm)
      #text(size: 1.15em)[© *#year* #h(1em) *#upper(lastnames)*]
    ]))
    title-page[
      #institute
      #maketitle
      #align(center, sans[
        #v(1cm)
        Thesis No. #thesisno
        #v(1cm)
        *Geneva* \
        *#year*
      ])
    ]
    if secretariat-document != none {
      page(margin: 0pt, header: none, footer: none,
           image(secretariat-document, width: 100%, height: 100%))
    }
  }
  title-page[
    #institute
    #v(1cm)
    #align(center, sans[
      #text(size: 1.15em, weight: "bold")[RESUME / ABSTRACT]
      #v(1cm)
      #abstract
    ])
  ]

  // Front matter, with roman page numbers
  let footer = context align(center, emph(counter(page).display()))
  set page(numbering: "i", footer: footer)
  counter(page).update(1)
  let front-chapter(heading-text, body) = {
    pagebreak(weak: true)
    v(2.5cm)
    sans(text(size: 1.8em, weight: "bold", heading-text))
    v(1.5cm)
    body
  }
  if dedication != none {
    page(footer: none, align(center + horizon, dedication))
  }
  if acknowledgements != none {
    front-chapter[Acknowledgements][#acknowledgements]
  }
  if ai-text != none {
    front-chapter(ai-title, ai-text)
  }
  if toc {
    front-chapter[Table of contents][
      #outline(title: none, depth: toc-depth, indent: auto)
    ]
  }
  if lof {
    front-chapter[List of Figures][
      #outline(title: none, target: figure.where(kind: "quarto-float-fig"))
    ]
  }
  if lot {
    front-chapter[List of Tables][
      #outline(title: none, target: figure.where(kind: "quarto-float-tbl"))
    ]
  }
  pagebreak(weak: true)

  // Main matter: arabic page numbers, the chapter in the header
  set page(
    numbering: "1",
    footer: if draft {
      context grid(columns: (1fr, auto, 1fr), [],
        emph[DRAFT: #datetime.today().display("[day] [month repr:long] [year]")],
        align(right, emph(counter(page).display())))
    } else { footer },
    header: context {
      // No header on the first page of a chapter
      let here-page = here().page()
      let starts = query(heading.where(level: 1))
        .filter(h => h.location().page() == here-page)
      if starts.len() > 0 { return }
      let before = query(heading.where(level: 1).before(here()))
      if before.len() > 0 {
        let chapter = before.last()
        let number = if chapter.numbering != none {
          numbering(chapter.numbering,
                    ..counter(heading).at(chapter.location()).slice(0, 1)) + ". "
        }
        emph[#number#chapter.body]
      }
    },
  )
  set par.line(numbering: "1") if draft
  counter(page).update(1)

  doc
}
