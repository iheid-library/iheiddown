# Creates an R Markdown PDF Thesis chapter

This function can be used in the header of each constituent chapter of
an IHEID thesis to output a draft version of the chapter for
proofreading or sending to your supervisor.

## Usage

``` r
chapter_pdf(input, ...)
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
knit: iheiddown::chapter_pdf
} # }
```
