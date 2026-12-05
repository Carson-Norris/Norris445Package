#' Daily Weather reports from Pulliam Airport in Flagstaff, Arizona.
#'
#' Data provided by NOAA from a weather station located at the Pulliam Airport in Flagstaff, AZ.
#' Data set contains observations on precipitation, snowfall, max temperature, and min temperature.
#' Data is filtered to include only observations from 2015-01-01 to 2019-12-31.
#'
#' @format A data frame with 1719 observations with 7 columns.
#' \describe{
#'    \item{STATION}{The ID number of the weather station used to collect the data.}
#'    \item{NAME}{The location name of the weather station.}
#'    \item{DATE}{Date the obervations were recorded by the weather station.}
#'    \item{PRCP}{Inches of liquid precipitation recorded on that day by the weather station.}
#'    \item{SNOW}{Inches of snow recorded on that day by the weather station.}
#'    \item{TMAX}{Maximum temperature in F recorded on that day by the weather station.}
#'    \item{TMIN}{Minimum temperature in F recorded on that day by the weather station.}
#' }
"Flagstaff.Weather"

