# SIGI: Sebaran Indeks Gini Indonesia

An interactive R Shiny dashboard on consumption inequality (BPS Gini Ratio) across Indonesia's 38 provinces, 2024 to
2026, with poverty, spending per capita, unemployment, schooling and the Human Development Index alongside. Built for a
university group project in Exploratory Data Visualisation (December 2026); the report and poster carry the methods.

Four pages:

- **Overview**: the chosen indicator on a map, a ranking, a trend of all provinces or a table, with Indonesia or a
  chosen province beside it.
- **Compare**: up to three provinces against the 38 and against Indonesia, with the lowest and highest province and their
  ratio for each indicator.
- **Patterns**: any two indicators against each other, island differences (ANOVA), what moves with inequality
  (regression), poverty change against inequality change between two years, urban against rural inequality by island,
  the ten most unequal provinces over time.
- **Clusters**: three groups of provinces from k-means, with their profiles and members.

Public link: https://sigi-id.shinyapps.io/indonesia (the account name `sigi` was taken).

## Install

R 4.6 or newer, then:

```r
# The app
install.packages(c("shiny", "bslib", "echarts4r", "reactable", "cachem", "rlang", "htmlwidgets", "jsonlite"))
# Tests, analysis and tools
install.packages(c("testthat", "car", "cluster", "chromote", "png", "sf", "geojsonsf", "rmapshaper",
                   "ggplot2", "ggiraph", "gdtools", "ragg", "scales"))
```

`chromote` needs Chrome or Chromium installed; it is used only by the browser checks and screenshots in `tools/`.

## Run

From the repository root:

```sh
Rscript -e "shiny::runApp('dashboard', port = 8765)"
```

Then open http://localhost:8765. The first visit after a code change computes the charts once; later visits read them
from `dashboard/cache/`.

## Test

```sh
Rscript dashboard/tests/test_analysis.R    # analysis functions against the report's figures
Rscript dashboard/tests/test_server.R      # every page and input combination; also fills the cache
Rscript tools/series_check.R               # in the browser: chart series, scrolling, defaults (app on port 8765)
Rscript tools/overflow_check.R 1366 768    # in the browser: nothing overflows (also 1024 768, 375 812)
```

## Structure

```
dashboard/          the app: app.R, R/ (one file per page plus shared code), data/, www/, tests/
  data/olahan/      analysis results written once by tools/precompute.R
  tests/bukti/      screenshot evidence for each stage
tools/              data preparation, precompute, report figures, favicon, browser checks
figures/            report and poster figures (tools/export_figures.R)
plan/               plans 01 to 13 and one file per task (Indonesian)
DESIGN.md           design system
PRODUCT.md          product brief
AGENTS.md           context for AI assistants
docs/decisions.md   every design and technical decision with its reason and evidence
```

## Data

BPS (Badan Pusat Statistik): Gini Ratio and poverty from the March Susenas, open unemployment from the February
Sakernas, schooling, spending per capita and HDI from the annual HDI components; province boundaries from Badan
Informasi Geospasial. Indonesia's Gini Ratio and poverty are BPS national figures; for the other indicators the site
shows the 38-province average and labels it so.

## Plans

Every decision with its reason and supporting evidence is summarised in English in `docs/decisions.md`. The full
discussion is in `plan/`, newest first: `13-revisi-tahap-6.md`, `12-revisi-tahap-5.md`,
`11-revisi-tahap-4.md`, `09-redesain-total.md`. Each task has its own file under `plan/tasks/` with what was done and
any deviation.

## Status

4 December 2026: stages 1 to 7 done and deployed to https://sigi-id.shinyapps.io/indonesia/. Stage 7 (plan 14)
completed research question 1: the gap between provinces, urban against rural inequality by island, and provinces where
poverty fell while inequality rose. Tests pass (`test_server.R` 2690 outputs, 0 failures; browser checks 14 of 14 at
1366 x 700 and 375 x 812; no overflow at 1366, 1024 and 375 px). Next: hover labels on the Overview trend (T06-010), a
backup screen recording of the demo, and a test on the demo laptop. Freeze 6 December, upload 9 December, demo
10 December.
