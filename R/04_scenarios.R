# Graph 2: Türkiye's drought index (SPEI-12), 1950-2100, three scenarios

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")
library(zoo)

# Read data
spei <- read_csv("data/clean/spei12_wide.csv", show_col_types = FALSE) |>
  filter(scenario %in% c("ssp126", "ssp245", "ssp585"), !is.na(median))

# 5-year moving average (history + scenario as one series)
smooth5 <- function(x) rollapply(x, width = 5, FUN = mean, align = "center", partial = TRUE)

spei <- spei |>
  arrange(scenario, year) |>
  group_by(scenario) |>
  mutate(across(c(median, p10, p90), smooth5)) |>
  ungroup()

# History and future
historical_name <- "Historical (model runs, 1950–2014)"
historical <- spei |> filter(period == "historical", scenario == "ssp126") |> mutate(series = historical_name)
future <- spei |>
  filter(period == "projection" | year == 2014) |>
  mutate(series = scenario_names[scenario])
with_band <- future |> filter(scenario %in% c("ssp126", "ssp585"))

series_order <- c(historical_name, scenario_names)
series_colours <- c("grey30", scenario_colours)
names(series_colours) <- series_order

# Plot
g2 <- ggplot() +
  geom_ribbon(data = historical, aes(x = year, ymin = p10, ymax = p90), fill = "grey85", alpha = 0.6) +
  geom_ribbon(data = with_band, aes(x = year, ymin = p10, ymax = p90, fill = series), alpha = 0.10) +
  geom_line(data = historical, aes(x = year, y = median, colour = series), linewidth = 0.8) +
  geom_line(data = future, aes(x = year, y = median, colour = series), linewidth = 1) +
  geom_hline(yintercept = c(-1, -2), linetype = "dotted", colour = "grey30") +
  annotate("label", x = 1951, y = c(-1, -2), hjust = 0, size = 3.2, colour = "grey20",
           label.size = 0, fill = "white",
           label = c("moderate drought threshold (−1)", "extreme drought threshold (−2)")) +
  geom_vline(xintercept = 2026, colour = "grey40") +
  annotate("text", x = 2027, y = 1.0, hjust = 0, size = 3.3, colour = "grey20", label = "today (2026)") +
  scale_colour_manual(values = series_colours, breaks = series_order, name = NULL) +
  scale_fill_manual(values = series_colours, name = NULL) +
  scale_x_continuous(breaks = seq(1950, 2100, 25)) +
  labs(title = "Türkiye's drought index, 1950–2100",
       subtitle = "Line: model median (5-year average) · Shading: range covering 80% of models\n0 = normal, negative values = drought",
       x = NULL, y = "SPEI-12",
       caption = "Data: CMIP6 multi-model ensemble, World Bank Climate Change Knowledge Portal. Area average over Türkiye.\n1950–2014: historical model runs; from 2015: emission scenarios.") +
  project_theme +
  guides(fill = "none", colour = guide_legend(nrow = 2, byrow = TRUE))

save_figure(g2, "fig2_spei_scenarios")
