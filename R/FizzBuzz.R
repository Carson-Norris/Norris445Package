library(tidyverse)
library(devtools)
library(roxygen2)
library(testthat)
library(usethis)

fizzbuzz <- function(n) {
  result <- NULL
  if (n <= 0 || is.infinite(n)) {
    stop("n must be a positive, finite number")
  }
  result <- character(n)
  for (i in 1:n) {
    if ((i %% 3 == 0) & (i %% 5 == 0)) {
      result[i] <- "Fizz-Buzz"
    } else if (i %% 3 == 0) {
      result[i] <- "Fizz"
    } else if (i %% 5 == 0) {
      result[i] <- "Buzz"
    } else {
      result[i] <- as.character(i)
    }
  }
  return(result)
}

usethis::use_testthat()

test_that("output length equals n", {
  expect_length(fizzbuzz(15), 15)
})

test_that("fizzbuzz throws an error for invalid n", {
  expect_error(fizzbuzz(0))
  expect_error(fizzbuzz(-1))
  expect_error(fizzbuzz(Inf))
  expect_error(fizzbuzz(-Inf))
})
