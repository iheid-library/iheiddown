#' Statements on the use of generative AI
#'
#' @description
#' All iheiddown formats can add a statement on the use of generative AI
#' to the document.
#' Give the `ai-statement` field in the YAML header of the document:
#'
#' ```yaml
#' ai-statement: false          # no generative AI was used
#' ai-statement: "Free text."   # your own statement
#' ai-statement:
#'   tools: ["Claude Opus 4.5 (Anthropic, May 2026)", "DeepL (DeepL SE, May 2026)"]
#'   uses: [checking grammar, translating sources]
#'   text: "Optional free text, which replaces the generated sentence."
#'   title: "Optional heading"
#' ```
#'
#' Give the version of each tool and the month you used it,
#' as the Institute's rules on the use of AI in academic work ask.
#' If the document has no `ai-statement` field, no statement is added.
#' Make sure that the statement agrees with the current regulations of the
#' Institute and the instructions of your supervisor or instructor.
#'
#' @details
#' The PDF and poster formats use a Lua filter (`ai-statement.lua`) that
#' Pandoc runs. The filter puts the statement:
#'
#' 1. in a div with the id `ai-statement`, if the document has one
#'   (write `::: {#ai-statement}` and `:::` where you want it);
#' 2. in the front matter, for `thesis_pdf()`;
#' 3. at the end of the document, for all other formats.
#'   If the last heading of the document has a references title, such as
#'   "References" or "Bibliography", the statement goes before that heading.
#'
#' The superseded presentation format (`{xaringan}`) does not use Pandoc for the slides,
#' so the presentation template calls `ai_statement()` on its last slide.
#' `ai_statement()` makes the same text as the Lua filter.
#' @param spec The statement, in the same forms as the `ai-statement` field.
#'   By default, the `ai-statement` field of the document that is knitted.
#' @return `ai_statement()` returns the statement as a Markdown string,
#'   or an empty string if there is no statement.
#'   `ai_statement_filter()` returns the path to the Lua filter.
#' @examples
#' ai_statement(FALSE)
#' ai_statement(list(tools = c("Claude Opus 4.5 (Anthropic, May 2026)",
#'                             "DeepL (DeepL SE, May 2026)"),
#'                   uses = c("checking grammar", "translating sources")))
#' @name ai_statement
NULL

#' @rdname ai_statement
#' @export
ai_statement <- function(spec = rmarkdown::metadata[["ai-statement"]]) {
  no_use <- paste("No generative AI tools were used in the preparation",
                  "of this document.")
  responsibility <- paste("The author checked all output from these tools",
                          "and takes full responsibility for the content",
                          "of this document.")
  if (is.null(spec) || isTRUE(spec)) return("")
  if (isFALSE(spec)) return(no_use)
  if (is.list(spec)) {
    if (!is.null(spec$text)) return(trimws(paste(spec$text, collapse = " ")))
    tools <- as.character(unlist(spec$tools))
    if (length(tools) == 0) return(no_use)
    sentence <- paste("The author used", join_english(tools))
    uses <- as.character(unlist(spec$uses))
    if (length(uses) > 0) {
      sentence <- paste(sentence, "for", join_english(uses))
    }
    return(paste0(sentence, ". ", responsibility))
  }
  text <- trimws(paste(spec, collapse = " "))
  if (tolower(text) %in% c("false", "none", "no")) return(no_use)
  text
}

#' @rdname ai_statement
#' @export
ai_statement_filter <- function() {
  rmarkdown::pkg_file_lua("ai-statement.lua", package = "iheiddown")
}

# Helper function: "a", "a and b", "a, b and c"
join_english <- function(items) {
  n <- length(items)
  if (n <= 1) return(paste(items, collapse = ""))
  paste(paste(items[-n], collapse = ", "), "and", items[n])
}

# Helper function that adds the iheiddown Lua filters to an output format
add_lua_filters <- function(format, filters = "ai-statement.lua") {
  format$pandoc$lua_filters <- c(
    format$pandoc$lua_filters,
    rmarkdown::pkg_file_lua(filters, package = "iheiddown")
  )
  format
}
