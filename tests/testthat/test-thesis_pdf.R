test_that("thesis_pdf() and chapter_pdf() render the thesis template", {
  skip_if_cannot_render(packages = "dplyr")
  files <- render_template("thesis", function(rmd) {
    file.rename(rmd, "index.Rmd")
    thesis_pdf("index.Rmd", quiet = TRUE)
    chapter_pdf("01-introduction.Rmd", quiet = TRUE)
  })
  thesis <- grep("versions/Thesis_.*\\.pdf$", files, value = TRUE)
  chapter <- grep("versions/.*_Chapter_1_.*\\.pdf$", files, value = TRUE)
  expect_length(thesis, 1)
  expect_length(chapter, 1)
  text <- pdf_text(thesis)
  if (!is.null(text)) expect_match(text, "Use of generative AI")
})
