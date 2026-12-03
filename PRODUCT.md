# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

R Shiny with bslib, deployed to shinyapps.io and run locally for the live demo. Every line of project code is R (user
constraint); R packages may supply the presentation layer: echarts4r for the charts and the map (plan 10).
Submitted files are limited to .R and .csv, so the logo is SVG written in R.

## Users

Members of the public (citizens, journalists, students) who want to see how their province compares. Most arrive by
scanning a QR code on a printed A3 poster, often on a phone. The course examiner sees the site during a live demo on a
laptop and projector on 10 December 2026. Readers who want methods, tests and processing steps read the written report;
the site does not serve them.

## Product Purpose

An interactive dashboard on consumption inequality (BPS Gini Ratio) across Indonesia's 38 provinces, 2024-2026, with
poverty, unemployment, schooling, spending and human development alongside. Four pages answer four questions: where
inequality is high (Ikhtisar), how provinces compare (Bandingkan), whether islands differ and which indicators move
with inequality (Pola), and which provinces form groups (Kelompok). Success: a visitor finds their province within
seconds and learns something by clicking, not by reading.

## Positioning

It separates two things public discussion merges: inequality inside a province (Gini Ratio) and the gap between
provinces (poverty, spending, schooling). The headline finding, computed from the data, is that the most unequal
province is not the poorest one (DKI Jakarta has the highest Gini Ratio, 0,435, with 3,96% poor; Papua Tengah has the
most poor, 30,41%, with a Gini Ratio of 0,315).

## Operating Context

Data: BPS tables (Susenas March for Gini Ratio and poverty, Sakernas February for unemployment, annual HDI components),
province boundaries from Badan Informasi Geospasial. Analysis results (ANOVA by region, multiple regression, k-means
with three clusters) are computed once by a script and read by the app. The site sits beside a written report and a
printed poster that use the same numbers.

## Capabilities and Constraints

Four pages. A province chosen anywhere (search, map click, chart click) follows the visitor through every page. Each
page has at least one interaction that changes more than one chart at once. Switching indicator or year animates the
map and charts instead of redrawing them. Must run without internet during the demo.

Constraints confirmed by the user on 3 December 2026:
- A dashboard, not a report: no methods, limitations, processing steps, model diagnostics or glossary on the site.
- At most 60 words per page outside axis labels, province names and numbers; one finding title per chart, no paragraphs;
  test statistics live in tooltips.
- A bold design with a real logo; generous padding; no full-width rules; deliberate placement.
- Navigation in a side rail; no team names, student numbers, course codes or academic framing; no "label · label"
  strings; no text that repeats what a chart already shows.

## Brand Commitments

Site name: SIGI (Sebaran Indeks Gini Indonesia), chosen by the user on 3 December 2026 (plan 11). It replaces Lorenz,
which the user found foreign. The public link is sigi-id.shinyapps.io/indonesia (`sigi` was taken), with no course or group code in it; it is
printed as a QR code on the poster, so it cannot change after the poster is printed.

Every page ends with "© 2026 SIGI. Data: BPS; Gini Ratio dan kemiskinan per Maret, TPT per Februari.", linking to
bps.go.id, like any public data site; the survey list per indicator lives in the report (plans 12 and 13). Titles and
labels carry no month, because each indicator keeps the same month every year. The browser tab shows the rail logo. Menu names are English (Overview, Compare, Patterns, Clusters); everything else
on the site is Indonesian.

## Evidence on Hand

dashboard/data/data_bersih.csv (114 rows), dashboard/data/nasional.csv, dashboard/data/batas_provinsi_big_2024.csv,
analysis functions in dashboard/R/analysis.R with tests. No photographs, testimonials, or partner claims exist and none
may be invented.

## Product Principles

- Show, then let the visitor click; text only where a chart cannot speak.
- Every number shown is computed from the data and matches the report and poster.
- One province follows the visitor through every page.
- Say a thing once.
- Neutral toward the provinces it describes; no alarm colour on poor regions.

## Accessibility & Inclusion

Readable on a phone from a poster QR code and on a classroom projector; values never conveyed by colour alone; every
chart interaction also reachable by search or keyboard.
