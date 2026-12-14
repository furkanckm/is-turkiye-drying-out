# Graph 3: Drought change in 81 provinces, 2080-2099, low vs high emissions

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")
suppressPackageStartupMessages({ library(sf); library(terra) })

# Province boundaries and names
province_names <- read_csv("data/province_codes.csv", show_col_types = FALSE)
provinces <- st_read("data/raw/grid/tur_province_borders.geojson", quiet = TRUE) |>
  mutate(plate = as.integer(sub("TR-", "", shapeISO))) |>
  left_join(province_names, by = "plate") |>
  select(plate, province)

stopifnot(nrow(provinces) == 81, !anyNA(provinces$province))

# Area-weighted province mean from the grid
province_mean <- function(file) {
  r <- rast(file)[[1]]
  r <- crop(r, ext(25, 45.5, 35.5, 42.5))
  extract(r, vect(provinces), fun = mean, na.rm = TRUE, weights = TRUE)[, 2]
}

result <- provinces |>
  mutate(low = province_mean("data/raw/grid/spei12_anomaly_ssp126_2080-2099.nc"),
         high = province_mean("data/raw/grid/spei12_anomaly_ssp585_2080-2099.nc"))

result |> st_drop_geometry() |> mutate(across(c(low, high), ~ round(.x, 3))) |>
  arrange(high) |> write_csv("data/clean/province_spei_2080_2099.csv")

# Classify
map_data <- result |>
  select(province, low, high) |>
  pivot_longer(c(low, high), names_to = "scenario", values_to = "change") |>
  mutate(scenario = factor(scenario, levels = c("low", "high"),
                          labels = c(scenario_names[["ssp126"]], scenario_names[["ssp585"]])),
         class = cut(change, breaks = spei_breaks, labels = spei_labels, right = FALSE)) |>
  st_simplify(dTolerance = 1000)

# Plot
g3 <- ggplot(map_data) +
  geom_sf(aes(fill = class), colour = "grey55", linewidth = 0.15, show.legend = TRUE) +
  facet_wrap(~ scenario, ncol = 1) +
  scale_fill_manual(values = spei_colours, drop = FALSE, name = NULL) +
  coord_sf(datum = NA) +
  labs(title = "Drought in Türkiye's 81 provinces, 2080–2099",
       subtitle = "Change in SPEI-12 relative to 1995–2014 (province average, model median)",
       caption = "Data: CMIP6 multi-model ensemble, 0.25° grid, World Bank Climate Change Knowledge Portal. Province boundaries: geoBoundaries (OpenStreetMap).") +
  project_theme +
  theme(legend.position = "right", strip.text = element_text(face = "bold", size = 12))

save_figure(g3, "fig3_province_map", width = 10, height = 7.6)
