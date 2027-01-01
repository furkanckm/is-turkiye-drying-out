# Poster figures: the same data as figures 1-5, drawn in the poster's colours and fonts

if (basename(getwd()) == "R" && file.exists("../R/00_theme.R")) setwd("..")
source("R/00_theme.R")
suppressPackageStartupMessages({ library(zoo); library(sf); library(showtext) })

font_add("fira", "poster/fonts/FiraSans-Regular.ttf", bold = "poster/fonts/FiraSans-SemiBold.ttf")
showtext_auto()
showtext_opts(dpi = 100)

ink <- "#2b1712"; cream <- "#f6e9cf"
layer <- c(title = "#4a2a1b", climate = "#f4e6c6", scenarios = "#e9c792", provinces = "#2b1712")
pt <- function(x) x / .pt
signed <- function(x) sub("-", "−", formatC(x, format = "f", digits = 1))

# Transparent PDF for the poster, PNG on its soil layer for viewing
save_poster <- function(plot, name, width, height, background = "white") {
  path <- file.path("poster/figures", name)
  ggsave(paste0(path, ".pdf"), plot, width = width, height = height, units = "mm", device = cairo_pdf, bg = "transparent")
  ggsave(paste0(path, ".png"), plot, width = width, height = height, units = "mm", dpi = 100, bg = background)
}

poster_theme <- function(size) theme_minimal(base_family = "fira", base_size = size) +
  theme(text = element_text(colour = ink), axis.text = element_text(colour = ink, size = size),
        panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
        panel.grid.major.y = element_line(colour = adjustcolor(ink, .18), linewidth = .6),
        plot.margin = margin(4, 4, 4, 4, "mm"))

# ---- Climate: stripes, precipitation, temperature ----
climate <- read_csv("data/clean/climate_annual.csv", show_col_types = FALSE)
normal <- climate |> filter(year >= 1961, year <= 1990) |> summarise(pr = mean(pr), tas = mean(tas))

stripes <- ggplot(climate, aes(year, 1, fill = tas - normal$tas)) +
  geom_tile(width = 1.03) +
  scale_fill_gradientn(colours = c("#0b3c6f", "#3f8fc4", "#a9d0e6", "#f7f3ec", "#f6b394", "#d8432f", "#6d0010"),
                       limits = c(-2.6, 2.6), guide = "none") +
  scale_x_continuous(expand = c(0, 0)) + scale_y_continuous(expand = c(0, 0)) +
  theme_void() + theme(plot.margin = margin(0, 0, 0, 0))
save_poster(stripes, "stripes", 594, 135)

decades <- climate |> filter(year >= 1956) |>
  mutate(start = 1956 + 10 * ((year - 1956) %/% 10), decade = paste0(start, "–", substr(start + 9, 3, 4))) |>
  group_by(decade) |> summarise(pr = mean(pr), tas = mean(tas)) |>
  mutate(diff = 100 * (pr / normal$pr - 1), below = diff < 0, cool = tas < normal$tas)

precipitation <- ggplot(decades, aes(decade, diff, fill = below)) +
  geom_col(width = .74) + geom_hline(yintercept = 0, colour = ink, linewidth = 1) +
  geom_text(aes(label = round(pr), vjust = ifelse(below, 1.35, -.4)), family = "fira", fontface = "bold", size = pt(21.5), colour = ink) +
  scale_fill_manual(values = c("#2f7fa8", "#cf6233"), guide = "none") +
  scale_y_continuous(limits = c(-10.5, 7), breaks = c(-10, -5, 0, 5), labels = c("−10%", "−5%", "0", "+5%")) +
  labs(x = NULL, y = NULL) + poster_theme(21.5)
save_poster(precipitation, "precipitation", 262, 88, layer[["climate"]])

temperature <- ggplot(decades, aes(decade, tas, group = 1)) +
  geom_hline(yintercept = normal$tas, colour = ink, linetype = "22", linewidth = 1) +
  geom_line(colour = "#a81f17", linewidth = 2.6) + geom_point(colour = "#a81f17", size = 8) +
  geom_text(aes(label = formatC(tas, format = "f", digits = 1), vjust = ifelse(cool, 2.1, -1.1), hjust = ifelse(cool, .5, .7)),
            family = "fira", fontface = "bold", size = pt(21.5), colour = ink) +
  scale_y_continuous(limits = c(10, 13.5), breaks = 11:13, labels = paste0(11:13, " °C")) +
  labs(x = NULL, y = NULL) + poster_theme(21.5)
save_poster(temperature, "temperature", 262, 88, layer[["climate"]])

# ---- Scenarios, five-year average ----
spei <- read_csv("data/clean/spei12_wide.csv", show_col_types = FALSE) |>
  filter(!is.na(median)) |> arrange(scenario, year) |> group_by(scenario) |>
  mutate(across(c(median, p10, p90), ~ rollapply(.x, 5, mean, partial = TRUE))) |> ungroup()
past <- spei |> filter(period == "historical", scenario == "ssp126")
future <- spei |> filter(year >= 2014)
ends <- future |> filter(year == 2100) |>
  mutate(label = paste0(c(ssp126 = "Low", ssp245 = "Medium", ssp585 = "High")[scenario], "  ", signed(median)))
line_colours <- c(ssp126 = "#1b5f88", ssp245 = "#a65708", ssp585 = "#8a0f0a")
note <- function(x, y, label, ...) annotate("text", x = x, y = y, label = label, hjust = 0, family = "fira", size = pt(22.5), colour = ink, ...)

scenarios <- ggplot() +
  geom_ribbon(data = past, aes(year, ymin = p10, ymax = p90), fill = ink, alpha = .12) +
  geom_ribbon(data = filter(future, scenario != "ssp245"), aes(year, ymin = p10, ymax = p90, fill = scenario), alpha = .17) +
  annotate("segment", x = 1950, xend = 2100, y = c(-1, -2), yend = c(-1, -2), colour = ink, linetype = "22", linewidth = .9) +
  geom_vline(xintercept = 2026, colour = ink, linewidth = .9) +
  geom_line(data = past, aes(year, median), colour = ink, linewidth = 2.2) +
  geom_line(data = future, aes(year, median, colour = scenario), linewidth = 3.2) +
  geom_text(data = ends, aes(2101.5, median, label = label, colour = scenario), hjust = 0, family = "fira", fontface = "bold", size = pt(30)) +
  note(1951, c(-1.14, -2.14), c("moderate drought", "extreme drought"), vjust = 1) +
  note(2027.5, 1.2, "today (2026)") + note(1951, 1.42, "model runs of the past") +
  scale_colour_manual(values = line_colours, guide = "none") + scale_fill_manual(values = line_colours, guide = "none") +
  scale_x_continuous(breaks = seq(1950, 2100, 25), limits = c(1950, 2134), expand = c(0, 0)) +
  scale_y_continuous(breaks = 1:-3, labels = c("1", "0 = normal", "−1", "−2", "−3"), limits = c(-3.15, 1.5)) +
  labs(x = NULL, y = NULL) + poster_theme(25) + theme(panel.grid.major.y = element_blank())
save_poster(scenarios, "scenarios", 534, 134, layer[["scenarios"]])

# ---- Maps and province ranking ----
change <- read_csv("data/clean/province_spei_2080_2099.csv", show_col_types = FALSE)
borders <- st_read("data/raw/tur_province_borders.geojson", quiet = TRUE) |>
  mutate(plate = as.integer(sub("TR-", "", shapeISO))) |>
  left_join(change, by = "plate") |>
  st_simplify(dTolerance = 700) |>
  st_transform(32636)
stopifnot(nrow(borders) == 81, !anyNA(borders$high))

classes <- c("Extremely dry", "Severely dry", "Moderately dry", "Mildly dry", "No clear change")
class_colours <- setNames(c("#d3232a", "#f5793f", "#fca566", "#ffe08a", "#f4f4f1"), classes)
for (level in c("low", "high")) {
  borders$class <- cut(borders[[level]], c(-Inf, -2, -1.5, -1, -0.5, 0.5), labels = classes, right = FALSE)
  map <- ggplot(borders) + geom_sf(aes(fill = class), colour = ink, linewidth = .5) +
    scale_fill_manual(values = class_colours, guide = "none") + coord_sf(datum = NA, expand = FALSE) + theme_void()
  save_poster(map, paste0("map_", level), 262, 114, layer[["provinces"]])
}

ranked <- arrange(change, high)
selected <- bind_rows(head(ranked, 5), tail(ranked, 3)) |> mutate(y = c(9:5, 3:1))
blue <- "#86c5e6"; red <- "#ff8063"; left <- .25; right <- -2.95
bold <- function(...) geom_text(..., family = "fira", fontface = "bold", size = pt(23))
provinces <- ggplot(selected) +
  geom_segment(aes(x = low, xend = high, y = y, yend = y), colour = cream, alpha = .35, linewidth = 3) +
  annotate("segment", x = left, xend = right, y = 4, yend = 4, colour = cream, alpha = .4, linetype = "22", linewidth = .8) +
  geom_point(aes(low, y), colour = blue, size = 8) + geom_point(aes(high, y), colour = red, size = 8) +
  bold(aes(left, y, label = province), hjust = 0, colour = cream) +
  bold(aes(high, y, label = paste0("   ", signed(high))), hjust = 0, colour = red) +
  bold(aes(low, y, label = paste0(signed(low), "   ")), hjust = 1, colour = blue) +
  annotate("text", x = c(-.85, -2.53), y = 10.1, label = c("Low emissions", "High emissions"),
           family = "fira", fontface = "bold", size = pt(23), colour = c(blue, red)) +
  scale_x_reverse(limits = c(left, right), expand = c(0, 0)) + scale_y_continuous(limits = c(.5, 10.6), expand = c(0, 0)) +
  coord_cartesian(clip = "off") + theme_void(base_family = "fira")
save_poster(provinces, "provinces", 534, 88, layer[["provinces"]])

# ---- Soil layers behind the charts ----
set.seed(7)
wave <- function(y, height) {
  x <- seq(0, 594, 2); shift <- runif(4, 0, 6.3)
  tibble(x, y = y + height * (sin(x / 95 + shift[1]) + .55 * sin(x / 41 + shift[2]) + .22 * sin(x / 17 + shift[3]) + .1 * sin(x / 7 + shift[4])))
}
tops <- c(752, 624, 474, 278); heights <- c(5, 3, 3, 3.5)
soil <- ggplot()
for (i in seq_along(layer)) soil <- soil + geom_ribbon(data = wave(tops[i], heights[i]), aes(x, ymin = 0, ymax = y), fill = layer[[i]])
soil <- soil + scale_x_continuous(limits = c(0, 594), expand = c(0, 0)) + scale_y_continuous(limits = c(0, 841), expand = c(0, 0)) +
  theme_void() + theme(plot.margin = margin(0, 0, 0, 0))
ggsave("poster/figures/soil.pdf", soil, width = 594, height = 841, units = "mm", device = cairo_pdf, bg = "transparent")
