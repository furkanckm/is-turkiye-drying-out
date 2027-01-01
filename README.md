# Is Türkiye Drying Out?

[Türkçe](README.tr.md)

Yes. How much drier it gets depends largely on emissions.

I looked at Türkiye's temperature and rainfall since the 1950s, then at what climate models project up to 2100, for the whole country and for each of its 81 provinces. Everything is done in R, and you can rerun it from the raw data.

[![Project poster](poster/poster.png)](poster/poster.pdf)

The poster as an A1 PDF: [poster/poster.pdf](poster/poster.pdf)

![Drought change in Türkiye's 81 provinces, 2080–2099](output/fig3_province_map.png)

These maps show how far each province's drought index moves by 2080–2099, compared with 1995–2014. With high emissions, 57 provinces fall in the "extremely dry" class and the other 24 in "severely dry". With low emissions, 56 are "mildly dry" and 25 show no clear change. No province gets clearly wetter in either case.

The five provinces that dry the most under high emissions are Afyonkarahisar, Denizli, Uşak, Eskişehir and Konya. Rize dries the least, and it still drops by 1.6.

![Most and least affected provinces](output/fig5_provinces.png)

## What has already happened

![Temperature stripes, 1950–2025](output/fig4_temperature_stripes.png)

Each stripe is one year. Since 1998, only 2011 has been cooler than normal.

![Decadal precipitation and temperature](output/fig1_decadal_precip_temp.png)

The last ten years (2016–2025) averaged 12.7 °C. The 1961–1990 normal was 10.9 °C, and most of the rise came after the mid-1990s.

Rainfall is less tidy. It was 8% below normal in 2016–2025, but 1956–1965 was just as dry. Rainfall alone doesn't explain the drying. Heat matters too, because warmer air pulls more water out of the soil.

## What could happen next

![SPEI-12 scenarios](output/fig2_spei_scenarios.png)

The chart uses SPEI-12, a drought index that compares 12 months of rainfall with the water that could be lost to evaporation. Zero is normal, negative is dry, and anything below −2 counts as extreme drought.

The three emission scenarios stay close until about 2040, then separate. By 2100 the low-emission line is near −0.9 and the high-emission line near −2.8. The high-emission line crosses −2 around 2070.

## How I did it

- Temperature and rainfall come from ERA5. I averaged them by decade and compared them with the 1961–1990 normal.
- The drought index comes from the CMIP6 climate models. The lines show the model median, smoothed over five years, and the shading covers the middle 80% of models (10th to 90th percentile).
- For the maps, I took the 0.25° grid and calculated an area-weighted average inside each province border.

## What to keep in mind

- These are scenarios, not forecasts. The models disagree with each other, and the shaded range shows by how much.
- The maps show change, not the drought level itself. The 1995–2014 period was already slightly dry (country average −0.2), so actual levels are similar to the map or a little drier. With high emissions, the country average for 2080–2099 is −2.6.
- ERA5 combines observations with a weather model. It isn't a direct record from weather stations.
- The drop in rainfall is not statistically significant (t-test on the slope of a linear regression, 1976–2025, p = 0.13). The rise in temperature is (p < 0.001).

## Run it yourself

I used R 4.5.1. Install the packages once:

```r
install.packages(c("jsonlite", "dplyr", "tibble", "readr", "tidyr", "ggplot2", "patchwork", "zoo", "sf", "terra", "showtext"))
```

Then run the scripts in order from the project root:

```r
source("R/01_download.R")      # download the data (needs internet)
source("R/02_clean.R")         # clean it
source("R/03_decades.R")       # figure 1
source("R/04_scenarios.R")     # figure 2
source("R/05_province_map.R")  # figure 3
source("R/06_stripes.R")       # figure 4
source("R/07_provinces.R")     # figure 5
source("R/08_poster_figures.R") # the same charts in the poster's style
```

Figures 1–5 are saved in `output/` and the poster versions in `poster/figures/`, as PDF and PNG. They use the same data; only the colours and fonts differ. The large grid files aren't in the repo; the first script downloads them.

To rebuild the poster itself, install [Typst](https://typst.app/) and run `typst compile --font-path poster/fonts poster/poster.typ`.

## What's in the repo

| Folder | What's in it |
|---|---|
| `R/` | Scripts for downloading, cleaning and plotting |
| `data/` | Raw and cleaned data |
| `output/` | Figures 1–5 as separate files |
| `poster/` | The A1 poster (PDF, PNG), its layout file, its figures and fonts |

## Data files

| File | What's in it |
|---|---|
| `data/raw/era5_annual.csv` | Country averages by `year`, 1950–2025. `variable` is `tas` (mean temperature, °C) or `pr` (total precipitation, mm) |
| `data/raw/spei12.csv` | SPEI-12 by `year`, `scenario` and `statistic` (`median`, `p10`, `p90`). Scenarios are `historical`, `ssp126` (low), `ssp245` (medium) and `ssp585` (high emissions) |
| `data/clean/climate_annual.csv` | Temperature and precipitation, one row per year |
| `data/clean/spei12_wide.csv` | The same index with one column per statistic. `period` is `historical` or `projection` |
| `data/clean/province_spei_2080_2099.csv` | Change in SPEI-12 for each province, relative to 1995–2014, under `low` and `high` emissions |
| `data/raw/tur_province_borders.geojson` | Province borders, as downloaded in December 2026 |
| `data/province_codes.csv` | Province names and plate codes |

## Sources

- [World Bank Climate Change Knowledge Portal](https://climateknowledgeportal.worldbank.org/): ERA5 (Copernicus / ECMWF) and the CMIP6 multi-model ensemble, accessed 2 December 2026
- [geoBoundaries](https://www.geoboundaries.org/): province borders (© OpenStreetMap contributors, [ODbL](https://opendatacommons.org/licenses/odbl/1-0/)). geoBoundaries has since switched to another source for Türkiye, so the version I used is kept in this repo.
- Fonts: Fira Sans and Young Serif, SIL Open Font License

Furkan Çakmak, Department of Statistics, Eskişehir Technical University
