#' Previewing rmarkdown documents
#'
#' Use the \pkg{servr} package to continuously serve and reload
#' the Rmd document. Run \code{preview_start()} function while viewing the Rmd
#' panel of your presentation. To stop the server, run \code{preview_stop()}.
#' @name preview
#' @param file_path The input Rmd file path (if missing and in RStudio, the
#' current active document is used).
#' @param ... Additional arguments passed to
#' \code{rmarkdown::\link[rmarkdown]{render}()}.
#' @details These functions need the `{xaringan}` and `{servr}` packages.
#'
#' `preview_start()` is superseded, with the `{xaringan}` presentation
#' template. For the Quarto slides of [use_quarto()], use the Render button,
#' or `quarto preview` in a terminal, which also reloads the slides.
#' @references xaringan
#' @return Starts serving the current files to RStudio's Viewer pane.
#' @export
preview_start <- function(file_path, ...) {
  rlang::check_installed(c("xaringan", "servr"), "to preview documents.")
  if (missing(file_path)) file_path <- active_file(arg = "file_path")
  xaringan::inf_mr(moon = file_path, ...)
  cli::cli_inform(c("v" = "Preview started."))
}

#' @rdname preview
#' @param which An integer vector of the server IDs;
#' by default, IDs of all existing servers in the current R session obtained
#' from `daemon_list()`, i.e., all daemon servers will be stopped by default.
#' @return Stops serving the current files to RStudio's Viewer pane.
#' @export
preview_stop <- function(which = NULL) {
  rlang::check_installed("servr", "to stop the preview.")
  if (is.null(which)) which <- servr::daemon_list()
  servr::daemon_stop(which)
  cli::cli_inform(c("v" = "Preview stopped."))
}
