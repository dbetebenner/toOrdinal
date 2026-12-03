context("Turkish tests")

test_that("toOrdinal correctly processes ordinal numbers in Turkish", {
  expect_equal(sapply(c(1, 2, 10, 111), "toOrdinal", "TURKISH"), c("1.", "2.", "10.", "111."))
})

test_that("toOrdinal correctly processes ordinal words in Turkish", {
  numbers <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
               11, 12, 14, 20, 21, 30, 40, 50, 60, 70,
               80, 90, 99, 100, 101, 111, 150, 999)
  ordinal_words <- c(
    "birinci", "ikinci", "üçüncü", "dördüncü", "beşinci",
    "altıncı", "yedinci", "sekizinci", "dokuzuncu", "onuncu",
    "on birinci", "on ikinci", "on dördüncü", "yirminci", "yirmi birinci",
    "otuzuncu", "kırkıncı", "ellinci", "altmışıncı", "yetmişinci",
    "sekseninci", "doksanıncı", "doksan dokuzuncu", "yüzüncü", "yüz birinci",
    "yüz on birinci", "yüz ellinci", "dokuz yüz doksan dokuzuncu")
  using_toOrdinal <- sapply(numbers, "toOrdinal", "TURKISH", "ordinal_word")

  expect_equal(
    ordinal_words, using_toOrdinal
  )
})

test_that("toOrdinal stops clearly outside the Turkish ordinal words it supports", {
  expect_error(toOrdinal(0, "TURKISH", "ordinal_word"), "start at 1")
  expect_error(toOrdinal(1000, "TURKISH", "ordinal_word"), "Numbers above 999 are not currently supported.")
})
