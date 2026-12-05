library(tidyverse)
library(devtools)
library(roxygen2)
library(testthat)
library(usethis)

Flagstaff.Weather <- read.csv('data-raw/Pulliam_Airport_Weather_Station.csv') %>%
  select(STATION, NAME, DATE, PRCP, SNOW, TMAX, TMIN) %>%
  mutate(DATE = ymd(DATE)) %>%
  filter(DATE >= as.Date("2015-01-01") & DATE <= as.Date("2019-12-31"))

usethis::use_data(Flagstaff.Weather, overwrite = TRUE)
