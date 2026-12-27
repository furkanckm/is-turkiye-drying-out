# Graph 4: Temperature stripes, one per year, 1950-2025

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")

climate <- read_csv("data/clean/climate_annual.csv", show_col_types = FALSE)
normal_temp <- mean(climate$tas[climate$year >= 1961 & climate$year <= 1990])
climate <- mutate(climate, diff = tas - normal_temp)

g4 <- ggplot(climate, aes(year, 1, fill = diff)) +
  geom_tile(width = 1.02) +
  scale_fill_gradientn(colours = c("#0b3c6f", "#3f8fc4", "#a9d0e6", "#f7f3ec", "#f6b394", "#d8432f", "#6d0010"),
                       limits = c(-2.6, 2.6), name = "Difference from normal (°C)") +
  scale_x_continuous(breaks = c(seq(1950, 2010, 10), 2025), expand = c(0, 0)) +
  scale_y_continuous(expand = c(0, 0)) +
  labs(title = "Every year since 1950, compared with the 1961–1990 normal",
       subtitle = paste0("One stripe per year · Normal: ", formatC(normal_temp, format = "f", digits = 1), " °C"),
       x = NULL, y = NULL,
       caption = "Data: ERA5 reanalysis (Copernicus/ECMWF) via the World Bank Climate Change Knowledge Portal. Area average over Türkiye.") +
  project_theme +
  theme(axis.text.y = element_blank(), panel.grid = element_blank(), legend.key.width = unit(1.6, "cm"),
        plot.margin = margin(6, 18, 6, 18))

save_figure(g4, "fig4_temperature_stripes", width = 10, height = 4)
