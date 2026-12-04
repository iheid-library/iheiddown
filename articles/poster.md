# Posters

> **Quarto.** This article describes the R Markdown templates, which
> make HTML posters to print to PDF.
> [iheiddown](https://github.com/iheid-library/iheiddown) also has a
> Quarto template that makes a PDF poster directly, in the same three
> layouts. Start it with `use_quarto("poster")`, and see the [Quarto
> templates](https://iheid-library.github.io/iheiddown/articles/quarto.md)
> article.

While [iheiddown](https://github.com/iheid-library/iheiddown)’s main aim
is to assist students in writing their thesis, it can also be used for
showcasing projects or papers at conferences with its poster template.
This short article will walk you through the process of using the
IHEID-themed poster templates.

## Installation

The installation process is the same than for the thesis template.
You’ll need the following software:

1.  Install [R](https://cran.r-project.org) and
    [R-Studio](https://posit.co/)
2.  Install a LATEX distribution:
    - [For MacOS](https://www.tug.org/mactex/)
    - [For Windows](https://miktex.org/)
    - [For Linux](https://www.tug.org/texlive/)
3.  Install [iheiddown](https://github.com/iheid-library/iheiddown) by
    typing the following command `install.packages("iheiddown")` in the
    R-Studio console.

Note: typing `remotes::install_github("iheid-library/iheiddown")` will
provide you with the latest version from GitHub.

## Create your first poster

Creating your first poster is easy! Before we begin, we have to create a
new R project by clicking on the file tab in the top of the RStudio
window and following the instructions of the prompt that appears. Now
that we have created an R project for our presentation, we can open a
new R-Markdown file. To do this click on the “plus file” logo in the top
left corner and then on “R-Markdown”.

![Step 1: Open a project](images/poster/0-Open_Project.png)

Step 1: Open a project

After you have done this, a little pop-up helper will appear. The first
thing we will do is to select the
[iheiddown](https://github.com/iheid-library/iheiddown) template for our
presentation. To do so, click on the “From Template” option on the left
and select one of the “Poster {iheiddown}” templates. Now give your
poster a name and click on “OK”.

![Step 2: Select a template](images/poster/select_template.png)

Step 2: Select a template

Congrats! You just created your first poster! Let’s render it to see
what it looks like out of the box. This is done by simply clicking the
“knit button” while viewing the `Poster.Rmd` pane. Et voilà! You have
now successfully generated your first poster with R.

Take a moment to read through the generated poster to get acquainted
with the `{R-markdown}` syntax and to get a feel of the possibilities of
the [iheiddown](https://github.com/iheid-library/iheiddown) theme.

## Edit your poster

This section will focus on giving you an overview of the workflow of
designing your conference posters in R
with[iheiddown](https://github.com/iheid-library/iheiddown).

### Three flavors of posters to choose from:

The three flavors
[iheiddown](https://github.com/iheid-library/iheiddown) incorporates are
“re-themed” versions of the excellent
[`{posterdown}`](https://github.com/brentthorne/posterdown) package.
They include:

- A classic poster (landscape)
  - Simple and classic poster layout.
- A “betterposter” (landscape)
  - Inspired by Mike Morrison’s template allowing you to highlight the
    central message of your poster in a landscape format.
- A “betterposter” (portrait)
  - Inspired by Mike Morrison’s template allowing you to highlight the
    central message of your poster in a portrait format.

Here is the thread that started the
[`#betterposter`](https://x.com/mikemorrison/status/1110191245035479041?s=20&t=s3laifia16m89VYH_EMEqA)
style. Choose the one that fits your needs and read on to discover how
to edit it!

### Set YAML options

The general options are set in the YAML header. You can define the
metadata of the document such as the name of the authors, the
institution they are a part of , and the title of your poster there.

You can also set bibliographic options such as the `.bib` file you want
to draw your references from (`packages.bib` by default) and the style
of the bibliographic entries by altering the `.csl` file. Note that
packages that were used in the code chunks of your problem set have
their citation information automatically written to a second `.bib` file
called `packages.bib`. That way you easily give appropriate credit to
the work of the creators of the packages you use.

That’s it! You’re now all set to focus on the content of your poster.
Again, please take a moment to read through the template once it is
generated as it serves as much as a tutorial than this vignette.

### Printing your posters

Printing your posters can be done by opening the generated HTML file in
any modern browser and select the “print to PDF” functionality they
incorporate.
