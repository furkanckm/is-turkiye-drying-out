// Poster layout (A1). Build: typst compile --font-path poster/fonts poster/poster.typ
#let at(x, y, w, body) = place(top + left, dx: x * 1mm, dy: y * 1mm, block(width: w * 1mm, body))
#let fig(name) = image("figures/" + name + ".pdf", width: 100%)
#let t1 = [Precipitation has generally fallen since 1976, while temperature has risen steadily since 1995. Less rain and more evaporation together dry out the soil.]
#let t2 = [The scenarios separate after about 2040. Low emissions level off, but below normal. High emissions pass the extreme drought threshold around 2070.]
#let cap = [Drought index (SPEI-12), 5-year average. Line: model median. Shading: range covering 80% of models (low and high emissions).]
#let stripecap = [*Temperature, one stripe per year.* Blue: cooler than normal, red: warmer]
#let sources = [*Data:* ERA5 reanalysis (Copernicus/ECMWF) and CMIP6 multi-model ensemble, both from the World Bank Climate Change Knowledge Portal. Province borders: geoBoundaries. *Normal:* 1961–1990 average. *Maps and provinces:* change in SPEI-12 relative to 1995–2014, model median. Projections, not certain results.]
#let key(c, t, s: none) = box(baseline: 15%, rect(width: 12mm, height: 7.5mm, fill: rgb(c), stroke: s)) + h(2.5mm) + t
#let foot(h, bg, ink, x0, w, pad: 30, size: 19pt) = {
  place(bottom + left, dx: x0 * 1mm, rect(width: w * 1mm, height: h * 1mm, fill: bg, inset: (x: pad * 1mm), align(horizon, grid(columns: (1fr, auto), gutter: 12mm, align: horizon,
    text(size: size, fill: ink, sources), grid(columns: (auto, auto), gutter: 5mm, align: horizon, text(size: size, fill: ink, align(right)[*GitHub* \ furkanckm]), image("figures/qr_github.svg", height: 34mm))))))
}
#let ink = rgb("#2b1712")
#let cream = rgb("#f6e9cf")
#set page(width: 594mm, height: 841mm, margin: 0mm, fill: white)
#let serif(size, body, fill: black) = text(font: "Young Serif", size: size, fill: fill, body)
#set text(font: "Fira Sans", size: 25pt, fill: ink, lang: "en")
#set par(leading: 0.5em, spacing: 0.7em)
#place(top, image("figures/stripes.pdf", width: 594mm))
#place(top, image("figures/soil.pdf", width: 594mm))
#let head(y, years, title, body, c: ink) = { at(30, y, 260)[#text(size: 22pt, weight: 600, fill: c)[#years] \ #v(-5mm) #serif(39pt, fill: c)[#title]]; at(304, y, 262, text(fill: c, body)) }
#at(30, 99, 534, text(size: 20.5pt, fill: cream, grid(columns: (1fr, auto, 1fr), align: (left, center, right), [*1950*], stripecap, [*2025*])))
#at(30, 116, 550, serif(137pt, fill: cream)[Is Türkiye drying out?])
#at(30, 170, 400, serif(48pt, fill: rgb("#f5b75c"))[Türkiye is drying. How much is up to us.])
#at(330, 177, 234, grid(columns: (1fr, auto), gutter: 8mm, align: (right + horizon, horizon), [], image("figures/estu_logo_white.svg", height: 30mm)))
#at(30, 194, 400, text(size: 20.5pt, fill: cream)[*Furkan ÇAKMAK* · Department of Statistics, Eskişehir Technical University \ furkancakmak\@ogr.eskisehir.edu.tr])
#head(229, [1956–2025], [Less rain, more heat], t1)
#at(30, 265, 262)[*Precipitation*, difference from normal (labels: mm) #fig("precipitation")]
#at(302, 265, 262)[*Temperature*, decade average (dashed: normal) #fig("temperature")]
#head(378, [1950–2100], [Emissions decide how far it goes], t2)
#at(30, 409, 534, fig("scenarios"))
#at(30, 546, 534, text(size: 19pt, cap))
#head(573, [2080–2099], [High emissions spare no province], c: cream, grid(columns: (auto, auto), column-gutter: 12mm, row-gutter: 4mm, key("#f4f4f1", [No clear change]), key("#ffe08a", [Mildly dry]), key("#f5793f", [Severely dry]), key("#d3232a", [Extremely dry])))
#set text(fill: cream)
#at(30, 605, 262)[*Low emissions:* 56 mildly dry, 25 no clear change #align(center, image("figures/map_low.pdf", width: 66%))]
#at(302, 605, 262)[*High emissions:* 57 extremely, 24 severely dry #align(center, image("figures/map_high.pdf", width: 66%))]
#at(30, 698, 534)[*Five most and three least affected provinces*, change in drought index (ranked by high emissions)]
#at(30, 708, 534, fig("provinces"))
#foot(40, rgb("#170b08"), cream, 0, 594, size: 17pt)
