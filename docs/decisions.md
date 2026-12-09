# Why SIGI looks and works the way it does

Each decision below gives the reason and the evidence that supports it: a measurement, a test, a data source or the
dashboards the team studied. The full discussion, in Indonesian, is in the plan named at the end of each entry. Read
this before changing a decision, so a change answers the same evidence.

## Scope and content

**A dashboard, not a report.** The site shows results; it has no methods, limitations, processing steps, diagnostics or
glossary. Statistics such as F, p and coefficients sit in tooltips, and each result is one plain sentence.
- Why: the report (35% of the grade) carries the methods; the web app (25%) is graded on running without error, UI/UX
  and interactivity. A visitor from the poster QR code wants an answer, not a method section.
- Evidence: the public data dashboards studied on 2 December (Our World in Data, World Bank SDG Atlas, ScotPHO, Bappenas
  SDGs) open with an indicator title or a finding and its chart. The user's review of the first version on 3 December
  asked to remove the method, limitation and processing sections.
- Plans 02, 09 (3.2).

**Four pages, one per research question.** Overview (where inequality is high and how it changed), Compare, Patterns
(island differences with ANOVA, what moves with inequality with correlation and regression), Clusters (k-means).
- Why: every element must answer a research question or help a visitor find their province.
- Evidence: the four research questions in the progress report map one to one to the pages; the figures match the
  report (national Gini 2026 0,368; ANOVA F = 4,79, p = 0,002; regression R² = 0,39; clusters of 6, 8 and 24
  provinces), checked by `dashboard/tests/test_analysis.R`.
- Plans 01, 09.

**Three clusters, fixed; no slider for k.** Group names describe the clusters in everyday words ("Banyak warga miskin",
"Makmur tapi timpang", "Lebih merata").
- Why: the report picks k = 3 with the elbow method; the names and the policy line for each group only hold for k = 3,
  and a slider would show groupings the report does not discuss.
- Evidence: the elbow and silhouette figures for the report (`figures/14_elbow.png`, `figures/15_silhouette.png`);
  the names follow each cluster's mean profile, shown as bars on the Clusters page.
- Plans 01, 09 (3.2), 11 (6).

**The site opens on Indonesia.** Gini Ratio and poverty use BPS national figures; the other indicators use the
38-province average and say "rata-rata provinsi".
- Why: the topic is Indonesia; a province is a choice the visitor makes.
- Evidence: BPS publishes national Gini and poverty (`dashboard/data/nasional.csv`); there is no national figure in the
  dataset for the other indicators, so an unlabelled average would pass as an official number.
- Plan 11 (3.4).

**Compare opens with the highest and lowest Gini Ratio** (computed from the latest year), with Indonesia as the third
reference.
- Why: the earlier default (DKI Jakarta, Papua Tengah, Bali) mixed one inequality extreme with two poverty extremes and
  was typed by hand.
- Evidence: `tools/series_check.R` checks the default (DKI Jakarta 0,435 and Kepulauan Bangka Belitung 0,214 for 2026).
- Plan 13 (3.7).

**Research question 1 shown in full** (plan 14): the gap between provinces, urban against rural inequality by island,
and provinces where poverty fell while inequality rose.
- Why: the progress report promised all three under question 1; the site showed only two ratios.
- Evidence, checked against the data for 2026: the highest province is 8,8 times the lowest for poverty, 4,4 for
  unemployment, 3,6 for spending, 2,7 for schooling, 2,0 for Gini Ratio and 1,6 for HDI; urban Gini is higher than rural
  in five islands and lower in Maluku-Papua (0,274 against 0,357); from March 2025 to March 2026 six provinces saw poverty
  fall and Gini Ratio rise (Jambi, Kalimantan Selatan, Nusa Tenggara Timur, Papua Barat, Sulawesi Utara, Sumatera
  Barat). `test_analysis.R` checks the last two.
- Where: the ratios sit on the existing position chart in Compare, with the lowest and highest named in the tooltips of
  the end dots (names under the dots were removed as clutter), so no chart repeats another; the island comparison and the change scatter are new leaves in Patterns. The urban and rural means use only
  provinces with both figures (DKI Jakarta has no rural area), so the two compare the same provinces.
- Plan 14.

**Gini Ratio trend per island** (T07-014), on Patterns beside the ten most unequal provinces.
- Why: the progress report states that Gini Ratio fell in all six island groups; the site showed the trend only per
  province.
- Evidence: the mean of the provinces fell from 2024 to 2026 in every island, though not every year (Maluku-Papua 0,352,
  0,354, 0,342); `test_analysis.R` checks it. The line is an average of provinces, so the tooltip says so; Indonesia is
  the BPS figure.

## Labels and numbers

**No month in titles; the footer names the months once.** "Gini Ratio 2026", footer "Gini Ratio dan kemiskinan per
Maret, pengangguran per Februari".
- Why: each indicator uses the same month every year, so year to year comparisons are like with like.
- Evidence: Gini and poverty come from the March Susenas, unemployment from the February Sakernas, the rest are annual.
  BPS also releases September Gini and poverty and August unemployment, so the month is named once for anyone checking
  against a BPS release.
- Plan 13 (3.3).

**Indonesian number format everywhere** (decimal comma, thousands dot), done in R; one JavaScript formatter for axes.
- Why: the audience is Indonesian, and the course asks for R; echarts formats axis numbers in the browser, which R
  cannot reach.
- Evidence: the formatter (`AXIS_NUMBER` in `dashboard/R/reference.R`) is the only JavaScript in the app, allowed by
  the user for this purpose.
- Plan 11 (6).

**Key figures are ratios of the highest to the lowest**, named as such ("8,8 kali: penduduk miskin Papua Tengah
(tertinggi) dibanding Bali (terendah)").
- Why: the earlier word "selisih" means a difference, but the figure is a division.
- Evidence: 30,41% / 3,44% = 8,8; 0,435 / 0,214 = 2,0 (2026).
- Plan 13 (3.10).

**"Pengangguran" instead of TPT** in titles and sentences.
- Why: the chip a visitor clicks says Pengangguran; a different word in the title read as a different indicator.
- Plan 13 (3.10).

**The Overview table fits on a laptop and ends with Indonesia.** Short centred headers (full names in tooltips), units
in the header rather than every cell, no selection circles or second search box, and Indonesia as a footer row that
sorting never moves (national figures where BPS has them, the provincial average with a star elsewhere).
- Evidence: the earlier table was 1425 px wide in a 990 px box at 1366 px, so 5 of 11 columns hid off to the right and a
  header sat under the scrollbar; now 990 of 990.
- Plan 14 (T07-013).

## Charts and map

**echarts4r for charts and the map, not mapgl, leaflet or ggplot.**
- Why: speed and motion. The browser draws the charts from a few KB of data and animates changes between years.
- Evidence: package load times measured on 3 December: shiny 0,94 s, bslib 0,27 s, echarts4r 0,56 s, mapgl 5,4 s
  (it loads terra, 4,6 s). The earlier version redrew ggplot SVG on the server and resent 357 to 430 KB of map geometry
  on every change.
- Plans 09 (3.1), 10.

**Analysis computed once, charts cached on disk.**
- Why: start-up recomputed every analysis (5,7 s).
- Evidence: `tools/precompute.R` writes `dashboard/data/olahan/`, and a test checks it equals a fresh computation.
  Measured on 4 December on the local server with a warm cache: page ready 4,4 s, indicator change about 0,1 s, page
  switch 64 ms.
- Plans 09 (3.1), 11.

**The map keeps Indonesia's true shape** (`preserveAspect = "contain"`) and spans the full width.
- Why: with all four margins set, echarts stretched the map to fill its box, and Papua's straight eastern border
  touched the edge, so it looked cut off.
- Evidence: read in the browser, 7,1 px per degree of longitude against 14,2 px per degree of latitude before the fix,
  7,14 against 7,14 after. Indonesia is about 2,8 times wider than tall, so a two-thirds-width leaf left the map about
  200 px tall.
- Plans 12 (3.2).

**The Overview trend follows the year**: lines run from the first year to the chosen one, so Putar draws them a year at a
time; both axes stay fixed so the lines grow instead of the chart rescaling (plan 14, 3.5).

**Charts that animate between years always send the same number of series** (`pad_series()`); the others redraw whole.
- Why: echarts merges a redraw into the old chart and keeps series the new one leaves out.
- Evidence: before the fix, colouring the scatter by group left three island series behind (57 points for 38
  provinces), switching off the trend line left it drawn, and Compare kept provinces that were removed.
  `tools/series_check.R` now reads the series in the browser after each change.
- Plan 12 (3.1).

**Values sent to echarts are lists and unnamed.**
- Why: R sends a one-element vector as a single string and a named vector as an object.
- Evidence: one compared province reached the urban-rural chart as "DKI Jakarta" and was split into letters; the
  trend line reached the scatter as named objects and never drew from stage 4 to stage 6. Both are checked in
  `tools/series_check.R`.
- Plan 13 (3.1).

**One look for the Indonesia reference line**: ink, 2 px, dashed, bold label; fitted trend lines are solid.
- Why: the reference was grey and thin on several charts, and once the trend line drew, both were dashed.
- Evidence: on the ranking the line now runs over the bars with the values in a column to its right, so it never
  crosses a value; its label had been drawn below the canvas (at y = 766 on a 760 px canvas) since stage 3.
- Plan 13 (3.2).

## Layout and controls

**Menu names in Indonesian, matching the page titles** (Ringkasan, Bandingkan, Pola, Tipe Provinsi).
- Why: the English menu (plan 12, 3.5) opened pages titled in Indonesian ("Compare" opened "Bandingkan Provinsi"), which
  the group read as two languages for one thing; the audience reads Indonesian.
- T07-015, 9 December 2026.

**The year is a typed box with stacked triangles and a Putar button**, not a list of every year. The change scatter
uses two such boxes ("dari", "ke") instead of a list of year pairs.
- Why: the control must stay one box however many years the data holds, and accept the keyboard.
- Evidence: years outside the data snap to the nearest one (1999 to 2024, 2031 to 2026), observed in the browser and
  covered by `test_server.R`.
- Plans 11 (3.3), 13 (3.4).

**Rail 216 px, tabs centred, no line joining a tab to the page; no chosen-province block.**
- Why: the user disliked tabs fused to the page edge, found a wide rail empty, and found the chosen-province block a
  repeat of the Overview panel, which now holds the way back to Indonesia.
- Plans 11 (3.2), 13 (3.9, 3.10).

**Colour has jobs**: one hue per page, vermilion only for the chosen province, group colours (teal, violet, yellow) not
reused for islands. The ten most unequal provinces (10 lines, each named at its end) give every line its own colour from
`line_colors()`. The Overview trend (38 lines) draws every province as a thin grey line that takes its own colour while
hovered, with Indonesia and the chosen province as the strong lines.
- Why: colour that means two things on one chart misleads, and 38 colours cannot be told apart, so they added noise
  without telling a reader which line was which (T07-015, replacing the one-colour-per-line rule of T07-008 for that
  chart).
- Evidence: island and group colourings shared teal and violet until stage 5.
- `DESIGN.md`, plan 12 (3.6).

**A second click on the chosen province undoes the choice**, on any chart (`toggle_province()`); the Overview panel
also holds "Kembali ke Indonesia". On Clusters the highlighted group's button is filled and reads "Hapus sorotan", and the chosen
province's chip is filled with a vermilion edge; pressing either again undoes it. The Overview panel always renders: on a phone it stayed marked hidden after a
province was chosen on another page and never redrew (measured at 375 px, stuck for more than 20 seconds).

**Hidden radio inputs stay inside their labels** (`position: relative`).
- Why: clicking a strongest pair scrolled the whole layout and cut the page off until reload.
- Evidence: without the fix the document was 107 px taller than a 1366 x 700 window on Patterns; with it, 0.
  `tools/series_check.R` clicks every pair, chip and tab in that window.
- Plan 13 (3.1).

## How changes are proven

Every change is checked in the running app, not only by reading code:

| Check | What it proves |
|---|---|
| `dashboard/tests/test_analysis.R` | Analysis results equal the report's figures |
| `dashboard/tests/test_server.R` | Every page renders for every input combination (2672 outputs, 0 failures on 4 December) |
| `tools/series_check.R` | What the charts show in the browser, scroll stability, defaults (14 of 14) |
| `tools/overflow_check.R` | No text or control overflows at 1366, 1024 and 375 px |
| `dashboard/tests/bukti/` | Full-page screenshots for each stage |
