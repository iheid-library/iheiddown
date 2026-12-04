#' Reporting bibliographic statistics
#' 
#' These functions are useful for calculating salient statistics
#' on the bibliographies used for dissertations or syllabi. They include the
#' following functions/metrics:
#' 
#' \describe{
#'   \item{`percent_female()`}{Displays the percentage of authors in a
#'   `.bib` file that a name-based inference classifies as female.
#'   See the `{gender}` package for more details.}
#'   \item{`mean_year()`}{Displays the average year of publication of the items
#'   in a given `.bib` file.}
#'   \item{`mean_pages()`}{Displays the average number of pages of the items
#'   in a given `.bib` file.}
#'   \item{`total_pages()`}{Displays the total number of pages of all items
#'   in a given `.bib` file.}
#' }
#' @name bibstats
#' @param bib_file A .bib file for the project.
#'   If not given, the functions use the first .bib file in the folder of
#'   `rmd_file`, or else in the working directory.
#' @param rmd_file An .Rmd or .qmd file.
#'   If given, only the entries that this file cites are used.
#'   If not given and in RStudio or Positron, the file open in the source editor
#'   is used. Otherwise all of the entries in `bib_file` are used.
#' @param by A string in c("author", "publication") which determines if the
#' percentage of female authors is computed across all papers or the percentage
#' represents the proportion of papers written by at least one woman.
#' @details
#'   These functions need the `{bib2df}` package.
#'   `percent_female()` also needs the `{gender}` package.
#'   It sends the first names of the authors to the genderize.io API,
#'   which infers a gender from a first name only.
#'   Such an inference is often wrong, for example for names that are not
#'   common in Europe or North America, and for people who are not
#'   women or men.
#'   Use the result as an approximate indicator only.
#' @return Prints a summary statistic (e.g. mean or proportion)
NULL

#' @rdname bibstats
#' @export
percent_female <- function(bib_file = NULL, rmd_file = NULL,
                           by = c("author", "publication")) {
  by <- match.arg(by)
  rlang::check_installed("gender", "to infer gender from first names.")
  bib <- bib_entries(bib_file, rmd_file)
  authors <- lapply(bib$AUTHOR, first_names)
  if (by == "author") {
    gender <- lookup_gender(function() {
      table(gender::gender(unlist(authors), method = "genderize")$gender)
    })
    if (is.null(gender)) return(invisible(NULL))
    share <- sum(gender[names(gender) == "female"]) / sum(gender)
  } else {
    gender <- lookup_gender(function() {
      vapply(authors, function(x)
        any(gender::gender(x, method = "genderize")$gender == "female"),
        logical(1))
    })
    if (is.null(gender)) return(invisible(NULL))
    share <- sum(gender) / length(gender)
  }
  paste0(round(share, 2) * 100, "% female authors")
}

#' @rdname bibstats
#' @export
mean_year <- function(bib_file = NULL, rmd_file = NULL) {
  bib <- bib_entries(bib_file, rmd_file)
  years <- suppressWarnings(as.numeric(bib$YEAR))
  if ("DATE" %in% names(bib)) {
    # biblatex files can give the year in the DATE field
    from_date <- suppressWarnings(as.numeric(substr(bib$DATE, 1, 4)))
    years <- ifelse(is.na(years), from_date, years)
  }
  paste0("Average date of publication: ", round(mean(years, na.rm = TRUE)))
}

#' @rdname bibstats
#' @export
mean_pages <- function(bib_file = NULL, rmd_file = NULL) {
  pages <- page_counts(bib_entries(bib_file, rmd_file))
  paste0("Average number of pages: ", round(mean(pages)))
}

#' @rdname bibstats
#' @export
total_pages <- function(bib_file = NULL, rmd_file = NULL) {
  pages <- page_counts(bib_entries(bib_file, rmd_file))
  paste0("Total number of pages: ", round(sum(pages)))
}

# Helper function that reads the .bib file and keeps only the entries that
# the R Markdown or Quarto file cites
bib_entries <- function(bib_file = NULL, rmd_file = NULL) {
  if (is.null(rmd_file)) rmd_file <- active_file(required = FALSE)
  if (is.null(bib_file)) {
    bib_file <- find_bib(if (is.null(rmd_file)) "." else dirname(rmd_file))
  }
  rlang::check_installed("bib2df", "to read .bib files.")
  bib <- suppressMessages(suppressWarnings(bib2df::bib2df(bib_file)))
  if (!is.null(rmd_file)) {
    bib <- bib[bib$BIBTEXKEY %in% get_used_bib(rmd_file), , drop = FALSE]
  }
  bib
}

# Helper function that returns the number of pages of each entry
page_counts <- function(bib) {
  pages <- bib$PAGES[!is.na(bib$PAGES)]
  pages <- strsplit(pages, "\\s*(-+|\u2013|\u2014)\\s*")
  vapply(pages, function(x) {
    x <- suppressWarnings(as.numeric(x))
    if (length(x) == 2) x[[2]] - x[[1]] else x[[1]]
  }, numeric(1))
}

# Helper function that returns the first name of each author in
# "Last, First" or "First Last" form. Braces from the .bib file are removed.
first_names <- function(authors) {
  authors <- gsub("[{}]", "", authors)
  authors <- ifelse(grepl(",", authors), sub("^[^,]*,\\s*", "", authors),
                    authors)
  sub("\\s.*$", "", trimws(authors))
}

find_bib <- function(dir = ".") {
  bibs <- list.files(dir, pattern = "\\.bib$")
  if (length(bibs) < 1) {
    cli::cli_abort(c("No {.file .bib} file found in {.path {dir}}.",
                     "i" = "Please give {.arg bib_file}."))
  }
  bib <- bibs[[1]]
  cli::cli_inform(c("i" = "Using {.file {bib}}."))
  file.path(dir, bib)
}

# Helper function that runs a lookup with the `{gender}` package.
# It returns NULL with a warning if the lookup fails,
# for example when the genderize.io API rate limit is reached.
lookup_gender <- function(lookup) {
  tryCatch(lookup(), error = function(e) {
    cli::cli_warn(c("The {.pkg gender} lookup failed: {conditionMessage(e)}",
                    "i" = paste("The genderize.io API has a rate limit.",
                                "If you reached the limit,",
                                "please wait a few hours and try again.")))
    NULL
  })
}
