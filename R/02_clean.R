# Data cleaning: annual climate table and wide SPEI-12 table

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(readr)
})

dir.create("data/clean", recursive = TRUE, showWarnings = FALSE)

# ---- 1. Temperature and precipitation ----
era5 <- read_csv("data/raw/era5_annual.csv", show_col_types = FALSE)

climate <- era5 |>
  pivot_wider(names_from = variable, values_from = value) |>
  arrange(year) |>
  mutate(across(-year, ~ round(.x, 3)))

write_csv(climate, "data/clean/climate_annual.csv")

# ---- 2. SPEI-12 ----
spei <- read_csv("data/raw/spei12.csv", show_col_types = FALSE) |>
  pivot_wider(names_from = statistic, values_from = value)

historical <- filter(spei, scenario == "historical")
scenarios <- c("ssp126", "ssp245", "ssp585")

spei_wide <- bind_rows(lapply(scenarios, function(sc) {
  bind_rows(
    mutate(historical, scenario = sc, period = "historical"),
    filter(spei, scenario == sc) |> mutate(period = "projection")
  )
})) |>
  arrange(scenario, year) |>
  select(year, scenario, period, median, p10, p90)

write_csv(spei_wide, "data/clean/spei12_wide.csv")
