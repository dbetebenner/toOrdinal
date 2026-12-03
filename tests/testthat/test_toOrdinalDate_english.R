context("English date tests")

test_that("toOrdinalDate correctly converts dates", {
  test_date <- "October 9th, 2017"
  using_toOrdinalDate <- toOrdinalDate("2017-10-09")

  expect_equal(
    test_date, using_toOrdinalDate
  )
})

test_that("toOrdinalDate uses today's date when none is given", {
  today <- toOrdinalDate(as.character(Sys.Date()))
  using_toOrdinalDate <- toOrdinalDate()

  expect_type(using_toOrdinalDate, "character")
  expect_length(using_toOrdinalDate, 1)
  expect_equal(
    today, using_toOrdinalDate
  )
})
