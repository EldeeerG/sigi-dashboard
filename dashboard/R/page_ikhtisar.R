# Ikhtisar: where inequality is high. One main leaf the visitor can show as a map, a ranking, a trend or a table;
# below it Indonesia, or the province chosen by search, map, ranking, trend or table, beside four key figures.

IK_VIEWS <- c("Peta" = "peta", "Urutan" = "urutan", "Tren" = "tren", "Tabel" = "tabel")
MAP_ZOOMS <- c(1, 1.8, 3, 5)

ikhtisar_ui <- function() {
  page_frame(
    "ikhtisar", textOutput("ik_title", inline = TRUE),
    controls = tagList(chip_input("ik_key", MAP_INDICATORS), year_input("ik_year")),
    tags$div(
      class = "ik-grid",
      tags$section(
        class = "leaf ik-main",
        tags$h2(class = "leaf-title", textOutput("ik_view_title", inline = TRUE)),
        tags$div(class = "ik-main-head", chip_input("ik_view", IK_VIEWS),
                 tags$div(class = "zoom", actionButton("ik_zoom_in", "+", `aria-label` = "Perbesar peta"),
                          actionButton("ik_zoom_out", "−", `aria-label` = "Perkecil peta"))),
        navset_hidden(
          id = "ik_views",
          nav_panel_hidden("peta", echarts4rOutput("ik_map", height = "420px"), uiOutput("ik_map_note")),
          nav_panel_hidden("urutan", echarts4rOutput("ik_rank", height = "760px")),
          nav_panel_hidden("tren", echarts4rOutput("ik_trend", height = "470px"),
                           tags$p(class = "prov-hint", "Klik garis untuk melihat satu provinsi; arahkan kursor untuk melihat namanya.")),
          nav_panel_hidden("tabel", reactable::reactableOutput("ik_table"),
                           tags$div(class = "ik-download", downloadButton("ik_download", "Unduh data (CSV)")))
        )
      ),
      tags$section(class = "leaf ik-prov",
                   tags$div(class = "prov-pick", selectizeInput("prov", NULL, choices = c("Cari provinsi" = "", PROVINCES),
                                                                width = "100%", options = list(placeholder = "Cari provinsi"))),
                   uiOutput("ik_prov")),
      tags$div(class = "ik-figs", uiOutput("ik_figs", class = "ik-figs-row"))
    )
  )
}

ikhtisar_server <- function(input, output, session, chosen) {
  key <- reactive(input$ik_key)
  year <- year_control(input, session, "ik_year")
  values <- reactive({
    d <- year_data(DATA, year())
    data.frame(nama = d$nama, value = d[[key()]])
  })
  ref <- reactive(indonesia_value(key(), year()))

  observeEvent(input$ik_view, nav_select("ik_views", input$ik_view, session = session))

  # Zoom steps for the map; dragging pans it. A small province is also one search away.
  zoom <- reactiveVal(1)
  observeEvent(input$ik_zoom_in, zoom(MAP_ZOOMS[min(length(MAP_ZOOMS), match(zoom(), MAP_ZOOMS) + 1)]))
  observeEvent(input$ik_zoom_out, zoom(MAP_ZOOMS[max(1, match(zoom(), MAP_ZOOMS) - 1)]))

  # No month in titles: each indicator keeps the same month every year, so the years compare like with like; the
  # months are named once in the page footer (plan 13, 3.3).
  output$ik_title <- renderText(paste(indicator(key())$short, year()))
  output$ik_view_title <- renderText({
    i <- indicator(key())
    switch(input$ik_view,
           peta = sprintf("Sebaran %s di 38 provinsi", i$short),
           urutan = "38 provinsi, dari nilai tertinggi",
           tren = if (year() == min(YEARS)) sprintf("%s 38 provinsi, %d", i$short, year())
                  else sprintf("%s 38 provinsi, %d sampai %d", i$short, min(YEARS), year()),
           tabel = sprintf("Semua indikator, %d", year()))
  })

  output$ik_map <- renderEcharts4r({
    map_chart(values(), key(), SG$ultra, map_range(DATA, key()), chosen(), zoom())
  }) |> bindCache(key(), year(), chosen(), zoom())
  output$ik_rank <- renderEcharts4r(rank_chart(values(), key(), chosen(), ref())) |> bindCache(key(), year(), chosen())
  # On a phone the end labels go on two lines so the lines keep most of the width; a hidden chart reports width 0.
  trend_narrow <- reactive({
    w <- session$clientData$output_ik_trend_width
    !is.null(w) && w > 0 && w < 520
  })
  output$ik_trend <- renderEcharts4r(trend_all_chart(key(), chosen(), trend_narrow(), year())) |>
    bindCache(key(), chosen(), trend_narrow(), year())
  output$ik_table <- reactable::renderReactable(province_table(year(), key()))
  # The cleaned data behind every chart, 38 provinces by 3 years (T07-015).
  output$ik_download <- downloadHandler(filename = "sigi-data-2024-2026.csv",
                                        content = function(file) file.copy("data/data_bersih.csv", file))
  # The button sits in the Tabel view, hidden at first; without this its link is never set and it serves the page.
  outputOptions(output, "ik_download", suspendWhenHidden = FALSE)
  # What the colours mean, under the map: darker is higher, one scale for all years, and for the Gini Ratio what 0
  # and 1 stand for (T07-015).
  output$ik_map_note <- renderUI(tags$p(class = "prov-hint", map_note(key())))

  observeEvent(input$ik_map_clicked_data, toggle_province(chosen, input$ik_map_clicked_data$name))
  observeEvent(input$ik_rank_clicked_data, toggle_province(chosen, input$ik_rank_clicked_data$value[[2]]))
  observeEvent(input$ik_trend_clicked_serie, toggle_province(chosen, input$ik_trend_clicked_serie))
  observeEvent(reactable::getReactableState("ik_table", "selected"), {
    row <- reactable::getReactableState("ik_table", "selected")
    if (length(row)) chosen(table_rows(year(), key())$Provinsi[row])
  })

  output$ik_prov <- renderUI({
    if (nzchar(chosen())) province_panel(chosen(), key(), year(), values()) else indonesia_panel(key(), year())
  })
  output$ik_figs <- renderUI(key_figures(year()))
}

# Every province as one bar, sorted by value, with Indonesia's figure as a line over the bars; when the indicator or
# year changes the bars slide to their new rank. The values stand in one column right of the longest bar, so the line
# (always shorter than the longest bar) never crosses them.
rank_chart <- function(values, key, chosen, ref) {
  i <- indicator(key)
  values <- values[order(values$nama), ]
  top <- max(values$value, na.rm = TRUE)
  # Room on the right for the value column only: 7 px per monospace character plus the gap, so short values (Gini
  # Ratio) leave the bars more width, which matters on a phone.
  right <- 16 + 7 * max(nchar(fmt_value(values$value, key)), na.rm = TRUE)
  e <- values |>
    e_charts(nama, dispose = FALSE) |>
    e_bar(value, name = i$short, realtimeSort = TRUE, barCategoryGap = "28%",
          markLine = list(silent = TRUE, symbol = "none", lineStyle = ref_line_style(),
                          # "start" is the top here (the axis runs downward); the bottom has no room left.
                          label = list(formatter = paste(ref$label, fmt_value(ref$value, key)), position = "start",
                                       color = SG$ink, fontWeight = 700, backgroundColor = SG$leaf, padding = c(1, 3)),
                          data = list(list(xAxis = ref$value)))) |>
    e_flip_coords() |>
    with_items(
      lapply(seq_len(nrow(values)), function(r) list(
        value = list(values$value[r], values$nama[r], fmt_value(values$value[r], key)),
        itemStyle = list(color = if (values$nama[r] == chosen) SG$verm else SG$ultra),
        # Tooltips do not read dimension templates such as {@teks}, so each bar carries its finished line.
        tooltip = list(formatter = paste0(values$nama[r], ": ", fmt_value(values$value[r], key)))
      )),
      dimensions = c("nilai", "nama", "teks"), encode = list(x = 0, y = 1)
    ) |>
    e_y_axis(inverse = TRUE, animationDuration = 300, animationDurationUpdate = 300,
             axisLabel = list(fontSize = 12, color = SG$ink)) |>
    e_x_axis(show = FALSE, max = "dataMax") |>
    e_grid(left = 176, right = right, top = 24, bottom = 0) |>
    e_legend(show = FALSE) |>
    e_tooltip(trigger = "item") |>
    sg_chart()
  # The value column: an invisible point per province at the longest bar's end, carrying the value as its label.
  e$x$opts$series[[2]] <- list(
    type = "scatter", name = "Nilai", symbolSize = 0, silent = TRUE, tooltip = list(show = FALSE),
    label = list(show = TRUE, position = "right", distance = 8, fontFamily = "JetBrains Mono, monospace", fontSize = 11,
                 color = SG$ink2),
    data = lapply(seq_len(nrow(values)), function(r) list(
      value = list(top, values$nama[r]), label = list(formatter = fmt_value(values$value[r], key))))
  )
  e
}

# All provinces over the years: thin lines for context, Indonesia dashed, the chosen province in vermilion. Hovering a
# line lifts it out of the bundle; clicking chooses that province.
# The lines run from the first year to `upto` (plan 14, 3.5), so Putar draws them a year at a time; the year axis and
# the value axis stay fixed, so the lines grow to the right instead of the chart rescaling.
trend_all_chart <- function(key, chosen, narrow = FALSE, upto = max(YEARS)) {
  i <- indicator(key)
  shown <- which(YEARS <= upto)
  line <- function(name, values, color, width, dashed = FALSE, label = FALSE, z = 1) list(
    type = "line", name = name, z = z, symbolSize = if (width > 2) 7 else 3, smooth = FALSE,
    lineStyle = list(color = color, width = width, type = if (dashed) "dashed" else "solid"),
    itemStyle = list(color = color),
    emphasis = list(focus = "series", lineStyle = list(width = max(width, 3))),
    endLabel = list(show = label, formatter = paste0(name, if (narrow) "\n" else " ", fmt_value(values[max(shown)], key)),
                    color = color, fontWeight = 700),
    data = lapply(shown, function(j) list(
      value = values[j], tooltip = list(formatter = sprintf("%s, %d: %s", name, YEARS[j], fmt_value(values[j], key)))))
  )
  # Thirty-eight colours cannot be told apart, so every province is a thin grey line that shows the overall direction,
  # takes its own colour while hovered, and Indonesia and the chosen province stay the strong lines (T07-015, which
  # replaces the one-colour-per-line rule of T07-008 for this chart).
  last <- year_data(DATA, max(YEARS))
  order_now <- last$nama[order(last[[key]])]
  colors <- setNames(line_colors(length(order_now)), order_now)
  grey <- mix_hex(SG$ink2, SG$leaf, 0.3)
  rows <- lapply(PROVINCES, function(p) {
    v <- vapply(YEARS, function(y) DATA[[key]][DATA$nama == p & DATA$tahun == y], 0)
    if (p == chosen) return(line(p, v, SG$verm, 4, label = TRUE, z = 4))
    s <- line(p, v, grey, 1.2)
    s$emphasis <- list(focus = "series", lineStyle = list(width = 3, color = colors[[p]]), itemStyle = list(color = colors[[p]]))
    s
  })
  nat <- vapply(YEARS, function(y) indonesia_value(key, y)$value, 0)
  series <- c(rows, list(line(indonesia_value(key, max(YEARS))$label, nat, SG$ink, 3, dashed = TRUE, label = TRUE, z = 3)))
  limits <- range(pretty(range(c(DATA[[key]], nat), na.rm = TRUE)))
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = 16, right = if (narrow) 104 else 190, top = 16, bottom = 28, containLabel = TRUE),
      xAxis = list(type = "category", data = as.character(YEARS), boundaryGap = FALSE),
      yAxis = list(type = "value", min = limits[1], max = limits[2], axisLabel = list(formatter = AXIS_NUMBER)),
      tooltip = list(trigger = "item"),
      legend = list(show = FALSE),
      series = series
    )) |>
    sg_chart()
}

# Every province with every indicator for the year; the chosen indicator comes first after the names and sorts the
# table. A click on a row chooses that province.
table_rows <- function(year, key) {
  d <- year_data(DATA, year)
  keys <- c(key, setdiff(COMPARE_KEYS, key))
  out <- data.frame(Provinsi = d$nama, Pulau = as.character(d$wilayah), d[keys], check.names = FALSE)
  out[order(-out[[key]], na.last = TRUE), ]
}

# Short headers with the full name in their tooltip, centred text, and widths that fit all eleven columns on a laptop
# (plan 14, T07-013). A click on a row chooses the province; the selection column itself is hidden. Indonesia is the
# footer row, so sorting never moves it: BPS national figures where they exist, else the 38-province average with a
# star.
# Long units (rupiah, years) move from the cells to the header, so every column fits.
TABLE_HEADERS <- c(gini_total = "Gini", gini_kota = "Gini kota", gini_desa = "Gini desa", persen_miskin = "Miskin",
                   pengeluaran_per_kapita = "Pengeluaran (ribu Rp)", ipm = "IPM", tpt = "Pengangguran",
                   rata_lama_sekolah = "Sekolah (tahun)")
TABLE_WIDTHS <- c(gini_total = 70, gini_kota = 74, gini_desa = 74, persen_miskin = 78, pengeluaran_per_kapita = 108,
                  ipm = 66, tpt = 124, rata_lama_sekolah = 84)
table_cell <- function(value, key) {
  if (is.na(value)) return("-")
  if (key %in% c("pengeluaran_per_kapita", "rata_lama_sekolah")) fmt_num(value, indicator(key)$decimals) else fmt_value(value, key)
}

province_table <- function(year, key) {
  rows <- table_rows(year, key)
  keys <- setdiff(names(rows), c("Provinsi", "Pulau"))
  header <- function(label, full) function(value) tags$span(title = full, label)
  national <- function(k) {
    ref <- indonesia_value(k, year)
    tags$span(title = if (ref$official) "Angka nasional BPS" else "Rata-rata 38 provinsi",
              paste0(table_cell(ref$value, k), if (!ref$official) "*"))
  }
  cols <- lapply(keys, function(k) reactable::colDef(
    footer = national(k),
    header = header(TABLE_HEADERS[[k]], indicator(k)$full), align = "center", minWidth = TABLE_WIDTHS[[k]],
    style = list(whiteSpace = "nowrap"),
    cell = function(value) table_cell(value, k),
    headerClass = if (k == key) "is-key", class = if (k == key) "is-key"
  ))
  names(cols) <- keys
  reactable::reactable(
    rows,
    columns = c(list(.selection = reactable::colDef(show = FALSE),
                     # The footer's first cell spans Provinsi and Pulau (equal widths), since reactable cannot merge
                     # footer cells; the Pulau footer stays empty underneath it.
                     Provinsi = reactable::colDef(minWidth = 145, sticky = "left", align = "center",
                                                  footer = tags$div(class = "foot-merge", "Indonesia",
                                                                    tags$small(class = "foot-note", "* rata-rata provinsi")),
                                                  cell = function(value) short_name(value), style = list(whiteSpace = "nowrap")),
                     Pulau = reactable::colDef(minWidth = 145, align = "center", style = list(whiteSpace = "nowrap"))),
                cols),
    pagination = FALSE, height = 470, highlight = TRUE, compact = TRUE,
    selection = "single", onClick = "select", defaultSortOrder = "desc",
    language = reactable::reactableLang(noData = "Tidak ada provinsi"),
    theme = reactable::reactableTheme(
      color = SG$ink, backgroundColor = SG$leaf, borderColor = SG$line, highlightColor = SG$ground,
      rowSelectedStyle = list(backgroundColor = mix_hex(SG$verm, SG$leaf, 0.12), boxShadow = paste("inset 3px 0 0", SG$verm)),
      headerStyle = list(fontWeight = 700, color = SG$ink2, borderBottom = paste("1.5px solid", SG$ink)),
      footerStyle = list(fontWeight = 700, color = SG$ink, borderTop = paste("1.5px solid", SG$ink), backgroundColor = SG$leaf)
    )
  )
}

# The chosen province with its value, rank, three other indicators and its group.
province_panel <- function(name, key, year, values) {
  i <- indicator(key)
  d <- year_data(DATA, year)
  row <- d[d$nama == name, ]
  rank <- match(name, values$nama[order(-values$value)])
  group <- OLAHAN$klaster$klaster[OLAHAN$klaster$nama == name]
  others <- setdiff(c("gini_total", "persen_miskin", "pengeluaran_per_kapita", "ipm"), key)
  tagList(
    tags$h2(class = "prov-name", name),
    value_figure(row[[key]], key),
    tags$p(class = "prov-rank", sprintf("%s, urutan %d dari 38", i$short, rank)),
    tags$dl(class = "prov-kv",
            unlist(lapply(others, function(k) list(tags$dt(indicator(k)$short), tags$dd(fmt_value(row[[k]], k)))),
                   recursive = FALSE)),
    tags$p(class = "prov-group", tags$span("Tipe"), group),
    # The way back to Indonesia sits with the province it leaves (plan 14, 3.4); the rail no longer repeats the panel.
    tags$div(class = "prov-actions", actionButton("ik_compare", "Bandingkan", class = "btn-hue"),
             actionButton("back_id", "Kembali ke Indonesia", class = "btn-back"))
  )
}

# Indonesia before any province is chosen: national figures where BPS has them, the provincial average elsewhere.
indonesia_panel <- function(key, year) {
  i <- indicator(key)
  ref <- indonesia_value(key, year)
  others <- setdiff(c("gini_total", "persen_miskin", "pengeluaran_per_kapita", "ipm"), key)
  tagList(
    tags$h2(class = "prov-name", "Indonesia"),
    value_figure(ref$value, key),
    tags$p(class = "prov-rank", if (ref$official) paste(i$short, "nasional") else paste(i$short, "rata-rata 38 provinsi")),
    tags$dl(class = "prov-kv",
            unlist(lapply(others, function(k) {
              r <- indonesia_value(k, year)
              list(tags$dt(indicator(k)$short, if (!r$official) tags$small("rata-rata provinsi")), tags$dd(fmt_value(r$value, k)))
            }), recursive = FALSE)),
    tags$p(class = "prov-hint", "Pilih provinsi di peta, urutan, atau kotak cari.")
  )
}

# Four facts for the year: the most unequal province, provinces above the national figure, and the two widest gaps.
# The national figure itself is already in the rail and, before a province is chosen, in the panel.
key_figures <- function(year) {
  nat <- NATIONAL[NATIONAL$tahun == year, ]
  d <- year_data(DATA, year)
  gaps <- gap_table(DATA, year)
  gap <- function(k) gaps[gaps$key == k, ]
  fig <- function(value, label) tags$div(class = "leaf fig", tags$div(class = "fig-value", value), tags$div(class = "fig-text", label))
  tagList(
    fig(fmt_value(max(d$gini_total), "gini_total"), sprintf("Gini Ratio tertinggi, %s", d$nama[which.max(d$gini_total)])),
    fig(sprintf("%d dari 38", sum(d$gini_total > nat$gini_total)), "provinsi lebih timpang dari angka nasional"),
    fig(sprintf("%s kali", fmt_num(gap("persen_miskin")$ratio, 1)),
        sprintf("penduduk miskin %s (tertinggi) dibanding %s (terendah)", gap("persen_miskin")$max_prov,
                short_name(gap("persen_miskin")$min_prov))),
    fig(sprintf("%s kali", fmt_num(gap("gini_total")$ratio, 1)),
        sprintf("Gini Ratio %s (tertinggi) dibanding %s (terendah)", gap("gini_total")$max_prov,
                short_name(gap("gini_total")$min_prov)))
  )
}

# The value in large type with its unit set small beside it ("Rp9.038" and "ribu"), so long values still fit the
# panel; values longer than five characters step down a size.
value_figure <- function(x, key) {
  i <- indicator(key)
  big <- paste0(i$prefix, fmt_num(x, i$decimals), if (i$suffix == "%") "%")
  unit <- trimws(paste(i$thousands, if (i$suffix != "%") i$suffix))
  tags$div(class = paste("prov-value", if (nchar(big) > 5) "is-long"), big,
           if (nzchar(unit)) tags$span(class = "prov-unit", unit))
}

# The sentence under the map (T07-015).
map_note <- function(key) {
  i <- indicator(key)
  if (key != "gini_total") {
    return(sprintf("%s: makin gelap makin tinggi. Skala warna sama untuk %d sampai %d.", i$short, min(YEARS), max(YEARS)))
  }
  sprintf("Gini Ratio bernilai 0 (merata) sampai 1 (timpang): makin gelap makin timpang. Skala warna sama untuk %d sampai %d.",
          min(YEARS), max(YEARS))
}
