# Graph 1: Decadal precipitation anomaly and temperature, 1956-2025

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")
library(patchwork)

# Read data
climate <- read_csv("data/clean/climate_annual.csv", show_col_types = FALSE)

# 1961-1990 normal
normal_years <- climate$year >= 1961 & climate$year <= 1990
normal_precip <- mean(climate$pr[normal_years])
normal_temp <- mean(climate$tas[normal_years])

# Decadal means
decades <- climate |>
  filter(year >= 1956, year <= 2025) |>
  mutate(start = 1956 + 10 * ((year - 1956) %/% 10),
         period = paste0(start, "–", substr(start + 9, 3, 4))) |>
  group_by(start, period) |>
  summarise(precip = mean(pr), temp = mean(tas), n_years = n(), .groups = "drop") |>
  mutate(diff_pct = 100 * (precip - normal_precip) / normal_precip,
         below_normal = precip < normal_precip,
         temp_diff = temp - normal_temp)

stopifnot(all(decades$n_years == 10))

decimal <- function(x, digits = 1) formatC(x, format = "f", digits = digits)
percent <- function(x) sub("-", "−", paste0(ifelse(x > 0, "+", ""), x, "%"))

# Top panel: precipitation anomaly
top <- ggplot(decades, aes(x = period, y = diff_pct, fill = below_normal)) +
  geom_hline(yintercept = 0, colour = "grey20") +
  geom_col(width = 0.7) +
  geom_text(aes(label = paste0(round(precip), " mm"),
                vjust = ifelse(diff_pct < 0, 1.4, -0.5)), size = 3.8) +
  annotate("text", x = 7.45, y = 1.2, hjust = 1, size = 3.6, colour = "grey20",
           label = paste0("0 = 1961–1990 normal (", round(normal_precip), " mm)")) +
  scale_fill_manual(values = c(`FALSE` = "#91bfdb", `TRUE` = "#fc8d59"),
                    labels = c(`FALSE` = "Above normal", `TRUE` = "Below normal"),
                    name = NULL) +
  scale_y_continuous(labels = percent, limits = c(-11, 8), breaks = seq(-10, 5, 5)) +
  labs(subtitle = "Precipitation: decadal mean annual total, difference from normal (%)",
       x = NULL, y = "Difference from normal (%)") +
  project_theme +
  theme(legend.position = "top", legend.justification = "left",
        axis.text.x = element_blank())

# Bottom panel: temperature
bottom <- ggplot(decades, aes(x = period, y = temp, group = 1)) +
  geom_hline(yintercept = normal_temp, linetype = "dashed", colour = "grey20") +
  geom_line(colour = "#d7301f", linewidth = 1) +
  geom_point(aes(fill = temp_diff), shape = 21, size = 4, colour = "grey20") +
  annotate("text", x = 7.45, y = normal_temp - 0.12, hjust = 1, size = 3.6, colour = "grey20",
           label = paste0("1961–1990 normal: ", decimal(normal_temp), " °C")) +
  geom_label(aes(label = paste0(decimal(temp), " °C"),
                 vjust = ifelse(temp < normal_temp, 1.8, -0.7)),
             size = 3.8, fill = "white", label.size = 0, label.padding = unit(0.1, "lines")) +
  scale_fill_gradient2(low = "#2c7bb6", mid = "#f7f7f7", high = "#7f0000", midpoint = 0,
                       guide = "none") +
  scale_y_continuous(labels = function(x) decimal(x), expand = expansion(mult = c(0.2, 0.25))) +
  labs(subtitle = "Temperature: decadal mean annual temperature (°C)",
       x = NULL, y = "Mean temperature (°C)") +
  project_theme

# Combine and save
g1 <- (top / bottom) +
  plot_layout(heights = c(1.15, 1)) +
  plot_annotation(
    title = "Decadal precipitation and temperature in Türkiye, 1956–2025",
    caption = "Data: ERA5 reanalysis (Copernicus/ECMWF) via the World Bank Climate Change Knowledge Portal. Area average over Türkiye.",
    theme = project_theme
  )

save_figure(g1, "fig1_decadal_precip_temp", width = 10, height = 8.5)
