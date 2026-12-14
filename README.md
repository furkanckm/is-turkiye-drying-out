# Is Türkiye Drying Out?

[Türkçe](README.tr.md)

**Türkiye is drying. How much further it goes depends largely on emissions.**

This project looks at how drought has changed in Türkiye since the 1950s and how it could change by 2100. It combines observed climate data (ERA5) with climate model projections (CMIP6), written entirely in R.

![Drought change in Türkiye's 81 provinces, 2080–2099](output/fig3_province_map.png)

## Key findings

- **It is getting hotter.** The 2016–2025 average temperature was 12.7 °C, against a 1961–1990 normal of 10.9 °C.
- **It is getting less rain, but not in a straight line.** Precipitation in 2016–2025 was 8% below normal. The decade 1956–1965 was just as dry, so rainfall alone does not explain the drying.
- **Emissions decide the second half of the century.** The scenarios stay close until about 2040. By 2100 the drought index is about −0.8 with low emissions and −2.7 with high emissions. Values below −2 mean extreme drought.
- **With high emissions, no province is spared.** In 2080–2099, the change puts 57 of 81 provinces in the "extremely dry" class and 24 in "severely dry". With low emissions, 56 are "mildly dry" and 25 show no clear change.

## Figures

### Precipitation and temperature by decade, 1956–2025
![Decadal precipitation and temperature](output/fig1_decadal_precip_temp.png)

### Drought index under three emission scenarios, 1950–2100
![SPEI-12 scenarios](output/fig2_spei_scenarios.png)

SPEI-12 compares 12 months of rainfall with the water lost to evaporation. Zero is normal, negative is dry.

## Method

1. **Download:** yearly temperature and precipitation, SPEI-12 for three scenarios, and gridded SPEI-12 maps.
2. **Clean:** one table per year for temperature and precipitation, and one continuous 1950–2100 series per scenario. Decade averages are compared with the 1961–1990 normal.
3. **Provinces:** an area-weighted average of the 0.25° grid inside each of the 81 province borders.
4. **Uncertainty:** model median with the 10th–90th percentile range, not a single line.

## Reproduce

Run from the project root, in this order:

```r
source("R/01_download.R")      # download the data (needs internet)
source("R/02_clean.R")  # clean
source("R/03_decades.R")     # figure 1
source("R/04_scenarios.R")   # figure 2
source("R/05_province_map.R")    # figure 3
```

Built with R 4.5.1. Packages:

```r
install.packages(c("jsonlite", "dplyr", "tibble", "readr", "tidyr", "ggplot2", "patchwork", "zoo", "sf", "terra"))
```

| Folder | Content |
|---|---|
| `R/` | Scripts, numbered in running order; `00_theme.R` holds the shared theme and colours |
| `data/raw/` | Downloaded data. The large grid and border files are not in the repo; `01_download.R` downloads them |
| `data/clean/` | Data used in the figures |
| `output/` | Figures as PDF and PNG |

## Data dictionary

| File | Column | Meaning |
|---|---|---|
| `raw/era5_annual.csv` | `year` | Year, 1950–2025 |
| | `variable` | `tas`: mean temperature (°C), `pr`: total precipitation (mm) |
| | `value` | Country average |
| `raw/spei12.csv` | `scenario` | `historical`, `ssp126` (low), `ssp245` (medium), `ssp585` (high emissions) |
| | `statistic` | `median`, `p10`, `p90` across models |
| | `value` | SPEI-12 value |
| `clean/climate_annual.csv` | `tas`, `pr` | Yearly mean temperature (°C) and total precipitation (mm) |
| `clean/spei12_wide.csv` | `period` | `historical` or `projection` |
| | `median`, `p10`, `p90` | Model median and range |
| `clean/province_spei_2080_2099.csv` | `province` | Province |
| | `low`, `high` | Change in SPEI-12 under low and high emissions, relative to 1995–2014 |

## Limitations

- Projections are not forecasts. The models do not fully agree, which is why the range is shown.
- The province maps show how far SPEI-12 moves from its 1995–2014 average. That period was already close to normal (country average −0.2), so the drought level itself is similar or slightly drier than the map suggests. With high emissions the country average for 2080–2099 is −2.6, which is extreme drought.
- ERA5 is a reanalysis (observations combined with a weather model), not direct station measurements.

## Sources

- [World Bank Climate Change Knowledge Portal](https://climateknowledgeportal.worldbank.org/): ERA5 (Copernicus / ECMWF) and the CMIP6 multi-model ensemble. Accessed 2 December 2026.
- [geoBoundaries](https://www.geoboundaries.org/): province borders.

## Author

Furkan Çakmak, Department of Statistics, Eskişehir Technical University
