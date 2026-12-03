# Helpers for the tests that render the templates.
# These tests are slow and need LaTeX, so they do not run on CRAN.
# CI renders all templates in a separate job, with R/_render.R.

skip_if_cannot_render <- function(latex = TRUE, packages = character()) {
  skip_on_cran()
  skip_if_not(rmarkdown::pandoc_available("3.1.8"),
              "Pandoc 3.1.8 or later is not available")
  if (latex) skip_if_not(nzchar(Sys.which("xelatex")), "XeLaTeX is not available")
  for (package in packages) skip_if_not_installed(package)
}

# Drafts `template` in a new temporary folder, renders the draft with
# `render`, and returns the paths of all files in the folder afterwards.
# `render` gets the name of the .Rmd file and runs in the draft folder,
# because the formats write their output next to the input.
render_template <- function(template, render, name = "draft") {
  dir <- tempfile("iheiddown-")
  dir.create(dir)
  old <- setwd(dir)
  on.exit(setwd(old), add = TRUE)
  # Some TeX tools keep a cache in TMPDIR, which R CMD check reports as
  # detritus. The cache goes in R's own temporary folder, which R removes.
  old_tmp <- Sys.getenv("TMPDIR", unset = NA)
  Sys.setenv(TMPDIR = dir)
  on.exit(if (is.na(old_tmp)) Sys.unsetenv("TMPDIR") else
    Sys.setenv(TMPDIR = old_tmp), add = TRUE)
  rmarkdown::draft(name, template = template, package = "iheiddown",
                   create_dir = TRUE, edit = FALSE)
  setwd(name)
  suppressMessages(render(paste0(name, ".Rmd")))
  normalizePath(list.files(recursive = TRUE, full.names = TRUE))
}

# The text of a PDF, or NULL if pdftools is not installed
pdf_text <- function(file) {
  if (!requireNamespace("pdftools", quietly = TRUE)) return(NULL)
  paste(pdftools::pdf_text(file), collapse = "\n")
}
