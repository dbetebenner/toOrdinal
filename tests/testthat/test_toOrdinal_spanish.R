context("Spanish tests")

test_that("toOrdinal correctly processes integers 1-10, 20 and 22 in Spanish", {
  expected <- c("1.er", "2.º", "3.er", "4.º", "5.º", "6.º", "7.º",
                "8.º", "9.º", "10.º", "20.º", "22.º")
  using_toOrdinal <- sapply(c(1:10, 20, 22), "toOrdinal", "SPANISH")

  expect_equal(
    expected, using_toOrdinal
  )
})
