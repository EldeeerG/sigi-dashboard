# Renders every output of the four pages for every combination of inputs a visitor can reach and fails on any error
# (plan 11, T04-007). Clicks are simulated by setting the click inputs echarts4r and reactable send. Running it also
# fills the disk cache, so run it before a deploy.
# Run from the project root: Rscript dashboard/tests/test_server.R

suppressPackageStartupMessages(library(shiny))
setwd("dashboard")
app <- shinyAppDir(".")
# testServer() does not see objects defined while the app is loaded, so the shared code is sourced here as well.
suppressPackageStartupMessages({ library(bslib); library(echarts4r) })
for (f in list.files("R", full.names = TRUE)) source(f)

failures <- character()
checked <- 0L

testServer(app, {
  check <- function(names, context) for (name in names) {
    checked <<- checked + 1L
    tryCatch(output[[name]], error = function(e) {
      failures <<- c(failures, sprintf("%s [%s]: %s", name, context, conditionMessage(e)))
    })
  }
  expect_chosen <- function(name, context) {
    if (!identical(chosen(), name)) failures <<- c(failures, sprintf("%s did not choose %s", context, name))
  }
  ik <- c("ik_title", "ik_view_title", "ik_map", "ik_map_note", "ik_rank", "ik_trend", "ik_table", "ik_prov", "ik_figs")
  bd <- c("bd_pos_title", "bd_pos", "bd_trend_title", "bd_trend", "bd_kd_title", "bd_kd")
  pl <- c("pl_scatter", "pl_relation", "pl_pairs", "pl_anova", "pl_island", "pl_reg_text", "pl_reg", "pl_bump",
          "pl_change_title", "pl_change_names", "pl_change", "pl_urban_title", "pl_urban", "pl_trend_title", "pl_trend")
  all_outputs <- c(ik, bd, pl, "kl_map")
  last <- max(YEARS)

  session$setInputs(page = "ikhtisar", prov = "", ik_key = "gini_total", ik_year = last, ik_view = "peta",
                    bd_prov = COMPARE_DEFAULT, bd_year = last, bd_key = "gini_total",
                    pl_year = last, pl_x = "persen_miskin", pl_y = "gini_total", pl_color = "pulau", pl_fit = TRUE,
                    pl_from = YEARS[length(YEARS) - 1], pl_to = last)
  check(all_outputs, "start")

  # Ikhtisar: every indicator and year, for Indonesia and for a Javan and a Papuan province.
  for (k in MAP_INDICATORS) for (y in YEARS) for (p in c("", "DKI Jakarta", "Papua Tengah")) {
    chosen(p)
    session$setInputs(ik_key = k, ik_year = y)
    check(ik, paste(k, y, p))
  }
  chosen("")
  session$setInputs(ik_key = "gini_total", ik_year = last)

  # Putar on each page: start, let it run past the last year, start again and pause.
  for (id in c("ik_year", "bd_year", "pl_year")) {
    button <- paste0(id, "_play")
    do.call(session$setInputs, setNames(list(1L), button))
    session$elapse(1200 * length(YEARS) + 500)
    do.call(session$setInputs, setNames(list(2L), button))
    do.call(session$setInputs, setNames(list(3L), button))
    # The triangles past either end, then typed years: half typed, before the data, after it, not a whole number.
    for (press in 1:4) do.call(session$setInputs, setNames(list(press), paste0(id, "_down")))
    for (press in 1:4) do.call(session$setInputs, setNames(list(press), paste0(id, "_up")))
    for (typed in list(20, 1999, 2031, 2024.6, NA, last)) do.call(session$setInputs, setNames(list(typed), id))
  }
  check(all_outputs, "after the year controls")

  # Every view and every map zoom step, including presses past either end.
  for (v in IK_VIEWS) session$setInputs(ik_view = v)
  for (i in seq_len(length(MAP_ZOOMS) + 1)) {
    session$setInputs(ik_zoom_in = i)
    check("ik_map", paste("zoom in", i))
  }
  for (i in seq_len(length(MAP_ZOOMS) + 1)) {
    session$setInputs(ik_zoom_out = i)
    check("ik_map", paste("zoom out", i))
  }

  # Every province chosen once, on every output that follows the chosen province.
  for (p in PROVINCES) {
    chosen(p)
    check(c("ik_map", "ik_rank", "ik_trend", "ik_prov", "bd_pos", "bd_trend", "bd_kd", "pl_island",
            "pl_scatter", "pl_bump", "kl_map"), p)
  }

  # Every way in to a province, and the way back to Indonesia.
  session$setInputs(prov = "Bali")
  expect_chosen("Bali", "search box")
  session$setInputs(back_id = 1)
  expect_chosen("", "back button")
  session$setInputs(ik_map_clicked_data = list(name = "Aceh"))
  expect_chosen("Aceh", "map click")
  # A second click on the chosen province undoes the choice; a click elsewhere chooses again.
  session$setInputs(ik_map_clicked_data = list(name = "Aceh", again = TRUE))
  expect_chosen("", "second click on the chosen province")
  session$setInputs(ik_map_clicked_data = list(name = "Aceh"))
  expect_chosen("Aceh", "map click after undo")
  session$setInputs(ik_rank_clicked_data = list(value = list(0.3, "Riau", "0,301")))
  expect_chosen("Riau", "ranking click")
  session$setInputs(ik_trend_clicked_serie = "Papua")
  expect_chosen("Papua", "trend click")
  session$setInputs(ik_trend_clicked_serie = "Indonesia")
  expect_chosen("Papua", "trend click on the Indonesia line")
  session$setInputs(ik_table__reactable__selected = 2L)
  expect_chosen(table_rows(last, "gini_total")$Provinsi[2], "table row")
  session$setInputs(bd_pos_clicked_data = list(name = "Maluku"))
  expect_chosen("Maluku", "position click")
  session$setInputs(pl_scatter_clicked_data = list(name = "Jambi"))
  expect_chosen("Jambi", "scatter click")
  session$setInputs(pl_island_clicked_serie = "Provinsi", pl_island_clicked_data = list(name = "Lampung"))
  expect_chosen("Lampung", "island dot click")
  session$setInputs(pl_bump_clicked_serie = "Jawa Barat")
  expect_chosen("Jawa Barat", "bump click")
  session$setInputs(kl_map_clicked_data = list(name = "Banten"))
  expect_chosen("Banten", "group map click")
  for (i in seq_along(PROVINCES)) {
    do.call(session$setInputs, setNames(list(1L), paste0("kl_m_", i)))
    expect_chosen(PROVINCES[i], "member chip")
  }
  session$setInputs(ik_compare = 1)
  chosen("")

  # Bandingkan: one, two and three provinces, every year and trend indicator.
  for (sel in list("Aceh", c("DKI Jakarta", "Papua Tengah"), c("Bali", "Papua", "Riau"))) for (y in YEARS) {
    session$setInputs(bd_prov = sel, bd_year = y)
    check(c("bd_pos_title", "bd_pos", "bd_kd_title", "bd_kd"), paste(paste(sel, collapse = "+"), y))
    for (k in MAP_INDICATORS) {
      session$setInputs(bd_key = k)
      check(c("bd_trend_title", "bd_trend"), paste(paste(sel, collapse = "+"), k))
    }
  }

  # Pola: every year, every pair of axes in both colourings and with and without the trend line, every island filter.
  for (y in YEARS) {
    session$setInputs(pl_year = y)
    check(pl, y)
    for (x in AXIS_CHOICES) for (v in AXIS_CHOICES) for (col in c("pulau", "kelompok")) for (fit in c(TRUE, FALSE)) {
      session$setInputs(pl_x = x, pl_y = v, pl_color = col, pl_fit = fit)
      check(c("pl_scatter", "pl_relation"), paste(y, x, v, col, fit))
    }
    session$setInputs(pl_x = "persen_miskin", pl_y = "gini_total", pl_color = "pulau", pl_fit = TRUE)
    for (w in REGIONS) for (click in 1:2) {
      session$setInputs(pl_island_clicked_serie = "Rata-rata", pl_island_clicked_data = list(name = w, click = click))
      check(c("pl_island", "pl_scatter"), paste(y, w, click))
    }
  }
  session$setInputs(pl_pair = "ipm|rata_lama_sekolah")

  # Patterns, plan 14: every year pair of the change chart, clicks on a changed province and on an island row.
  # Every pair of years, including the same year and a reversed pair, which keep the last valid chart.
  for (f in YEARS) for (t in YEARS) {
    session$setInputs(pl_from = f, pl_to = t)
    check(c("pl_change_title", "pl_change_names"), paste(f, t))
    if (f < t) check("pl_change", paste(f, t))
  }
  session$setInputs(pl_from = YEARS[length(YEARS) - 1], pl_to = last)
  session$setInputs(pl_change_clicked_data = list(name = "Jambi"))
  expect_chosen("Jambi", "change chart click")
  for (w in REGIONS) {
    session$setInputs(pl_urban_clicked_data = list(name = w))
    check(c("pl_urban", "pl_scatter"), paste("urban", w))
  }
  # Island trend (T07-014): each island line filters the scatter, a second click clears it, Indonesia does nothing.
  for (w in c(REGIONS, "Indonesia")) for (click in 1:2) {
    session$setInputs(pl_trend_clicked_serie = w, pl_trend_clicked_data = list(click = click))
    check(c("pl_trend", "pl_scatter", "pl_urban"), paste("trend", w, click))
  }

  # Kelompok: each group highlighted, then cleared by a second press.
  for (i in seq_along(GROUP_POLICY)) for (press in 1:2) {
    do.call(session$setInputs, setNames(list(press), paste0("kl_pick_", i)))
    check("kl_map", paste("group", i, press))
  }
})

cat(checked, "outputs rendered,", length(failures), "failures\n")
if (length(failures)) {
  writeLines(unique(failures))
  quit(status = 1)
}
