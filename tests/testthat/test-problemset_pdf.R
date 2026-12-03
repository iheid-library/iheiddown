test_that("problemset_pdf() renders the problem set template", {
  skip_if_cannot_render(packages = c("gt", "kableExtra", "modelsummary"))
  files <- render_template("problemset", function(rmd) {
    problemset_pdf(rmd, quiet = TRUE)
  })
  pdf <- grep("_ProblemSet_.*\\.pdf$", files, value = TRUE)
  expect_length(pdf, 1)
  text <- pdf_text(pdf)
  if (!is.null(text)) expect_match(text, "Use of generative AI")
})
