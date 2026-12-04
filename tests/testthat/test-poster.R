for (template in c("iheiddown_poster", "iheiddown_betterland",
                   "iheiddown_betterport")) {
  test_that(paste(template, "renders its template"), {
    skip_if_cannot_render(latex = FALSE, packages = "pagedown")
    files <- render_template(template, function(rmd) {
      rmarkdown::render(rmd, quiet = TRUE)
    })
    html <- grep("draft\\.html$", files, value = TRUE)
    expect_length(html, 1)
    expect_match(paste(readLines(html, warn = FALSE), collapse = "\n"),
                 "Use of generative AI")
  })
}
