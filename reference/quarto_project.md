# Make a Quarto project from the RStudio New Project dialog

RStudio calls this function when you choose *File* \> *New Project* \>
*New Directory* \> *IHEID document (Quarto)*. Use
[`use_quarto()`](https://iheid-library.github.io/iheiddown/reference/use_quarto.md)
in other editors and in scripts.

## Usage

``` r
quarto_project(path, template = "syllabus", ...)
```

## Arguments

- path:

  The folder of the new project.

- template:

  The template, as for
  [`use_quarto()`](https://iheid-library.github.io/iheiddown/reference/use_quarto.md).

- ...:

  Other fields from the dialog, which are not used.

## Value

The paths of the files that were copied, invisibly.
