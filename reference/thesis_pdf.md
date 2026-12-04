# Creates an R Markdown PDF Thesis document

This is a function called in output in the YAML of the driver Rmd file
to specify using the IHEID Thesis LaTeX template file.

## Usage

``` r
thesis_pdf(input = ".", ...)
```

## Arguments

- input:

  Rmd input file that will be processed by the function.

- ...:

  Instructions passed to the function from a correctly specified .Rmd
  document

## Value

A modified `pdf_document` based on the IHEID Thesis LaTeX template

## Examples

``` r
if (FALSE) { # \dontrun{
knit: iheiddown::thesis_pdf
} # }
```
