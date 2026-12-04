# Each Quarto template: its Quarto extension, the Lua filters the extension
# uses, and the files it shares with the R Markdown template of the same name.
# The shared files stay in one place, in inst/rmarkdown, and are copied
# from there.
quarto_templates <- list(
  syllabus = list(
    extension = "iheid-syllabus",
    filters = c("ai-statement.lua", "color-text.lua"),
    rmarkdown = "syllabus",
    shared = c("references.bib", "geneva-syllabus.csl")
  ),
  problemset = list(
    extension = "iheid-problemset",
    filters = "ai-statement.lua",
    rmarkdown = "problemset",
    shared = c("references.bib", "chicago-author-date.csl", "volcano.jpg")
  ),
  thesis = list(
    extension = "iheid-thesis",
    filters = "ai-statement.lua",
    rmarkdown = "thesis",
    shared = c("bib/references.bib", "data/flights.csv", "figures/iheid.png")
  ),
  slides = list(
    extension = "iheid-slides",
    filters = "ai-statement.lua",
    rmarkdown = "presentation",
    shared = character()
  ),
  poster = list(
    extension = "iheid-poster",
    filters = "ai-statement.lua",
    rmarkdown = "iheiddown_poster",
    shared = character()
  )
)

#' Start a Quarto document from an IHEID template
#'
#' @description
#' `use_quarto()` copies a Quarto template for a Geneva Graduate Institute
#' document into a folder: a starter `.qmd` file, the Quarto extension
#' that formats it, the Institute's `_brand.yml` file and logo,
#' and any example files the template uses.
#'
#' Render the document with the Render button in RStudio or Positron,
#' or with `quarto render` in a terminal.
#' The PDF formats use [Typst](https://typst.app/docs/), which Quarto includes,
#' so they do not need a LaTeX installation.
#' The slides use [reveal.js](https://quarto.org/docs/presentations/revealjs/),
#' and can also be made as a PowerPoint file.
#'
#' `use_quarto()` needs no internet connection and no other R package.
#' Quarto itself must be installed to render the document.
#' RStudio and Positron include Quarto.
#'
#' @param template The template to use:
#'   - `"syllabus"`: a course syllabus, with a weekly schedule.
#'   - `"problemset"`: a problem set or assignment.
#'   - `"thesis"`: a master's thesis or PhD dissertation, as a Quarto book.
#'     It renders with LaTeX by default, with the layout of [thesis_pdf()].
#'     `_quarto.yml` can also render it with Typst.
#'   - `"slides"`: slides for a talk or a class, with the layouts of the
#'     Institute's PowerPoint template. The `iheid-slides-revealjs` format
#'     makes a web page: open it in a web browser to present.
#'     The `iheid-slides-pptx` format makes a PowerPoint file.
#'   - `"poster"`: a conference poster. The `poster-layout` field
#'     chooses one of three layouts: `columns`, `betterland` or `betterport`.
#' @param dir The folder to put the files in.
#'   `use_quarto()` makes the folder if it does not exist.
#' @param overwrite If `FALSE`, the default, files that already exist
#'   in `dir` are not changed.
#' @return The paths of the files that were copied, invisibly.
#' @seealso [ai_statement()] for the `ai-statement` field
#'   that all templates have.
#' @examples
#' dir <- file.path(tempdir(), "MINT001")
#' use_quarto("syllabus", dir)
#' list.files(dir, recursive = TRUE)
#' @export
use_quarto <- function(template = names(quarto_templates), dir = ".",
                       overwrite = FALSE) {
  template <- rlang::arg_match(template)
  spec <- quarto_templates[[template]]
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)

  # file.path(), not system.file() with many names, which drops missing files
  root <- system.file(package = "iheiddown")
  package_file <- function(...) file.path(root, ...)
  extension_dir <- file.path("_extensions", spec$extension)
  starter <- list.files(package_file("quarto", "templates", template))

  sources <- c(
    package_file("quarto", "templates", template, starter),
    package_file("rmarkdown", "templates", spec$rmarkdown, "skeleton",
                 spec$shared),
    list.files(package_file("quarto", "_extensions", spec$extension),
               full.names = TRUE),
    package_file("rmarkdown", "lua", spec$filters),
    package_file("quarto", "_brand.yml"),
    package_file("logos", "Logo_IHEID_couleur.png")
  )
  targets <- c(
    starter,
    spec$shared,
    file.path(extension_dir,
              list.files(package_file("quarto", "_extensions", spec$extension))),
    file.path(extension_dir, spec$filters),
    "_brand.yml",
    "iheid-logo.png"
  )

  missing <- !file.exists(sources)
  if (any(missing)) {
    cli::cli_abort(c("The installed {.pkg iheiddown} has no file for
                      {.file {targets[missing]}}.",
                     "i" = "Please reinstall {.pkg iheiddown}."))
  }

  paths <- file.path(dir, targets)
  exists <- file.exists(paths)
  copy <- overwrite | !exists
  for (folder in unique(dirname(paths[copy]))) {
    dir.create(folder, recursive = TRUE, showWarnings = FALSE)
  }
  file.copy(sources[copy], paths[copy], overwrite = TRUE)

  # The file to edit first: _quarto.yml for a book, else the .qmd file
  main <- if ("_quarto.yml" %in% starter) "_quarto.yml" else
    starter[endsWith(starter, ".qmd")][1]
  main <- file.path(dir, main)
  cli::cli_inform(c(
    "v" = "Copied the {.val {template}} template to {.path {dir}}.",
    if (any(!copy)) c("!" = "Kept {sum(!copy)} file{?s} that already
                            existed: {.file {targets[!copy]}}.",
                      "i" = "Use {.code overwrite = TRUE} to replace them."),
    "i" = "Edit {.path {main}}, and render it with the Render button
           or {.code quarto render} in a terminal."
  ))
  invisible(paths[copy])
}

#' Make a Quarto project from the RStudio New Project dialog
#'
#' RStudio calls this function when you choose
#' *File* > *New Project* > *New Directory* > *IHEID document (Quarto)*.
#' Use [use_quarto()] in other editors and in scripts.
#'
#' @param path The folder of the new project.
#' @param template The template, as for [use_quarto()].
#' @param ... Other fields from the dialog, which are not used.
#' @return The paths of the files that were copied, invisibly.
#' @keywords internal
#' @export
quarto_project <- function(path, template = "syllabus", ...) {
  use_quarto(template, dir = path)
}
