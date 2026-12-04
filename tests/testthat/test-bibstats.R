syllabus_dir <- function() {
  system.file("rmarkdown", "templates", "syllabus", "skeleton",
              package = "iheiddown")
}

# A gender lookup that does not use the network
fake_gender <- function(names, ...) {
  data.frame(name = names,
             gender = ifelse(names %in% c("Christine"), "female", "male"))
}

test_that("Bibstats works properly", {
  skip_if_not_installed("bib2df")
  skip_if_not_installed("gender")
  bib <- file.path(syllabus_dir(), "references.bib")
  rmd <- file.path(syllabus_dir(), "skeleton.Rmd")
  local_mocked_bindings(gender = fake_gender, .package = "gender")
  expect_equal(percent_female(bib_file = bib, rmd_file = rmd, by = "author"),
               "25% female authors")
  expect_equal(percent_female(bib_file = bib, rmd_file = rmd,
                              by = "publication"),
               "33% female authors")
  expect_equal(mean_year(bib_file = bib, rmd_file = rmd),
               "Average date of publication: 1963")
  expect_equal(total_pages(bib_file = bib, rmd_file = rmd),
               "Total number of pages: 7")
  expect_equal(mean_pages(bib_file = bib, rmd_file = rmd),
               "Average number of pages: 7")
})

test_that("percent_female() gives a warning and not an error if the lookup fails", {
  skip_if_not_installed("bib2df")
  skip_if_not_installed("gender")
  bib <- file.path(syllabus_dir(), "references.bib")
  rmd <- file.path(syllabus_dir(), "skeleton.Rmd")
  local_mocked_bindings(gender = function(...) stop("HTTP 429"),
                        .package = "gender")
  expect_warning(res <- percent_female(bib_file = bib, rmd_file = rmd),
                 "rate limit")
  expect_null(res)
})

test_that("percent_female() lets messages from the lookup pass", {
  skip_if_not_installed("bib2df")
  skip_if_not_installed("gender")
  bib <- file.path(syllabus_dir(), "references.bib")
  rmd <- file.path(syllabus_dir(), "skeleton.Rmd")
  local_mocked_bindings(gender = function(names, ...) {
    message("Looking up names")
    fake_gender(names)
  }, .package = "gender")
  expect_message(res <- percent_female(bib_file = bib, rmd_file = rmd),
                 "Looking up names")
  expect_equal(res, "25% female authors")
})

test_that("get_used_bib() finds citation keys and not email addresses", {
  rmd <- tempfile(fileext = ".Rmd")
  writeLines(c("---",
               "title: x",
               "email: me@example.com",
               "---",
               "As @smith2020 says, [@jones:2019, p. 3; @lee_2021] agree.",
               "- @Darwin1859.",
               "<!-- @hidden2000 -->",
               "```{r}",
               "x <- '@chunk2001'",
               "```",
               "Email me at a@b.ch."), rmd)
  expect_setequal(get_used_bib(rmd),
                  c("smith2020", "jones:2019", "lee_2021", "Darwin1859"))
})

test_that("find_bib() finds a .bib file or gives a clear error", {
  dir <- tempfile("bibdir")
  dir.create(dir)
  expect_error(find_bib(dir), "file found in")
  writeLines("", file.path(dir, "notbib.txt"))
  expect_error(find_bib(dir), "file found in")
  writeLines("", file.path(dir, "refs.bib"))
  expect_message(found <- find_bib(dir), "refs.bib")
  expect_equal(found, file.path(dir, "refs.bib"))
})

test_that("Bibstats use all entries if no file is given and no editor is open", {
  skip_if_not_installed("bib2df")
  local_mocked_bindings(active_file = function(...) NULL)
  bib <- file.path(syllabus_dir(), "references.bib")
  expect_match(mean_year(bib_file = bib), "^Average date of publication: ")
})
