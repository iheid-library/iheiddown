test_that("yaml_field() reads a field and makes it safe for a file name", {
  rmd <- tempfile(fileext = ".Rmd")
  writeLines(c("---",
               "lastnames: \"van der Berg\"",
               "code: MINT001",
               "chapter: 2",
               "---",
               "Text."), rmd)
  expect_equal(yaml_field(rmd, "lastnames"), "van_der_Berg")
  expect_equal(yaml_field(rmd, "code"), "MINT001")
  expect_equal(yaml_field(rmd, "chapter"), "2")
  expect_error(yaml_field(rmd, "author"), "has no `author:` field")
})

test_that("yaml_field() reads the template headers", {
  thesis <- system.file("rmarkdown", "templates", "thesis", "skeleton",
                        package = "iheiddown")
  syllabus <- system.file("rmarkdown", "templates", "syllabus", "skeleton",
                          package = "iheiddown")
  expect_equal(yaml_field(file.path(thesis, "skeleton.Rmd"), "lastnames"),
               "Name")
  expect_equal(yaml_field(file.path(thesis, "01-introduction.Rmd"), "chapter"),
               "1")
  expect_true(isTRUE(rmarkdown::yaml_front_matter(
    file.path(thesis, "01-introduction.Rmd"))$in_context))
  expect_equal(yaml_field(file.path(syllabus, "skeleton.Rmd"), "code"),
               "MINT001")
})
