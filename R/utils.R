# Helper function that returns the path of the file open in the source editor
# of RStudio or Positron. It uses `{rstudioapi}` only if it is installed.
# If no editor is available, it gives an error (if `required`) or NULL.
active_file <- function(required = TRUE, arg = "file",
                        call = rlang::caller_env()) {
  path <- NULL
  if (requireNamespace("rstudioapi", quietly = TRUE) &&
      rstudioapi::isAvailable()) {
    path <- tryCatch(rstudioapi::getSourceEditorContext()$path,
                     error = function(e) NULL)
    if (!is.null(path) && !nzchar(path)) path <- NULL
  }
  if (is.null(path) && required) {
    cli::cli_abort(c("Please give {.arg {arg}}, the path to the file.",
                     "i" = paste("Without {.arg {arg}}, iheiddown uses the",
                                 "file open in RStudio or Positron.")),
                   call = call)
  }
  path
}
