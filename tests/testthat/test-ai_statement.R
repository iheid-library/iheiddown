# Runs the Lua filter on a Markdown document and returns plain text
run_filter <- function(yaml, body = "Body.", to = "plain", args = NULL) {
  input <- tempfile(fileext = ".md")
  output <- tempfile(fileext = ".txt")
  writeLines(c("---", yaml, "---", "", body), input)
  rmarkdown::pandoc_convert(input, to = to, output = output,
                            options = c("--lua-filter", ai_statement_filter(),
                                        "--wrap=none", args))
  readLines(output, warn = FALSE)
}

specs <- list(
  none = list(yaml = "ai-statement: false", spec = FALSE),
  none_text = list(yaml = "ai-statement: none", spec = "none"),
  text = list(yaml = "ai-statement: \"I used DeepL.\"", spec = "I used DeepL."),
  one_tool = list(yaml = c("ai-statement:", "  tools: ChatGPT"),
                  spec = list(tools = "ChatGPT")),
  tools_uses = list(yaml = c("ai-statement:",
                             "  tools: [Claude (Anthropic), DeepL, Grammarly]",
                             "  uses: [checking grammar, translating sources]"),
                    spec = list(tools = c("Claude (Anthropic)", "DeepL",
                                          "Grammarly"),
                                uses = c("checking grammar",
                                         "translating sources")))
)

test_that("ai_statement() makes the expected text", {
  expect_equal(ai_statement(FALSE), paste("No generative AI tools were used",
                                          "in the preparation of this document."))
  expect_equal(ai_statement(NULL), "")
  expect_match(ai_statement(specs$tools_uses$spec),
               paste("^The author used Claude \\(Anthropic\\), DeepL and",
                     "Grammarly for checking grammar and translating sources\\."))
  expect_equal(ai_statement(list(text = "Own text.", tools = "X")), "Own text.")
})

test_that("The Lua filter and ai_statement() make the same text", {
  skip_if_not(rmarkdown::pandoc_available("2.17"))
  for (case in specs) {
    out <- run_filter(case$yaml)
    expect_true(ai_statement(case$spec) %in% out,
                info = paste(case$yaml, collapse = " "))
    expect_true("Use of generative AI" %in% out)
  }
})

test_that("The Lua filter does nothing without an ai-statement field", {
  skip_if_not(rmarkdown::pandoc_available("2.17"))
  expect_equal(run_filter("title: x"), "Body.")
})

test_that("The Lua filter uses the place that the document gives", {
  skip_if_not(rmarkdown::pandoc_available("2.17"))
  out <- run_filter("ai-statement: false",
                    body = c("Before.", "", "::: {#ai-statement}", ":::", "",
                             "After."))
  expect_lt(which(out == "Before."), which(out == "Use of generative AI"))
  expect_lt(which(out == "Use of generative AI"), which(out == "After."))
  out <- run_filter("ai-statement: false",
                    body = c("Before.", "", "::: {#refs}", "References.",
                             ":::"))
  expect_lt(which(out == "Use of generative AI"), which(out == "References."))
  out <- run_filter("ai-statement: false",
                    body = c("Text.", "", "# References", "", "::: {#refs}",
                             "Refs.", ":::"))
  expect_lt(which(out == "Use of generative AI"), which(out == "References"))
  out <- run_filter("ai-statement: false",
                    body = c("Text.", "", "# References", "", "    code"))
  expect_lt(which(out == "Use of generative AI"), which(out == "References"))
  out <- run_filter("ai-statement: false",
                    body = c("# Results", "", "Text."))
  expect_gt(which(out == "Use of generative AI"), which(out == "Text."))
})

test_that("The Lua filter can give the statement to the template", {
  skip_if_not(rmarkdown::pandoc_available("2.17"))
  template <- tempfile(fileext = ".tex")
  writeLines(c("TITLE: $ai-statement-title$", "TEXT: $ai-statement-text$",
               "$body$"), template)
  out <- run_filter(c("ai-statement:", "  tools: ChatGPT",
                      "  title: AI declaration"),
                    to = "latex",
                    args = c("--standalone", "--template", template,
                             "--metadata", "ai-statement-placement=meta"))
  expect_true("TITLE: AI declaration" %in% out)
  expect_match(out[startsWith(out, "TEXT:")], "The author used ChatGPT")
  expect_false(any(grepl("section", out)))
})

test_that("All templates have an ai-statement field", {
  templates <- list.dirs(system.file("rmarkdown", "templates",
                                     package = "iheiddown"), recursive = FALSE)
  skeletons <- file.path(templates, "skeleton", "skeleton.Rmd")
  skeletons <- skeletons[file.exists(skeletons)]
  expect_gt(length(skeletons), 0)
  for (skeleton in skeletons) {
    yaml <- rmarkdown::yaml_front_matter(skeleton)
    expect_false(is.null(yaml[["ai-statement"]]), info = skeleton)
  }
})
