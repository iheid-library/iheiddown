# #' @rdname bibstats
# #' @importFrom stringr str_replace_all str_replace fixed
# #' @importFrom bib2df bib2df df2bib
# #' @importFrom purrr map
# #' @export
# fix_bib <- function(bib_file) {
#   if (missing(bib_file)) bib_file <- find_bib()
#   bib <- suppressMessages(bib2df::bib2df(bib_file))
#   bib$PAGES <- stringr::str_replace_all(bib$PAGES,
#                                         stringr::fixed("{\\textendash}"), "--")
#   bib$AUTHOR <- purrr::map(bib$AUTHOR, function(x) {
#     x <- stringr::str_replace(x, "^", "{")
#     x <- stringr::str_replace(x, "\\{\\{", "{")
#     x <- stringr::str_replace(x, "$", "}")
#     x <- stringr::str_replace(x, "\\}\\}", "}")
#   })
#   bib$EDITOR <- purrr::map(bib$EDITOR, function(x) {
#     x <- stringr::str_replace(x, "^", "{")
#     x <- stringr::str_replace(x, "\\{\\{", "{")
#     x <- stringr::str_replace(x, "$", "}")
#     x <- stringr::str_replace(x, "\\}\\}", "}")
#   })
#   bib2df::df2bib(bib, bib_file)
# }

# Helper function that returns the citation keys used in an R Markdown file.
# A citation key starts with "@" that does not follow a letter or digit,
# so email addresses are not counted.
get_used_bib <- function(rmd_file) {
  prose <- strip_rmd(readLines(rmd_file, warn = FALSE, encoding = "UTF-8"))
  keys <- regmatches(prose,
                     gregexpr("(?<![\\w@])@[\\w](?:[\\w:.#$%&+?<>~/-]*[\\w])?",
                              prose, perl = TRUE))
  keys <- unique(sub("^@", "", unlist(keys)))
  keys
}
