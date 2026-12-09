# SIGI: Sebaran Indeks Gini Indonesia

SIGI is an interactive dashboard on how unequally household spending is shared in each of Indonesia's 38 provinces,
from March 2024 to March 2026. It puts the Gini Ratio from Statistics Indonesia (BPS) next to poverty, spending per
capita, unemployment, schooling and the Human Development Index, so you can see which provinces are unequal, which are
poor, and that the two are often not the same places.

**Open it in your browser: https://sigi-id.shinyapps.io/indonesia/**

<img src="figures/20_qr_sigi.png" alt="QR code to the SIGI dashboard" width="120" align="right">

The site is in Indonesian. It works on a laptop or a phone, and every chart can be clicked to follow one province across
all four pages. It runs on a free hosting plan, so the first visit of the day can take a few seconds to wake up.

![The Ringkasan page: a map of the Gini Ratio by province in 2026](laporan/img/overview.png)

## What the data shows

All figures are for March 2026 unless stated otherwise.

- Inequality fell. The national Gini Ratio went from 0,379 in 2024 to 0,368 in 2026, and it fell in 30 of the 38
  provinces. The average of each island group also fell between 2024 and 2026, though not every year: Maluku-Papua
  rose in 2025 before falling.
- The most unequal provinces are not the poorest. DKI Jakarta has the highest Gini Ratio (0,435) and one of the lowest
  poverty rates (3,96%). Papua Tengah has the highest poverty rate (30,41%) and a Gini Ratio below the national figure.
- The gap between provinces is widest in poverty, not in inequality. The poorest province has 8,8 times the poverty rate
  of the least poor (Papua Tengah against Bali), while the most unequal province is only 2,0 times as unequal as the
  least unequal (DKI Jakarta against Kepulauan Bangka Belitung).
- Java stands apart. Its provinces are, on average, more unequal than those of Sumatra and Kalimantan (one-way ANOVA,
  F = 4,79, p = 0,002).
- Poverty and spending per capita both go with higher inequality once the other factors are held equal; unemployment
  and years of schooling do not. Together the four explain 39% of the differences between provinces.
- Cities are more unequal than villages in five island groups. In Maluku-Papua it is the reverse, and in all six Papua
  provinces rural inequality is higher than urban.
- Six provinces saw poverty fall while inequality rose between 2025 and 2026: Jambi, Kalimantan Selatan, Nusa Tenggara
  Timur, Papua Barat, Sulawesi Utara and Sumatera Barat.
- The provinces fall into three types (k-means): six with many poor residents (Nusa Tenggara Timur and five Papua
  provinces), eight that are prosperous but unequal (mostly Java and economic hubs), and 24 that are more equal.

## The four pages

| Page | The question it answers | What you can do there |
|---|---|---|
| Ringkasan | Where is inequality high, and how did it change? | Switch between six indicators and three years, play the years as an animation, read a map, a ranking, a trend of all 38 provinces or a table, and download the data as CSV |
| Bandingkan | How does a province compare? | Put up to three provinces side by side against all 38 and against Indonesia, with the highest-to-lowest ratio for each indicator |
| Pola | Do islands differ, and what goes with inequality? | Plot any two indicators against each other, see the island averages with their confidence intervals, the regression result, urban against rural inequality, and the trend by island |
| Tipe Provinsi | Which provinces are alike? | See the three province types on a map with their profiles, members and a policy direction for each |

| Bandingkan | Pola | Tipe Provinsi |
|---|---|---|
| ![Bandingkan page](laporan/img/compare.png) | ![Pola page](laporan/img/patterns.png) | ![Tipe Provinsi page](laporan/img/clusters.png) |

## Data

| Indicator | BPS source | Period |
|---|---|---|
| Gini Ratio (total, urban, rural) | Susenas, March | 2024 to 2026 |
| Share of people below the poverty line | Susenas, March | 2024 to 2026 |
| Open unemployment rate | Sakernas, February | 2024 to 2026 |
| Human Development Index, years of schooling, spending per capita | Annual HDI release | 2024 to 2026 |
| GDP per capita (comparison model only) | Regional GDP tables | 2024 to 2025 |

Province boundaries come from Badan Informasi Geospasial. The data starts in 2024 because earlier releases still split
Papua into two provinces instead of six. For Indonesia as a whole, the Gini Ratio and poverty are the official BPS
figures; for the other indicators the site shows the average of the 38 provinces and says so.

The cleaned data, 38 provinces by 3 years, is in [`dashboard/data/data_bersih.csv`](dashboard/data/data_bersih.csv),
and the dashboard offers the same file for download.

## Methods and report

The full report (in Indonesian) explains the data cleaning, the tests and their assumptions, and discusses the results
against earlier studies: [`laporan/Laporan-UAS-EVD-SIGI.pdf`](laporan/Laporan-UAS-EVD-SIGI.pdf).

In short: descriptive statistics for the overall picture, one-way ANOVA with Tukey's test for the island differences,
multiple linear regression (checked for multicollinearity, normality, constant variance with Breusch-Pagan, and
influential points) for the factors, and k-means on standardised values for the province types. The analysis code is in
[`dashboard/R/analysis.R`](dashboard/R/analysis.R); the dashboard and the report use the same functions, so their
numbers cannot drift apart.

## Run it on your own computer

You need [R](https://cran.r-project.org/) 4.6 or newer. Install the packages once:

```r
install.packages(c("shiny", "bslib", "echarts4r", "reactable", "cachem", "rlang", "htmlwidgets", "jsonlite",
                   "sf", "car", "cluster"))
```

Then, from the repository folder:

```sh
Rscript -e "shiny::runApp('dashboard', port = 8765, launch.browser = TRUE)"
```

Your browser opens at http://localhost:8765. In RStudio you can instead open `dashboard/app.R` and press Run App. The
first run builds every chart once and keeps it in `dashboard/cache/`, so later visits are fast.

## Check that it works

```sh
Rscript dashboard/tests/test_analysis.R    # the analysis gives the figures in the report
Rscript dashboard/tests/test_server.R      # every page renders for every input a visitor can reach
Rscript tools/series_check.R               # in a browser: what the charts show (app running on port 8765)
Rscript tools/overflow_check.R 1366 768    # in a browser: no text spills out (also 1024 768 and 375 812)
```

The browser checks need `chromote` and Chrome. On 9 December 2026 all four passed: 15 of 15 analysis tests, 2854
outputs with no failures, 14 of 14 browser checks, and no overflow at laptop, tablet and phone widths.

## What is in this repository

```
dashboard/            the app
  app.R               joins the four pages and the server
  R/                  one file per page, plus analysis, map, theme and shared code
  data/               the cleaned data, national figures, and precomputed results (olahan/)
  tests/              analysis and server tests, and screenshots of each stage (bukti/)
laporan/              the report: chapters as Markdown, the built PDF, screenshots
figures/              figures for the report and the poster
tools/                data preparation, report numbers and figures, Word and PDF build, browser checks
docs/decisions.md     every design and technical choice, with the reason and the evidence for it
plan/                 plans and task notes, in Indonesian
```

## Who made it

Kelompok 1, Eksplorasi dan Visualisasi Data, Program Studi Teknologi Sains Data, Fakultas Teknologi Maju dan
Multidisiplin, Universitas Airlangga, December 2026.

| Member | Main part |
|---|---|
| Anggota A | Dashboard, data, methodology |
| Anggota B | Report |
| Anggota C | Poster, literature, appendix |

The work is tied to Sustainable Development Goal 10, Reduced Inequalities.
