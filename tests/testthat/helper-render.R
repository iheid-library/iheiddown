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

# The Quarto command, from QUARTO_PATH or the PATH, or "" if there is none
quarto_bin <- function() {
  path <- Sys.getenv("QUARTO_PATH")
  if (nzchar(path) && file.exists(path)) return(path)
  unname(Sys.which("quarto"))
}

skip_if_no_quarto <- function(packages = character()) {
  skip_on_cran()
  skip_if_not(nzchar(quarto_bin()), "Quarto is not available")
  for (package in packages) skip_if_not_installed(package)
}

# Copies `template` with use_quarto() to a new temporary folder,
# renders `file` there with Quarto, and returns the folder.
# `args` are more arguments for `quarto render`, such as c("--to", "typst").
render_quarto <- function(template, file, args = character()) {
  dir <- tempfile("iheiddown-quarto-")
  suppressMessages(use_quarto(template, dir))
  old <- setwd(dir)
  on.exit(setwd(old), add = TRUE)
  # As in render_template(): TeX and Typst tools may keep caches in TMPDIR
  old_tmp <- Sys.getenv("TMPDIR", unset = NA)
  Sys.setenv(TMPDIR = dir)
  on.exit(if (is.na(old_tmp)) Sys.unsetenv("TMPDIR") else
    Sys.setenv(TMPDIR = old_tmp), add = TRUE)
  output <- system2(quarto_bin(), c("render", file, args, "--quiet"),
                    stdout = TRUE, stderr = TRUE)
  status <- attr(output, "status")
  if (!is.null(status) && status != 0) {
    fail(paste(c("quarto render failed:", output), collapse = "\n"))
  }
  dir
}
