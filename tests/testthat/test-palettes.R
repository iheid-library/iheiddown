test_that("palettes work", {
  expect_equal(unname(iheid_palette("IHEID")[1]), "#E2001A")
  expect_equal(unname(iheid_palette("IHEID")[2]), "#333333")
  expect_equal(unname(iheid_palette("IHEID")[3]), "#808080")
  expect_equal(unname(iheid_palette("Centres")[3]), "#8ABC8E")
  expect_equal(unname(iheid_palette("SDGs")[3]), "#4C9F38")
})
