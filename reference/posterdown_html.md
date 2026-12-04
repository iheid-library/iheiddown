# Posterdown inspired HTML posters

These functions render different versions of the original `{posterdown}`
templates with a little IHEID twist to them. All exports are in HTML
format. You can save them by printing them to PDF via a modern browser.
These functions need the `{pagedown}` package.

The output format `poster_betterland()` mimics the style of the
BetterPoster movement from twitter with an IHEID twist.

The output format `poster_betterport()` mimics the style of the
BetterPoster movement from twitter with an IHEID twist.

## Usage

``` r
iheiddown_poster(
  ...,
  template = system.file("rmarkdown", "templates", "iheiddown_poster", "resources",
    "template.html", package = "iheiddown"),
  css = NULL
)

iheiddown_betterland(
  ...,
  template = system.file("rmarkdown", "templates", "iheiddown_betterland", "resources",
    "template.html", package = "iheiddown"),
  css = NULL
)

iheiddown_betterport(
  ...,
  template = system.file("rmarkdown", "templates", "iheiddown_betterport", "resources",
    "template.html", package = "iheiddown"),
  css = NULL
)
```

## Source

[`{Posterdown}`](https://github.com/brentthorne/posterdown)

## Arguments

- ...:

  Additional arguments to
  [`rmarkdown::html_document`](https://pkgs.rstudio.com/rmarkdown/reference/html_document.html)

- template:

  Additional argument passed to
  [`pagedown::poster_relaxed`](https://rdrr.io/pkg/pagedown/man/poster_relaxed.html).
  IHEID poster templates by default.

- css:

  Additional argument passed to
  [`pagedown::poster_relaxed`](https://rdrr.io/pkg/pagedown/man/poster_relaxed.html).
  NULL by default.

## Value

R Markdown output format to pass to
[`rmarkdown::render()`](https://pkgs.rstudio.com/rmarkdown/reference/render.html)

## Examples

``` r
if (FALSE) { # \dontrun{
file <- file.path(tempdir(),"foo.rmd")
rmarkdown::draft(file, template="iheiddown_poster", package="iheiddown")
} # }
```
