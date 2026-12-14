# Data download: World Bank CCKP API (ERA5, CMIP6 SPEI-12) and province boundaries

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")

library(jsonlite)
library(dplyr)
library(tibble)
library(readr)

base_url <- "https://cckpapi.worldbank.org/cckp/v1/"

fetch <- function(endpoint, country = "TUR") {
  url <- paste0(base_url, endpoint, "/", country, "?_format=json")
  js <- fromJSON(url)
  x <- js$data[[country]]
  if (is.null(x) || length(x) == 0) stop("Empty response: ", endpoint)
  tibble(date = names(x),
         value = vapply(x, function(v) if (is.null(v)) NA_real_ else as.numeric(v), numeric(1)))
}

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)

# ---- 1. ERA5 observations ----
era5_endpoint <- function(var) {
  sprintf("era5-x0.25_timeseries_%s_timeseries_annual_1950-2025_mean_historical_era5_x0.25_mean", var)
}

era5_annual <- bind_rows(lapply(c("tas", "pr"), function(d) {
  fetch(era5_endpoint(d)) |>
    mutate(year = as.integer(substr(date, 1, 4)), variable = d) |>
    select(year, variable, value)
}))

write_csv(era5_annual, "data/raw/era5_annual.csv")

# ---- 2. CMIP6 SPEI-12 ----
statistics <- c("median", "p10", "p90")
scenarios <- c("ssp126", "ssp245", "ssp585")

spei_historical <- bind_rows(lapply(statistics, function(s) {
  endpoint <- sprintf("cmip6-x0.25_timeseries_spei12_timeseries_annual_1950-2014_%s_historical_ensemble_all_mean", s)
  tryCatch(fetch(endpoint) |> mutate(statistic = s, scenario = "historical"),
           error = function(e) { message("Skipped: ", endpoint); NULL })
}))

spei_future <- bind_rows(lapply(scenarios, function(sc) {
  bind_rows(lapply(statistics, function(s) {
    endpoint <- sprintf("cmip6-x0.25_timeseries_spei12_timeseries_annual_2015-2100_%s_%s_ensemble_all_mean", s, sc)
    fetch(endpoint) |> mutate(statistic = s, scenario = sc)
  }))
}))

spei12 <- bind_rows(spei_historical, spei_future) |>
  mutate(year = as.integer(substr(date, 1, 4))) |>
  select(year, scenario, statistic, value)

write_csv(spei12, "data/raw/spei12.csv")

# ---- 3. Grid files for the maps and province boundaries ----
dir.create("data/raw/grid", recursive = TRUE, showWarnings = FALSE)
s3 <- "https://wbg-cckp.s3.us-west-2.amazonaws.com/data/cmip6-x0.25/spei12/"
for (sc in c("ssp126", "ssp585")) {
  file <- sprintf("data/raw/grid/spei12_anomaly_%s_2080-2099.nc", sc)
  if (!file.exists(file)) {
    url <- sprintf("%sensemble-all-%s/anomaly-spei12-annual-mean_cmip6-x0.25_ensemble-all-%s_climatology_median_2080-2099.nc",
                   s3, sc, sc)
    download.file(url, file, mode = "wb", quiet = TRUE)
  }
}
if (!file.exists("data/raw/grid/tur_province_borders.geojson")) {
  meta <- fromJSON("https://www.geoboundaries.org/api/current/gbOpen/TUR/ADM1/")
  download.file(meta$gjDownloadURL, "data/raw/grid/tur_province_borders.geojson", mode = "wb", quiet = TRUE)
}
