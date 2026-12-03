# Data the pages share, read once per R process. Shiny sources R/ alphabetically before app.R and in an environment
# that functions in R/ can see; app.R's own top level is not, so the shared objects live here, after data.R.

DATA <- load_data("data/data_bersih.csv")
NATIONAL <- load_national("data/nasional.csv")
OLAHAN <- load_olahan("data/olahan")
YEARS <- sort(unique(DATA$tahun))
PROVINCES <- sort(unique(DATA$nama))
# Compare opens with the highest and the lowest Gini Ratio of the last year; Indonesia is drawn beside them anyway.
COMPARE_DEFAULT <- local({
  d <- year_data(DATA, max(YEARS))
  d$nama[c(which.max(d$gini_total), which.min(d$gini_total))]
})
