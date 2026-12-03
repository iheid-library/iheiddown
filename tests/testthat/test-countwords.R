test_that("You can count on count_words()", {
  skip_on_os("linux")
  testthat::expect_equal(iheiddown::count_words(testthat::test_path("test.Rmd")), 241)
})

test_that("count_words() keeps prose on lines with inline code", {
  rmd <- tempfile(fileext = ".Rmd")
  writeLines(c("---",
               "title: Not counted",
               "---",
               "One two three `r 1 + 1` four five.",
               "Six seven.",
               "<!-- Not",
               "counted -->",
               "```{r}",
               "not_counted <- TRUE",
               "```",
               "Eight `{r} 2` nine."), rmd)
  expect_equal(count_words(rmd), 9)
})

test_that("count_words() counts a document with no front matter", {
  rmd <- tempfile(fileext = ".Rmd")
  writeLines(c("One two.", "", "Three."), rmd)
  expect_equal(count_words(rmd), 3)
})

test_that("count_words2() counts the words in a PDF", {
  skip_if_not_installed("pdftools")
  pdf_file <- tempfile(fileext = ".pdf")
  grDevices::pdf(pdf_file)
  graphics::plot.new()
  graphics::text(0.5, 0.5, "one two three four")
  grDevices::dev.off()
  expect_equal(count_words2(pdf_file), 4)
})

test_that("count_words2() gives a clear error if the PDF does not exist", {
  expect_error(count_words2(file.path(tempdir(), "missing.pdf")),
               "No PDF found")
})

test_that("count_words() asks for a file if no editor is open", {
  local_mocked_bindings(active_file = function(...) {
    cli::cli_abort("Please give {.arg file}, the path to the file.")
  })
  expect_error(count_words(), "Please give")
})

test_that("Words are split as documented", {
  expect_equal(count_tokens("Don't split e.g. 3.14 or a:b, but long-form is two."),
               11)
})
