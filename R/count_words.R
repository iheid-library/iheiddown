#' A function for counting words in an Rmarkdown document.
#'
#' `count_words()` takes a path to a .Rmd file and returns a word count
#' of its prose.
#' It does not count the YAML front matter, code chunks, inline R code,
#' or HTML comments.
#' `count_words2()` takes a path to a rendered PDF file and returns
#' a word count of all of the text in the PDF.
#'
#' @name countwords
#' @param file A path to a .Rmd file (for `count_words()`) or to a .pdf file
#'   (for `count_words2()`).
#'   If missing and in RStudio, the file open in the source editor is used.
#'   For `count_words2()`, the PDF with the same name as that file is used.
#' @details
#'   A word is a sequence of letters, digits or underscores.
#'   Apostrophes, periods and colons inside a word do not split the word,
#'   so "don't", "e.g." and "3.14" are each one word.
#'   Hyphens split words, so "long-form" is two words.
#'   `count_words2()` needs the `{pdftools}` package.
#' @return A scalar representing the number of words in the document.
#' @examples
#' rmarkdown::draft(file = "test", template = "html_vignette",
#' package = "rmarkdown", create_dir = TRUE, edit = FALSE)
#' iheiddown::count_words("test/test.Rmd")
#' unlink("test", recursive = TRUE)
#'
NULL

#' @rdname countwords
#' @export
count_words <- function(file) {
  # Get currently viewed panel in RStudio if file is not specified
  if (missing(file)) file <- active_file()
  prose <- strip_rmd(readLines(file, warn = FALSE, encoding = "UTF-8"))
  count_tokens(prose)
}

#' @rdname countwords
#' @export
count_words2 <- function(file) {
  # Get currently viewed panel in RStudio if file is not specified
  if (missing(file)) file <- sub("\\.[Rrq]md$", ".pdf", active_file())
  if (!file.exists(file)) {
    cli::cli_abort(c("No PDF found at {.path {file}}.",
                     "i" = "Please render the document first."))
  }
  rlang::check_installed("pdftools", "to read the text of a PDF.")
  count_tokens(pdftools::pdf_text(file))
}

# Helper function to count word tokens in a character vector
count_tokens <- function(text) {
  text <- text[!is.na(text)]
  words <- gregexpr("[\\p{L}\\p{N}_]+(?:['\u2019.:][\\p{L}\\p{N}_]+)*",
                    text, perl = TRUE)
  sum(vapply(words, function(x) sum(x > 0), integer(1)))
}

# Helper function that returns only the prose lines of an R Markdown document.
# It removes the YAML front matter, fenced code chunks, HTML comments,
# and inline R code. Other lines are kept as they are.
strip_rmd <- function(lines) {
  lines <- remove_front_matter(lines)
  lines <- remove_code_chunks(lines)
  lines <- remove_html_comment(lines)
  remove_inline_code(lines)
}

# Helper function to remove the YAML front matter: a block that starts with
# "---" on the first non-empty line and ends with the next "---" or "...".
remove_front_matter <- function(lines) {
  first <- which(nzchar(trimws(lines)))[1]
  if (is.na(first) || !grepl("^---\\s*$", lines[first])) return(lines)
  ends <- which(grepl("^(---|\\.\\.\\.)\\s*$", lines))
  end <- ends[ends > first][1]
  if (is.na(end)) return(lines)
  lines[-seq_len(end)]
}

# Helper function for removing fenced code chunks (from an opening fence of
# three or more backticks or tildes to the matching closing fence).
remove_code_chunks <- function(lines) {
  keep <- rep(TRUE, length(lines))
  fence <- NULL
  for (i in seq_along(lines)) {
    if (is.null(fence)) {
      open <- regmatches(lines[i], regexpr("^\\s*(`{3,}|~{3,})", lines[i]))
      if (length(open) == 1) {
        fence <- trimws(open)
        keep[i] <- FALSE
      }
    } else {
      keep[i] <- FALSE
      if (grepl(paste0("^\\s*", fence, "\\s*$"), lines[i])) fence <- NULL
    }
  }
  lines[keep]
}

# Helper function to remove inline R code (`r ...` and `{r} ...`) but keep
# the rest of the line
remove_inline_code <- function(lines) {
  gsub("`(r|\\{r\\})[ \t][^`]*`", "", lines)
}

# Helper function to remove HTML comments, including comments over many lines
remove_html_comment <- function(lines) {
  if (length(lines) == 0) return(lines)
  text <- paste(lines, collapse = "\n")
  text <- gsub("(?s)<!--.*?-->", "", text, perl = TRUE)
  strsplit(text, "\n", fixed = TRUE)[[1]]
}
