# Graph 5: Five most and three least affected provinces, low vs high emissions

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")

# Ranked by the change under high emissions
provinces <- read_csv("data/clean/province_spei_2080_2099.csv", show_col_types = FALSE) |> arrange(high)
stopifnot(nrow(provinces) == 81)

selected <- bind_rows(mutate(head(provinces, 5), group = "Most affected"),
                      mutate(tail(provinces, 3), group = "Least affected")) |>
  mutate(province = factor(province, levels = rev(province)), group = factor(group, levels = unique(group)))

signed <- function(x) sub("-", "−", formatC(x, format = "f", digits = 1))
low_high <- c(Low = scenario_colours[["Low emissions (SSP1-2.6)"]], High = scenario_colours[["High emissions (SSP5-8.5)"]])

points <- selected |>
  pivot_longer(c(low, high), names_to = "scenario", values_to = "change") |>
  mutate(scenario = factor(scenario, levels = c("low", "high"), labels = c("Low", "High")))

g5 <- ggplot(points, aes(change, province)) +
  geom_segment(data = selected, aes(x = low, xend = high, y = province, yend = province),
               colour = "grey70", linewidth = 1.6) +
  geom_point(aes(colour = scenario), size = 4) +
  geom_text(aes(label = signed(change), colour = scenario, hjust = ifelse(scenario == "Low", 1.5, -0.5)),
            size = 3.8, show.legend = FALSE) +
  facet_grid(group ~ ., scales = "free_y", space = "free_y") +
  scale_colour_manual(values = low_high, name = "Emissions") +
  scale_x_reverse(limits = c(0, -2.8), breaks = seq(0, -2.5, -0.5), labels = signed) +
  labs(title = "Most and least affected provinces, 2080–2099",
       subtitle = "Change in SPEI-12 relative to 1995–2014, ranked by high emissions (further right = drier)",
       x = NULL, y = NULL,
       caption = "Data: CMIP6 multi-model ensemble, 0.25° grid, World Bank Climate Change Knowledge Portal. Province boundaries: geoBoundaries (OpenStreetMap).") +
  project_theme +
  theme(strip.text.y = element_text(face = "bold"), panel.grid.major.y = element_blank())

save_figure(g5, "fig5_provinces", width = 10, height = 5)
