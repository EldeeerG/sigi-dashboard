# What the site shows for Indonesia: BPS's national figure where the data has one (Gini Ratio and poverty), otherwise
# the average of the 38 provinces, labelled as such (plan 11, open question 4).
indonesia_value <- function(key, year) {
  if (key %in% names(NATIONAL)) {
    return(list(value = NATIONAL[[key]][NATIONAL$tahun == year], official = TRUE, label = "Indonesia"))
  }
  list(value = mean(year_data(DATA, year)[[key]], na.rm = TRUE), official = FALSE, label = "Rata-rata provinsi")
}

# Axis numbers in Indonesian format (decimal comma, thousands dot). The one piece of JavaScript in the app, allowed by
# the user for number formatting only (plan 11, open question 3).
AXIS_NUMBER <- htmlwidgets::JS("function (v) { return v.toLocaleString('id-ID'); }")

# One look for every Indonesia reference line: ink, 2 px, dashed (plan 13, 3.2).
ref_line_style <- function() list(color = SG$ink, type = "dashed", width = 2)
