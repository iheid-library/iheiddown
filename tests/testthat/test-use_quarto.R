test_that("use_quarto() copies the template, the extension and the brand", {
  dir <- tempfile()
  expect_message(paths <- use_quarto("syllabus", dir), "Copied")
  files <- list.files(dir, recursive = TRUE, all.files = TRUE)
  expect_setequal(files, c(
    "syllabus.qmd", "references.bib", "geneva-syllabus.csl",
    "_brand.yml", "iheid-logo.png",
    "_extensions/iheid-syllabus/_extension.yml",
    "_extensions/iheid-syllabus/typst-template.typ",
    "_extensions/iheid-syllabus/typst-show.typ",
    "_extensions/iheid-syllabus/ai-statement.lua",
    "_extensions/iheid-syllabus/color-text.lua"
  ))
  expect_length(paths, length(files))
})

test_that("use_quarto() keeps files that exist, unless asked to replace them", {
  dir <- tempfile()
  suppressMessages(use_quarto("problemset", dir))
  qmd <- file.path(dir, "problemset.qmd")
  writeLines("My work.", qmd)
  expect_message(paths <- use_quarto("problemset", dir), "Kept")
  expect_length(paths, 0)
  expect_equal(readLines(qmd), "My work.")
  suppressMessages(use_quarto("problemset", dir, overwrite = TRUE))
  expect_false(identical(readLines(qmd), "My work."))
})

test_that("use_quarto() gives an error for an unknown template", {
  expect_error(use_quarto("memo", tempfile()), "must be one of")
})

test_that("The extensions use the same Lua filters as the R Markdown formats", {
  for (template in names(quarto_templates)) {
    spec <- quarto_templates[[template]]
    manifest <- readLines(system.file("quarto", "_extensions", spec$extension,
                                      "_extension.yml", package = "iheiddown"))
    for (filter in spec$filters) {
      expect_true(any(grepl(filter, manifest, fixed = TRUE)), info = template)
      expect_true(file.exists(system.file("rmarkdown", "lua", filter,
                                          package = "iheiddown")))
    }
  }
})

test_that("The Quarto syllabus renders with Typst", {
  skip_if_no_quarto()
  dir <- render_quarto("syllabus", "syllabus.qmd")
  pdf <- file.path(dir, "syllabus.pdf")
  expect_true(file.exists(pdf))
  text <- pdf_text(pdf)
  if (!is.null(text)) {
    expect_match(text, "Week 1")
    expect_match(text, "Use of generative AI in this course")
  }
})

test_that("The Quarto problem set renders with Typst", {
  skip_if_no_quarto(packages = c("ggplot2", "modelsummary"))
  dir <- render_quarto("problemset", "problemset.qmd")
  pdf <- file.path(dir, "problemset.pdf")
  expect_true(file.exists(pdf))
  text <- pdf_text(pdf)
  if (!is.null(text)) {
    # The AI statement comes before the references. The page header can
    # come between them, so the pattern matches any text.
    expect_match(text, "(?s)Use of generative AI.*References", perl = TRUE)
  }
})

# The thesis is a Quarto book: `quarto render .` renders all chapters
# to versions/thesis.pdf
expect_thesis_text <- function(pdf) {
  text <- pdf_text(pdf)
  if (is.null(text)) return(invisible())
  expect_match(text, "THESIS")
  expect_match(text, "Use of generative AI")
  expect_match(text, "Chapter 1")
  expect_match(text, "Figure 4\\.1")
  expect_match(text, "Appendix A")
  # The AI statement is in the front matter, before the table of contents
  expect_match(text, "(?s)Use of generative AI.*[Cc]ontents", perl = TRUE)
}

test_that("The Quarto thesis renders with LaTeX", {
  skip_if_no_quarto(packages = "ggplot2")
  skip_if_not(nzchar(Sys.which("xelatex")), "XeLaTeX is not available")
  dir <- render_quarto("thesis", ".", c("--to", "iheid-thesis-pdf"))
  pdf <- file.path(dir, "versions", "thesis.pdf")
  expect_true(file.exists(pdf))
  expect_thesis_text(pdf)
})

test_that("The Quarto thesis renders with Typst", {
  skip_if_no_quarto(packages = "ggplot2")
  dir <- render_quarto("thesis", ".", c("--to", "iheid-thesis-typst"))
  pdf <- file.path(dir, "versions", "thesis.pdf")
  expect_true(file.exists(pdf))
  expect_thesis_text(pdf)
})

test_that("The Quarto slides render with reveal.js and PowerPoint", {
  skip_if_no_quarto(packages = "ggplot2")
  # The starter file has both formats, so `quarto render` makes both
  dir <- render_quarto("slides", "slides.qmd")
  html <- file.path(dir, "slides.html")
  expect_true(file.exists(html))
  text <- paste(readLines(html, warn = FALSE), collapse = "\n")
  expect_match(text, "Use of generative AI")
  expect_match(text, "iheid-logo-square.png")
  expect_match(text, 'class="iheid-photo"')

  pptx <- file.path(dir, "slides.pptx")
  expect_true(file.exists(pptx))
  files <- utils::unzip(pptx, exdir = tempfile())
  slides <- grep("ppt/slides/slide[0-9]+\\.xml$", files, value = TRUE)
  text <- vapply(slides, function(f) paste(readLines(f, warn = FALSE),
                                           collapse = ""), "")
  # Each `##` heading is a slide, and the AI statement has a slide of its own
  expect_gt(length(slides), 10)
  expect_true(any(grepl("Use of generative AI", text) &
                    !grepl("Citations", text)))
  layouts <- grep("slideLayouts/slideLayout[0-9]+\\.xml$", files, value = TRUE)
  names <- vapply(layouts, function(f) paste(readLines(f, warn = FALSE),
                                             collapse = ""), "")
  expect_true(any(grepl('name="Title Slide"', names)))
})

test_that("The Quarto poster renders with Typst in all layouts", {
  skip_if_no_quarto(packages = "ggplot2")
  for (layout in c("columns", "betterland", "betterport")) {
    output <- paste0("poster-", layout, ".pdf")
    dir <- render_quarto("poster", "poster.qmd",
                         c("-M", paste0("poster-layout:", layout),
                           "-o", output))
    pdf <- file.path(dir, output)
    expect_true(file.exists(pdf), label = layout)
    text <- pdf_text(pdf)
    if (!is.null(text)) {
      expect_match(text, "better posters", label = layout)
      expect_match(text, "Use of generative AI", label = layout)
    }
  }
})
