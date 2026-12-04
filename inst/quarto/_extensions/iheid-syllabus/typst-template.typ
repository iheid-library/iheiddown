// IHEID syllabus for Quarto and Typst.
// The layout follows the LaTeX template of iheiddown::syllabus_pdf().
// Colours and fonts follow the visual identity of the Institute (March 2025):
// the institutional red for titles, Arial for internal documents.

#let iheid-red = rgb("#E2001A")
// Arial is on Windows and macOS. Elsewhere, install it or set `mainfont`.
#let iheid-fonts = ("Arial",)

#let syllabus(
  title: none,
  program: none,
  year: none,
  code: none,
  semester: none,
  credits: none,
  description: none,
  prof: none,
  prof-email: none,
  location: none,
  prof-office-hours: none,
  ta: none,
  ta-email: none,
  ta-office-hours: none,
  aims: none,
  structure: none,
  materials: none,
  evaluation: none,
  policies: none,
  bibimport: none,
  draft: false,
  logo: none,
  accent: iheid-red,
  font: iheid-fonts,
  fontsize: 11pt,
  lang: "en",
  doc,
) = {
  set document(title: title) if title != none
  set page(
    paper: "a4",
    margin: (top: 1.3cm, bottom: 2cm, x: 2cm),
    numbering: "1",
  )
  set text(font: font, size: fontsize, lang: lang)
  set par(first-line-indent: 0pt, spacing: 1.2em)
  show link: set text(fill: accent)

  // Sections such as "Course Aims"
  show heading.where(level: 1): it => block(above: 1.6em, below: 0.9em,
    text(size: 12pt, weight: "bold", it.body))

  // Each level-2 heading is a week: "Week 1 (14 Sep): Title"
  let week = counter("iheid-week")
  show heading.where(level: 2): it => {
    week.step()
    block(above: 1.4em, below: 0.8em, text(size: 10pt, weight: "bold")[
      #text(fill: accent)[Week #context week.display()] #it.body
    ])
  }

  let label-red(body) = text(fill: accent, weight: "bold", body)
  let section(name, body) = if body != none {
    heading(level: 1, outlined: false, name)
    body
  }

  if logo != none {
    move(dx: -1.25cm, image(logo, width: 30%))
    v(0.25cm)
  }

  let details = (code, semester, if credits != none [#credits ECTS])
    .filter(x => x != none)

  grid(
    columns: (60%, 1fr),
    column-gutter: 0.5cm,
    grid.vline(x: 1, position: start, stroke: 0.5pt),
    [
      #label-red(program)

      #if year != none [Academic year #year]

      #label-red(title)

      #details.join[ -- ]

      #if description != none [
        #label-red[Course Description]

        #description
      ]
    ],
    pad(left: 0.5cm)[
      #if prof != none [
        *PROFESSOR*

        #prof

        #prof-email

        Office hours: \
        #if location != none [#location, \ ]
        #prof-office-hours
      ]
      #if ta != none [
        #line(length: 100%, stroke: 0.5pt)

        *ASSISTANT*

        #ta

        #ta-email

        Office hours: \
        #ta-office-hours
      ]
    ],
  )
  line(length: 100%, stroke: 0.5pt)
  v(0.5cm)

  label-red[Syllabus]

  section([Course Aims], aims)
  section([Course Structure], structure)
  section([Course Materials], materials)
  section([Course Evaluation], evaluation)
  section([Course Policies], policies)
  section([Import Bibliography], bibimport)

  heading(level: 1, outlined: false)[Course Schedule]
  doc

  if draft {
    v(1cm)
    align(center)[-- This syllabus is subject to change --]
  }
}
