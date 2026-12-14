# Shared theme: colours, fonts, saving

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
  library(tidyr)
})

# Graded drought palette
spei_breaks <- c(-Inf, -2, -1.5, -1, -0.5, 0.5, 1, Inf)
spei_labels <- c("Extremely dry (< −2)", "Severely dry (−2 to −1.5)", "Moderately dry (−1.5 to −1)",
                    "Mildly dry (−1 to −0.5)", "No clear change (−0.5 to +0.5)",
                    "Slightly wetter (+0.5 to +1)", "Clearly wetter (> +1)")
spei_colours <- c("#a80f14", "#ee5a36", "#fca566", "#fee08b", "#f7f7f7", "#91bfdb", "#2c7bb6")
names(spei_colours) <- spei_labels

# Scenario colours
scenario_names <- c(ssp126 = "Low emissions (SSP1-2.6)",
                    ssp245 = "Medium emissions (SSP2-4.5)",
                    ssp585 = "High emissions (SSP5-8.5)")
scenario_colours <- c("#2c7bb6", "#fdae61", "#7f0000")
names(scenario_colours) <- scenario_names

project_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(colour = "grey30"),
    plot.caption = element_text(colour = "grey45", size = 9, hjust = 0),
    panel.grid.minor = element_blank(),
    legend.position = "bottom"
  )

# Save as PDF + 300 dpi PNG
save_figure <- function(plot, name, width = 10, height = 6) {
  dir.create("output", showWarnings = FALSE)
  ggsave(file.path("output", paste0(name, ".pdf")), plot, width = width, height = height, device = cairo_pdf, bg = "white")
  ggsave(file.path("output", paste0(name, ".png")), plot, width = width, height = height, dpi = 300, bg = "white")
  print(plot)
  invisible(plot)
}
