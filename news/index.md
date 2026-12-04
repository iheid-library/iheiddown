# Changelog

## iheiddown 1.0.0

### Package

- Reduced Imports from 19 packages to 5: bookdown, cli, ggplot2, rlang,
  rmarkdown
  - Moved bib2df, gender, pagedown, pdftools, rstudioapi, servr,
    xaringan to Suggests
  - Dropped crayon, dplyr, fs, readr, stringr, tibble, tidytext, usethis
- Improved messages, warnings and errors by using cli
- Improved functions that use the file open in the editor
  - Added an error that asks for the file outside RStudio and Positron
  - rstudioapi is used only if it is installed
- Added `SystemRequirements: Pandoc (>= 3.1.8)`
- Reduced the size of the package from 4.8 MB to 2.6 MB, with smaller
  vignette screenshots and without the website-only images
- Updated the CI workflows to the current versions of the actions
  - Added a job that renders all templates and saves the examples, on
    Ubuntu with Arial
  - Added PR metadata checks for the version, the title and the
    description
  - Dropped the installation of packages from GitHub
  - Dropped the README job, which pushed to `master`
- Added `.github/CONTRIBUTING.md`
- Updated the links to the repository and the website to `iheid-library`
- Updated the RStudio download link in the README, which redirected

### AI statements

- Added statements on the use of generative AI to all output formats
  - Added the Lua filter `ai-statement.lua` for the `ai-statement` YAML
    field
  - Added
    [`ai_statement()`](https://iheid-library.github.io/iheiddown/reference/ai_statement.md)
    for formats that do not use Pandoc
  - Added
    [`ai_statement_filter()`](https://iheid-library.github.io/iheiddown/reference/ai_statement.md),
    which returns the path to the Lua filter
  - Added an `ai-statement` field to all templates, which asks for the
    version of each tool and the month of use
  - Added the statement to the front matter of the thesis

### Quarto

- Added
  [`use_quarto()`](https://iheid-library.github.io/iheiddown/reference/use_quarto.md),
  which copies a Quarto template and its extension
  - Added Quarto templates for the syllabus, problem set, thesis,
    slides, poster
  - Added Typst formats for all PDF templates, and a LaTeX format for
    the thesis
  - Added three poster layouts: `columns`, `betterland` and `betterport`
  - Added the layouts of the Institute’s PowerPoint template to the
    slides, with a PowerPoint format
  - Added `_brand.yml` with the colours and fonts of the 2025 visual
    identity
  - Added the Quarto templates to the RStudio New Project dialog
- Added Typst output to the `color-text.lua` filter
- Added a vignette on moving from R Markdown to Quarto
- Added examples of the Quarto templates to the website
- Added notes on the Quarto templates to the R Markdown vignettes

### Thesis

- Improved
  [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
  and
  [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
  - Fixed the output file name for names with spaces or quotes
  - Fixed the error for a chapter with no `in_context:` field
  - Fixed citations in chapters for Pandoc 3.1.8 and later
  - Fixed an “Incompatible color definition” LaTeX warning for each
    colour
- Replaced the ganttrify example in the thesis template with a ggplot2
  chart
- Replaced the citr section in the thesis template with the visual
  editor

### Syllabus and problem sets

- Improved
  [`syllabus_pdf()`](https://iheid-library.github.io/iheiddown/reference/syllabus_pdf.md)
  and
  [`problemset_pdf()`](https://iheid-library.github.io/iheiddown/reference/problemset_pdf.md)
  - Fixed the output file name for course codes with spaces or quotes
  - Fixed citations for Pandoc 3.1.8 and later
    - Previously the problem set template failed with “Lonely ”
  - Fixed undefined citation links in problem sets, which also loaded
    biblatex
- Updated the syllabus template for 2026–2027, without the pandemic
  notice
- Updated the problem set template to use data that come with R, so it
  renders offline without gt or kableExtra

### Presentations

- Fixed the `logo-iheid_white` class, whose logo file was missing
- Replaced the web images in the presentation template with local files,
  and removed the tweet and GIF slides
- Superseded the [xaringan](https://github.com/yihui/xaringan)
  presentation template and
  [`preview_start()`](https://iheid-library.github.io/iheiddown/reference/preview.md)
  by the Quarto slides

### Posters

- Replaced the web logos in the poster templates with the IHEID logo
  that comes with the package, inside the HTML file
- Replaced the poster red `#ed2215` with `#E2001A`

### Bibliography

- Improved the bibstats functions
  - Fixed citations in brackets, e.g. `[@key]`, and many citations on a
    line
  - Fixed email addresses that were counted as citations
  - Fixed the error message when no `.bib` file is found
  - Fixed the search for `.bib` files, which matched e.g. `notbib.txt`
  - Added the use of all entries if no Rmd file is given or open
- Improved
  [`percent_female()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
  - Fixed “attempt to apply non-function” when gender gave a message
  - Added a warning in place of an error if the lookup fails
  - Updated the documentation to say that the names go to genderize.io
- Added the biblatex `date` field as a source of years in
  [`mean_year()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)

### Word counts

- Improved
  [`count_words()`](https://iheid-library.github.io/iheiddown/reference/countwords.md)
  - Fixed the first line of each section, which was not counted
  - Fixed lines with inline R code, which were not counted
  - Fixed HTML comments over many lines, which were counted
  - Replaced tidytext with a base R tokenizer
- Fixed
  [`count_words2()`](https://iheid-library.github.io/iheiddown/reference/countwords.md),
  which failed on every call

### Graphics

- Updated `iheid_palettes` to the 2025 visual identity
  - Replaced the IHEID red `#E20020` with `#E2001A`
  - Replaced the greys with the 80% and 50% tints of black, `#333333`
    and `#808080`
  - Replaced the centre colours, and added `HCGS`, `CDHM` and `NORRAG`

### Tests

- Added tests that render the thesis, syllabus, problem set and poster
  templates
- Added tests that render all Quarto templates, and the thesis with both
  engines
- Added tests for the YAML fields that the output formats read
- Added tests for the word counts and the bibstats functions
- Added tests that compare the Lua filter with
  [`ai_statement()`](https://iheid-library.github.io/iheiddown/reference/ai_statement.md)
- Removed network calls from the bibstats tests by mocking gender
- Updated the tests to testthat edition 3
- Fixed the theme tests, which tested the caption twice and the y axis
  never

## iheiddown 0.9.9

CRAN release: 2026-05-08

### Package updates:

- Updated moved html links
- Skipped
  [`count_words()`](https://iheid-library.github.io/iheiddown/reference/countwords.md)
  test on Linux

## iheiddown 0.9.8

### Package updates:

- Bumped DESCRIPTION metadata (version/date/roxygen note)
- Fixed
  [`count_words()`](https://iheid-library.github.io/iheiddown/reference/countwords.md)
  test to use a committed test.Rmd fixture instead of generating a draft
  vignette at runtime
- Updated some dplyr pipelines
- Updated GitHub Actions release workflow artifact upload and download
  actions

## iheiddown 0.9.7

CRAN release: 2022-11-09

### Package updates:

- Updated website links for RStudio to “posit”

## iheiddown 0.9.6

### Package updates:

- Closed [\#129](https://github.com/iheid-library/iheiddown/issues/129)
  by updating GitHub workflows to implement package caching
- Closed [\#130](https://github.com/iheid-library/iheiddown/issues/130)
  by fixing theme issue relating to ggplot2’s change from “size” to
  “linewidth”
- Closed [\#131](https://github.com/iheid-library/iheiddown/issues/131)
  by fixing website rendering issues

## iheiddown 0.9.5

CRAN release: 2022-09-27

### Package updates:

- Fixed misspelling for image file used in poster.Rmd vignette

## iheiddown 0.9.4

### Package updates:

- Closed [\#126](https://github.com/iheid-library/iheiddown/issues/126)
  by adding more informative message for when
  [`percent_female()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
  reaches API rate limits
- Skipped `bibstats` functions tests on linux

### Thesis

- Added packages to ‘thesis_pdf’ template to improve rendering

## iheiddown 0.9.3

CRAN release: 2022-05-13

### Package updates:

- `bibstats` functions no longer force print
- [`count_words()`](https://iheid-library.github.io/iheiddown/reference/countwords.md)
  test skipped on Linux

## iheiddown 0.9.2

CRAN release: 2022-05-06

### Package updates:

- Fixed case-sensitive path extension for Linux checks in various
  vignettes
- Fixed various issues in the `pushrelease` workflow
  - Release action was fixed by updating tag creation action
  - Setup-R action was updated to v2
  - Installing XQuartz dependency for macOS runner building the website
    since the latest version of
    [pdftools](https://ropensci.r-universe.dev/pdftools) requires it
- Packages used in GitHub Actions were moved to Suggests in DESCRIPTION

## iheiddown 0.9.1

### Package updates:

- Fixed invalid URLs mentioned in the CRAN comments
- Fixed case-sensitive path extension for Linux checks in poster
  vignette
- Switched to a newer [“release
  action”](https://github.com/ncipollo/release-action) since the old one
  has recently been archived and is no longer maintained.

## iheiddown 0.9.0

### Package updates:

- Closed [\#118](https://github.com/iheid-library/iheiddown/issues/118)
  by commenting out function relying on problematic
  [bib2df](https://docs.ropensci.org/bib2df/) dependency
- Closed [\#119](https://github.com/iheid-library/iheiddown/issues/119)
  by updating the Geneva Graduate Institute’s logos
- Switched references to the old name of the Geneva Graduate Institute
  to the new one
- Closed [\#117](https://github.com/iheid-library/iheiddown/issues/117)
  by adding small caps support to all templates.

### Presentation

- Closed [\#30](https://github.com/iheid-library/iheiddown/issues/30) by
  adding font-scaling relative to parent container for the presentation
  template

### Poster

- Closed [\#73](https://github.com/iheid-library/iheiddown/issues/73) by
  adding a three poster templates from the `{posterdown}` package with
  an IHEID look.

### Website

- Updated pkgdown website to Bootstrap 5 theme and added search
  functionality
- Added a vignette explaining how to create IHEID themed posters

## iheiddown 0.8.6

CRAN release: 2021-11-17

### Minor fix

- Re-rendered README.md manually following CRAN comments about a
  potentially invalid URL

## iheiddown 0.8.5

### Minor fixes

- Fixed workflow issue in README rendering job and Website rendering job
- Fixed CRAN flagged issues:
  - Invalid link in README
  - Path issues to images used in the problem set vignette

## iheiddown 0.8.4

### Changed the website theme:

- Added a new CSS theme to the website
- Closed [\#107](https://github.com/iheid-library/iheiddown/issues/107)
  By fixing the rendering issues of the website

### Other minor fixes:

- Closed [\#108](https://github.com/iheid-library/iheiddown/issues/108)
  by adding a table of contents to the README
- Closed [\#111](https://github.com/iheid-library/iheiddown/issues/111)
  fixed `{genderdata}` dependency issue by relying on a different source
  for name comparisons
- Closed [\#109](https://github.com/iheid-library/iheiddown/issues/109)
  by adding an extended printing function
- Closed [\#110](https://github.com/iheid-library/iheiddown/issues/110)
  by adding missing logos and creating a table listing available logos
  and their selectors on the presentation vignette.

### Thesis

- Added a second word count function,
  [`count_words2()`](https://iheid-library.github.io/iheiddown/reference/countwords.md),
  that obtains a more accurate word count estimate from the compiled PDF

## iheiddown 0.8.3

### Problem set template

- Closed [\#94](https://github.com/iheid-library/iheiddown/issues/94) by
  adding a problem set template to
  [iheiddown](https://github.com/iheid-library/iheiddown)

### Thesis

- Closed [\#76](https://github.com/iheid-library/iheiddown/issues/76) by
  adding an option for line numbering for thesis output when the draft
  option is set to true

### Package

- Fixed [\#90](https://github.com/iheid-library/iheiddown/issues/90) by
  solving the remaining issues of the package website deployment
  workflow
- Closed [\#91](https://github.com/iheid-library/iheiddown/issues/91) by
  removing unnecessary package dependencies following CRAN notes
- Closed [\#93](https://github.com/iheid-library/iheiddown/issues/93) by
  adding bibliography statistics family of functions
  - [`percent_female()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
    displays the percentage of female authors in a `.bib` file
  - [`mean_year()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
    displays the mean of the publication year of the items in a given
    `.bib` file
  - [`mean_pages()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
    displays the mean of the page length of the items in a given `.bib`
    file
  - [`total_pages()`](https://iheid-library.github.io/iheiddown/reference/bibstats.md)
    displays the total number of pages of all items in a given `.bib`
    file

## iheiddown 0.8.2

CRAN release: 2021-06-24

- This release attends to the changes requested by CRAN:
  - value tags have been added for `advdate`, `bookdown_profile`,
    `count_words`, `preview`, and `theme_iheid`.
  - a running example has been added to `count_words.Rd`.

## iheiddown 0.8.1

### Presentations

- Closed [\#56](https://github.com/iheid-library/iheiddown/issues/56) by
  adding `xaringan_columns` JS macro for presentation
- Closed [\#70](https://github.com/iheid-library/iheiddown/issues/70) by
  implementing progressive slides that highlight the last item
- Closed [\#57](https://github.com/iheid-library/iheiddown/issues/57) by
  allowing users to add installed or remote logos on their slides
- Closed [\#69](https://github.com/iheid-library/iheiddown/issues/69) By
  rewriting the
  [`theme_iheid()`](https://iheid-library.github.io/iheiddown/reference/theme_iheid.md)
  function based on hrbrthemes structure
- Closed [\#74](https://github.com/iheid-library/iheiddown/issues/74) by
  implementing citations with
  [RefManageR](https://docs.ropensci.org/RefManageR)
- Closed [\#77](https://github.com/iheid-library/iheiddown/issues/77) by
  adding square on/off section elements
- Closed [\#80](https://github.com/iheid-library/iheiddown/issues/80) by
  adding the ninjutsu CSS slide slicing tools for better positioning
- Closed [\#79](https://github.com/iheid-library/iheiddown/issues/79) by
  removing hidden dependencies in the presentation vignette
- Closed [\#75](https://github.com/iheid-library/iheiddown/issues/75) by
  adding slide animations from the `animate.css` library

### Vignettes

- Closed [\#54](https://github.com/iheid-library/iheiddown/issues/54) by
  adding tutorial vignettes to get users started with each template
  (syllabus, thesis, presentation)

### Package

- Closed [\#78](https://github.com/iheid-library/iheiddown/issues/78) by
  reducing subdirectory size for CRAN submission
- Closed [\#68](https://github.com/iheid-library/iheiddown/issues/68) by
  fixing the error message indicating that the output format was not of
  class `rmarkdown_output_format`
- Closed [\#84](https://github.com/iheid-library/iheiddown/issues/84) by
  adding input argument to
  [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
  function
- Closed [\#81](https://github.com/iheid-library/iheiddown/issues/81) by
  adding initial
  [`count_words()`](https://iheid-library.github.io/iheiddown/reference/countwords.md)
  function
- Closed [\#60](https://github.com/iheid-library/iheiddown/issues/60) by
  expanding automatic rendering script for syllabi and presentation
  templates

## iheiddown 0.8.0

### Presentations

- Closed [\#23](https://github.com/iheid-library/iheiddown/issues/23) by
  adding a [xaringan](https://github.com/yihui/xaringan) presentation
  template with a custom IHEID CSS file
  - Please use
    [`xaringan::summon_remark()`](https://rdrr.io/pkg/xaringan/man/summon_remark.html)
    to install required libs locally if working offline

### Thesis

- Closed [\#27](https://github.com/iheid-library/iheiddown/issues/27)
  with a new selection of fonts for thesis: Helvetica, Droid Serif,
  Lucida Console
- Closed [\#53](https://github.com/iheid-library/iheiddown/issues/53) by
  saving all Markdown files with the `WINDOWS-1252` default encoding
  - Please use `WINDOWS-1252` as the default encoding on Windows
    machines instead of Unicode
- Closed [\#55](https://github.com/iheid-library/iheiddown/issues/55) by
  adding thesis pdf artifacts automatically to each release via a new
  `_render.R` file (included in the buildignore)

## iheiddown 0.7.4

### Package

- Updated README to inform users that new theses must be named
  “00-ProjectTitle” to avoid issues when merging Rmd files together
- Closed [\#39](https://github.com/iheid-library/iheiddown/issues/39) by
  adding the [ggplot2](https://ggplot2.tidyverse.org) theme
  [`theme_iheid()`](https://iheid-library.github.io/iheiddown/reference/theme_iheid.md)
  - Fixed [\#50](https://github.com/iheid-library/iheiddown/issues/50)
    by adding tests for
    [`theme_iheid()`](https://iheid-library.github.io/iheiddown/reference/theme_iheid.md)

### Thesis

- Closed [\#32](https://github.com/iheid-library/iheiddown/issues/32) by
  changing lorem ipsum to LOTR references
- Fixed [\#49](https://github.com/iheid-library/iheiddown/issues/49) by
  changing the “title” macro to “doctitle” to avoid an issue with Pandoc
  conversion to Latex on MacOS
- Fixed [\#47](https://github.com/iheid-library/iheiddown/issues/47) by
  tweaking the draft macro to display page numbers properly when
  activated
- Fixed [\#42](https://github.com/iheid-library/iheiddown/issues/42)
  where the
  [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
  function displayed placeholder text and headers for other unpreviewed
  chapters when knitting
- Closed [\#26](https://github.com/iheid-library/iheiddown/issues/26) by
  adding an automatic package citations function to the thesis template.
  - Fixed [\#45](https://github.com/iheid-library/iheiddown/issues/45)
    by changing the bibliography management tool to `{biblatex}` and
    implemented a series of macros in the YAML header of the index file
- Closed [\#46](https://github.com/iheid-library/iheiddown/issues/46) by
  adding an appendix example that can include all the code from chapter
  code chunks

### Syllabus

- Closed [\#32](https://github.com/iheid-library/iheiddown/issues/32) by
  changing lorem ipsum to LOTR references.

## iheiddown 0.7.3

### Package

- Fixed [\#38](https://github.com/iheid-library/iheiddown/issues/38) by
  adding `iheid_palettes` and
  [`iheid_palette()`](https://iheid-library.github.io/iheiddown/reference/iheid_palette.md)
  for accessing IHEID and SDG color palettes

### Thesis

- Closed [\#22](https://github.com/iheid-library/iheiddown/issues/22) by
  adding example of how to create a Gantt plot including call to
  [`iheid_palette()`](https://iheid-library.github.io/iheiddown/reference/iheid_palette.md)

## iheiddown 0.7.2

### Thesis

- Closed [\#28](https://github.com/iheid-library/iheiddown/issues/28) by
  adding more details to filenames
  - Added author details to
    [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
    output
  - Added author details to
    [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
    output
  - Added chapter details to
    [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
    output
- Paused minitoc
  - [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
    and
    [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
    clean up `*.maf` and `*.mtc` files afterward
- [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
  now exports to `versions/`
  - Closed [\#33](https://github.com/iheid-library/iheiddown/issues/33)
    as
    [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
    prints chapter abstract and chapter table of contents
  - Added manual `\setcounter{}` to example chapters
- Fixed [\#34](https://github.com/iheid-library/iheiddown/issues/34)
  cslreferences bug in
  [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
  and
  [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
- Replaced deprecated `\over` use in equations in chapter 3 example with
  `\frac{}{}`

### Package

- Release individual packages
- More colourful load
- Fixed `{citr}` dependency

## iheiddown 0.7.1

### Thesis

- Rescaled `{citr}` image in chapter 2 of template
- Added `{Equatiomatic}` option to chapter 3 of thesis template
- Added IHEIDThesisExample.pdf for demonstration purposes

### Package

- Updated README
- Added info on load

## iheiddown 0.7.0

### Thesis

- Added
  [`chapter_pdf()`](https://iheid-library.github.io/iheiddown/reference/chapter_pdf.md)
  knit function for previewing chapters (closes
  [\#19](https://github.com/iheid-library/iheiddown/issues/19))
- Added `bookdown_profile` addin for RStudio to improve access to the
  bookdown profile
- Overhaul of chapter 4 of skeleton:
  - More detail and figure on code chunks
  - More detail on including external graphics
  - More detail on loading, exploring, and summarising data
  - Added detail on presenting tables of inferential results (closes
    [\#18](https://github.com/iheid-library/iheiddown/issues/18))

### Syllabus

- Added ‘geneva-syllabus.csl’ to support in-text full citations (fixes
  [\#20](https://github.com/iheid-library/iheiddown/issues/20))
- Added ‘tightlist’ framework to syllabus template

## iheiddown 0.6.0

- Set up `testthat` for package
- Added
  [`advdate()`](https://iheid-library.github.io/iheiddown/reference/advdate.md)
  for incrementing dates by week
  - Updated syllabus template for
    [`advdate()`](https://iheid-library.github.io/iheiddown/reference/advdate.md)
  - Added test for
    [`advdate()`](https://iheid-library.github.io/iheiddown/reference/advdate.md)
- Added `chicago-syllabus.csl`
  - No more reliance on `RefManageR`
  - Imports `citr`, not strictly a dependence but highly recommended
  - No bibliography at end of document
  - Updated syllabus template for `chicago-syllabus.csl`
- Using second-level numbering for subsections in syllabus
  `template.tex`
- Added draft: true option in YAML
- Added codecov checks to github actions .yml

## iheiddown 0.5.1

- Fixed `front-matter/` error
- Shortened thesis abstract
- Elaborated thesis acknowledgements
- Shortened thesis preface
  - Elaborated *RMarkdown* motivation in thesis preface
- Renamed chapter 1 to `01-introduction.Rmd`
  - Discusses markup and formatting
- Renamed chapter 2 to `02-theory.Rmd`
  - Discusses bibliographies and citations
- Renamed chapter 3 to `03-method.Rmd`
  - Discusses inline code and math
- Renamed chapter 4 to `04-results.Rmd`
  - Discusses data analysis and tables and figures
- Added chapter 5 as `05-conclusion.Rmd`
  - Discusses additional resources and next steps
- Fixed references chapter title not appearing
- Added
  [`bookdown::preview_chapter()`](https://pkgs.rstudio.com/bookdown/reference/render_book.html)
  YAML to each chapter

## iheiddown 0.5.0

- Fixed issue
  [\#13](https://github.com/iheid-library/iheiddown/issues/13) related
  to bookdown v0.2.0
  - [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
    now a wrapper for
    [`bookdown::render_book()`](https://pkgs.rstudio.com/bookdown/reference/render_book.html)
    rather than
    [`bookdown::pdf_book()`](https://pkgs.rstudio.com/bookdown/reference/pdf_book.html)
  - [`syllabus_pdf()`](https://iheid-library.github.io/iheiddown/reference/syllabus_pdf.md)
    now a wrapper for
    [`rmarkdown::render()`](https://pkgs.rstudio.com/rmarkdown/reference/render.html)
    rather than
    [`rmarkdown::pdf_document()`](https://pkgs.rstudio.com/rmarkdown/reference/pdf_document.html)
  - Note that this is a breaking change compared to older scripts
- Fixed sectsty `\underbar` error
  - On thesis template
  - On syllabus template
- Fixed empty bibliography issue
  - Moved thesis references chapter
  - Changed front-and-back-matter to just front-matter
- Fixed ‘nobind’ global option issue
  - ‘oneside’ and ‘twoside’ remain as options
- Simplified syllabus skeleton structure
- Changed thesis output directory to ‘versions’
- Added more informative filenames for thesis and syllabus outputs

## iheiddown 0.4.0

- Differentiated between PhD theses and masters dissertations in front
  pages
  - Breaking change: Note that you will now need to specify phd: true or
    phd: false in metadata
- Added supervisor and second reader information to metadata, appear on
  first page
  - Added external examiner information to metadata, appears on first
    page for PhDs
- Updates to pull request template

## iheiddown 0.3.0

- Added
  [`syllabus_pdf()`](https://iheid-library.github.io/iheiddown/reference/syllabus_pdf.md)
  function
- Added syllabus template
  - Required sections: title, code, credits, year, semester, program,
    professor and TA details, course description
  - Optional sections: course aims, structure, materials, evaluation,
    policies
  - Body section for course schedule
- Added skeleton files for syllabus
  - Includes auto week progression
  - Includes example citations

## iheiddown 0.2.3

- Added a `NEWS.md` file to track changes to the package.
- Fixed double licensing
- Added features section to README

## iheiddown 0.2.0

- Added better fonts
- Added red links to citations and internal links
- [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
  now runs on XeLaTeX
- Some cleaning up of thesis template and skeleton

## iheiddown 0.1.1

- Added motivation to README

## iheiddown 0.1.0

### Major changes

- Added
  [`thesis_pdf()`](https://iheid-library.github.io/iheiddown/reference/thesis_pdf.md)
  function
- Migrated template resources (.tex, .cls, .csl) from skeleton to
  function resources
- Changed abbreviations from custom `mclistof` to `abbrv`
- Removed `thesisdown` dependence
- `iheiddown_profile` addin now defunct

### Minor changes

- Added `iheiddown` citation
- Updated README for knit-based usage and issue-based development
- Updated README with instructions for adapting the skeleton
- Updated README with simplified installation and setup instructions
- Updated logo
- Minor YAML changes
- Added issue/PR templates
- Added CODE_OF_CONDUCT

## iheiddown 0.0.1

- Setup package project
- Added MIT license
- Added `iheiddown.png` logo
- Added `skeleton.Rmd` and `template.yaml`
- Added skeleton chapters drawn from `thesisdown`
- Adapted Preface for `iheiddown`
- Added chapters folder in skeleton to simplify project structure
- Added template and class files drawn from `oxforddown`
- Added `SecretariatDocument.pdf` placeholder to skeleton
- Added all six title pages
- Locating IHEID logo in skeleton files (figures/)
- Added thesisno and department to metadata
- Renamed abstract to resume in metadata to avoid internal templating
  conflicts
- Added `_bookdown.yml`
- Added `iheiddown_profile` addin
- Removed html and word export options (for now)
