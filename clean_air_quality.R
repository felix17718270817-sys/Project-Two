# Clean one year of RDU air-quality data.
# csv_path: Path to the annual CSV file.
# o3_unit: Unit for returned ozone concentrations, either "ppm" or "ppb".
# Returns a tibble with one row per observed date and columns date, co, pm25, o3.
clean_air_quality <- function(csv_path, o3_unit = c("ppm", "ppb")) {
  o3_unit <- match.arg(o3_unit)

  concentration_columns <- c(
    co = "Daily Max 8-hour CO Concentration",
    pm25 = "Daily Mean PM2.5 Concentration",
    o3 = "Daily Max 8-hour Ozone Concentration"
  )
  raw <- read.csv(
    csv_path,
    check.names = FALSE,
    na.strings = c("", "NA"),
    colClasses = c(Date = "character", stats::setNames(
      rep("numeric", length(concentration_columns)), concentration_columns
    ))
  )

  # Remove full duplicate records before changing any measurement values.
  daily <- raw |>
    dplyr::distinct() |>
    dplyr::select(date = Date, dplyr::all_of(concentration_columns)) |>
    dplyr::mutate(date = as.Date(date, format = "%m/%d/%Y"))

  if (anyNA(daily$date)) {
    stop("Could not parse every date in ", csv_path, call. = FALSE)
  }

  # Correct negative readings before computing daily means. Keep missing values.
  pollutants <- names(concentration_columns)
  for (pollutant in pollutants) {
    daily[[pollutant]] <- pmax(daily[[pollutant]], 0)
  }

  daily <- daily |>
    dplyr::group_by(date) |>
    dplyr::summarise(
      dplyr::across(dplyr::all_of(pollutants), function(x) {
        if (all(is.na(x))) {
          return(NA_real_)
        }
        mean(x, na.rm = TRUE)
      }),
      .groups = "drop"
    ) |>
    dplyr::arrange(date)

  if (o3_unit == "ppb") {
    daily$o3 <- daily$o3 * 1000
  }

  daily
}
