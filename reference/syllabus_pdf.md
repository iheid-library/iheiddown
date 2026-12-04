# Creates an R Markdown PDF Syllabus document

This is a function called in output in the YAML of the driver Rmd file
to specify using the IHEID Syllabus LaTeX template file.

## Usage

``` r
syllabus_pdf(input, ...)
```

## Arguments

- input:

  The name of the .Rmd file to serve as input.

- ...:

  Instructions passed to the function from a correctly specified .Rmd
  document

## Value

A modified `pdf_document` based on the IHEID Syllabus LaTeX template,
automatically named by course and date.

## Examples

``` r
if (FALSE) { # \dontrun{
output:
  iheiddown::syllabus_pdf:
    input: "Untitled.Rmd" 
    # Replace with whatever the name of this file is, e.g. "MINT001.Rmd"
} # }
```
