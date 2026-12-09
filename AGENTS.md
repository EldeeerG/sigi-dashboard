# AGENTS.md

Context for AI assistants (Claude, Codex, Copilot, Cursor and others) and for people reading this repository. Read this
first, then the plan it points to.

## What this is

SIGI (Sebaran Indeks Gini Indonesia) is an R Shiny dashboard on consumption inequality across Indonesia's 38 provinces,
2024 to 2026, built for a university group project in Exploratory Data Visualisation (final exam, December 2026). The
topic is SDG 10. The dashboard is one of three deliverables; the written report and the poster carry the methods.

The four research questions and the method behind each (`PRODUCT.md`, `plan/01-dashboard.md`):

1. Where is inequality high, and how did it change over 2024 to 2026? Descriptive statistics (Ringkasan, Bandingkan).
2. Do islands differ? One-way ANOVA by island (Pola).
3. Which indicators (poverty, spending per capita, unemployment, schooling, HDI) move with inequality? Correlation and
   multiple linear regression (Pola).
4. Which provinces form groups? k-means with k = 3 (Tipe Provinsi).

Figures that must match the report and poster: national Gini Ratio 2026 is 0,368; ANOVA F = 4,79 (p = 0,002);
regression R² = 0,39; the three clusters hold 6, 8 and 24 provinces; poverty in the highest province is 8,8 times the
lowest.

## Where things are

| Path | What it holds |
|---|---|
| `dashboard/app.R` | Page frame, server wiring, disk cache |
| `dashboard/R/` | One file per page (`page_ikhtisar.R` Ringkasan, `page_bandingkan.R` Bandingkan, `page_pola.R` Pola, `page_kelompok.R` Tipe Provinsi), plus `shell.R` (rail, footer, controls), `theme.R` (palette, CSS, chart theme), `map.R`, `reference.R`, `analysis.R`, `format.R`, `data.R`, `zz_globals.R` |
| `dashboard/data/` | `data_bersih.csv` (38 provinces x 3 years), `nasional.csv` (official national figures), `olahan/` (analysis results written by `tools/precompute.R`) |
| `dashboard/tests/` | `test_analysis.R`, `test_server.R`, screenshot evidence per stage in `bukti/` |
| `tools/` | Data preparation, precompute, report figures, and browser checks (`series_check.R`, `overflow_check.R`, `shot.R`) |
| `figures/` | PNG figures for the report and poster, from `tools/export_figures.R` |
| `plan/` | Plans in Indonesian (`01` to `14`) and one file per task under `plan/tasks/` |
| `DESIGN.md`, `PRODUCT.md`, `.impeccable/` | Design system, product brief, design reviews |

Shiny loads `dashboard/R/` in alphabetical order before `app.R`; objects shared across pages live in `zz_globals.R` so
they load last.

## Run and test

R 4.6 with shiny, bslib, echarts4r, reactable, cachem; chromote for the browser checks; testthat for the tests;
ggplot2, ggiraph and sf for the report figures. Run everything from the repository root.

```
Rscript -e "shiny::runApp('dashboard', port = 8765)"
Rscript dashboard/tests/test_analysis.R
Rscript dashboard/tests/test_server.R      # every input combination; also fills the cache
Rscript tools/series_check.R               # needs the app on port 8765
Rscript tools/overflow_check.R 1366 768    # also 1024 768 and 375 812
```

After changing analysis code, rerun `tools/precompute.R`; after changing figure code, rerun `tools/export_figures.R`.

## Decisions to keep

- 100% R. The only JavaScript is one axis number formatter (`AXIS_NUMBER` in `reference.R`), allowed for Indonesian
  number format.
- A dashboard, not a report: no methods, limitations or diagnostics on the site, short text, test statistics only in
  tooltips.
- The site opens on Indonesia. Gini Ratio and poverty use BPS national figures; other indicators use the 38-province
  average and say so.
- Numbers are formatted in R with a decimal comma. Titles carry no month; the footer names the months once (Gini and
  poverty from March, unemployment from February, the rest annual).
- Menu names are Indonesian and match the page titles (Ringkasan, Bandingkan, Pola, Tipe Provinsi; T07-015).
- Vermilion marks the province the visitor chose and nothing else.
- Charts redrawn without disposing must always send the same number of series (`pad_series()` in `map.R`); single
  values sent to echarts must be lists (`as.list()`), and model coefficients unnamed (`unname()`).

Each of these, with its reason and the evidence behind it (measurements, tests, data sources), is in
`docs/decisions.md`; the full discussion is in `plan/09-redesain-total.md` to `plan/14-rumusan-1.md`. Read
`docs/decisions.md` before proposing to change a decision.

## Status (8 December 2026)

- Stages 1 to 8 done. Stage 8 (plan 15) wrote the report in `laporan/` (chapters as Markdown, built to Word and PDF
  by `tools/build_report.py` and `tools/export_pdf.ps1`); `plan/tasks/tahap-8-laporan/_index.md` lists the tasks.
- Deployed to https://sigi-id.shinyapps.io/indonesia (T04-009); the account name `sigi` was taken.
- Timeline: freeze 6 December, upload 9 December, demo 10 December.

## Working conventions

- Code, comments and docs in English; plans and task files in Indonesian.
- No code change without a task file under `plan/tasks/`; a task records what was done and any deviation under Hasil.
- Prove changes in the running app (tests, browser checks, screenshots), not by reading code alone.
- `README.md` is for people visiting the repository (classmates, lecturers, the public): lead with what the dashboard
  shows and how to open it, keep the findings and figures current, and leave agent and process detail to this file.
