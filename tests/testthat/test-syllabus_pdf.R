test_that("syllabus_pdf() renders the syllabus template", {
  skip_if_cannot_render()
  files <- render_template("syllabus", function(rmd) {
    syllabus_pdf(rmd, quiet = TRUE)
  })
  pdf <- grep("MINT001_Syllabus_.*\\.pdf$", files, value = TRUE)
  expect_length(pdf, 1)
  text <- pdf_text(pdf)
  if (!is.null(text)) {
    expect_match(text, "Use of generative AI in this course")
    expect_match(text, "Darwin")
  }
})
