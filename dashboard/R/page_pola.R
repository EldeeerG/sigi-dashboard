# Pola: explore how indicators move together. The visitor picks any two indicators and how to colour the provinces;
# every result is stated in plain words, with test statistics in tooltips (plan 11 section 3.6).

POLA_VARS <- c("gini_total", "persen_miskin", "pengeluaran_per_kapita", "ipm", "tpt", "rata_lama_sekolah")
AXIS_CHOICES <- setNames(c("gini_total", "gini_kota", "gini_desa", "persen_miskin", "pengeluaran_per_kapita", "ipm", "tpt",
                           "rata_lama_sekolah"),
                         c("Gini Ratio", "Gini Ratio kota", "Gini Ratio desa", "Penduduk miskin", "Pengeluaran per kapita",
                           "IPM", "Pengangguran", "Lama sekolah"))

pola_ui <- function() {
  page_frame(
    "pola", "Pola ketimpangan",
    controls = year_input("pl_year"),
    tags$div(
      class = "pl-grid",
      tags$section(
        class = "leaf pl-explore",
        tags$h2(class = "leaf-title", "Jelajahi hubungan dua indikator"),
        tags$div(class = "explore-controls",
                 tags$div(class = "pick-small", selectInput("pl_x", "Sumbu mendatar", AXIS_CHOICES, "persen_miskin", selectize = FALSE)),
                 tags$div(class = "pick-small", selectInput("pl_y", "Sumbu tegak", AXIS_CHOICES, "gini_total", selectize = FALSE)),
                 tags$div(class = "pick-small", tags$label("Warna titik"), chip_input("pl_color", c("Pulau" = "pulau", "Tipe provinsi" = "kelompok"))),
                 checkboxInput("pl_fit", "Garis tren", TRUE)),
        tags$div(class = "explore-body",
                 echarts4rOutput("pl_scatter", height = "460px"),
                 tags$aside(class = "explore-side",
                            uiOutput("pl_relation"),
                            tags$h3("Pasangan paling kuat"),
                            uiOutput("pl_pairs")))
      ),
      tags$section(class = "leaf pl-island",
                   tags$h2(class = "leaf-title", "Gini Ratio provinsi menurut pulau"),
                   uiOutput("pl_anova"),
                   echarts4rOutput("pl_island", height = "380px")),
      tags$section(class = "leaf pl-reg",
                   tags$h2(class = "leaf-title", "Faktor yang berkaitan dengan ketimpangan"),
                   uiOutput("pl_reg_text"),
                   echarts4rOutput("pl_reg", height = "240px")),
      tags$section(class = "leaf pl-change",
                   tags$h2(class = "leaf-title", textOutput("pl_change_title", inline = TRUE)),
                   uiOutput("pl_change_names"),
                   # Two year boxes rather than a list of year pairs, so the control holds however many years the data
                   # covers (plan 14, 3.4).
                   tags$div(class = "span-pick", tags$span("dari"), year_input("pl_from", YEARS[length(YEARS) - 1], play = FALSE),
                            tags$span("ke"), year_input("pl_to", max(YEARS), play = FALSE)),
                   echarts4rOutput("pl_change", height = "400px")),
      tags$section(class = "leaf pl-urban",
                   tags$h2(class = "leaf-title", textOutput("pl_urban_title", inline = TRUE)),
                   echarts4rOutput("pl_urban", height = "400px")),
      tags$section(class = "leaf pl-bump",
                   tags$h2(class = "leaf-title", "Sepuluh provinsi paling timpang, 2024-2026"),
                   echarts4rOutput("pl_bump", height = "420px")),
      tags$section(class = "leaf pl-trend",
                   tags$h2(class = "leaf-title", textOutput("pl_trend_title", inline = TRUE)),
                   echarts4rOutput("pl_trend", height = "420px"))
    )
  )
}

pola_server <- function(input, output, session, chosen) {
  year <- year_control(input, session, "pl_year")
  axes <- reactive(c(x = input$pl_x, y = input$pl_y))
  island <- reactiveVal("")

  output$pl_scatter <- renderEcharts4r(scatter_chart(year(), axes(), chosen(), island(), input$pl_color, input$pl_fit)) |>
    bindCache(year(), axes(), chosen(), island(), input$pl_color, input$pl_fit)
  observeEvent(input$pl_scatter_clicked_data, {
    name <- input$pl_scatter_clicked_data$name
    toggle_province(chosen, name)
  })
  output$pl_relation <- renderUI(relation_text(year(), axes(), input$pl_fit))

  # The strongest pairs for the year; choosing one puts it on the scatter.
  output$pl_pairs <- renderUI(strong_pairs(year()))
  observeEvent(input$pl_pair, {
    xy <- strsplit(input$pl_pair, "|", fixed = TRUE)[[1]]
    updateSelectInput(session, "pl_x", selected = xy[1])
    updateSelectInput(session, "pl_y", selected = xy[2])
  })

  output$pl_anova <- renderUI(anova_sentence(year()))
  # Island names fit side by side only when the chart is wide; a hidden chart reports width 0 and draws wide.
  narrow <- reactive({
    w <- session$clientData$output_pl_island_width
    !is.null(w) && w > 0 && w < 520
  })
  output$pl_island <- renderEcharts4r(island_chart(year(), chosen(), island(), narrow())) |>
    bindCache(year(), chosen(), island(), narrow())
  # A click on an island's average filters the scatter to that island; a second click clears it.
  observeEvent(input$pl_island_clicked_data, {
    d <- input$pl_island_clicked_data
    if (identical(input$pl_island_clicked_serie, "Rata-rata")) island(if (identical(island(), d$name)) "" else d$name)
    else toggle_province(chosen, d$name)
  })

  output$pl_reg_text <- renderUI(regression_text(year()))
  output$pl_reg <- renderEcharts4r(regression_chart(year())) |> bindCache(year())

  # Poverty change against Gini change between two years; the quadrant "poverty down, Gini up" answers part of
  # research question 1 (plan 14, 3.3).
  from <- year_control(input, session, "pl_from", YEARS[length(YEARS) - 1])
  to <- year_control(input, session, "pl_to", max(YEARS))
  span <- reactive(c(from(), to()))
  output$pl_change_title <- renderText(change_title(span()))
  output$pl_change_names <- renderUI(change_names(span()))
  # While the first year is not before the second, the title asks for that and the chart keeps the last valid pair.
  output$pl_change <- renderEcharts4r({
    req(span()[1] < span()[2])
    change_chart(span(), chosen())
  }) |> bindCache(span(), chosen())
  observeEvent(input$pl_change_clicked_data, {
    name <- input$pl_change_clicked_data$name
    toggle_province(chosen, name)
  })

  # Urban against rural Gini Ratio per island (plan 14, 3.2); a click on an island filters the scatter like the island
  # chart does.
  output$pl_urban_title <- renderText(urban_title(year()))
  output$pl_urban <- renderEcharts4r(urban_chart(year(), island())) |> bindCache(year(), island())
  observeEvent(input$pl_urban_clicked_data, {
    w <- input$pl_urban_clicked_data$name
    if (w %in% REGIONS) island(if (identical(island(), w)) "" else w)
  })

  output$pl_bump <- renderEcharts4r(bump_chart(chosen())) |> bindCache(chosen())
  observeEvent(input$pl_bump_clicked_serie, {
    toggle_province(chosen, input$pl_bump_clicked_serie)
  })

  # Mean Gini Ratio per island over the years (T07-014); a click on an island's line filters the scatter.
  output$pl_trend_title <- renderText(island_trend_title())
  output$pl_trend <- renderEcharts4r(island_trend_chart(island())) |> bindCache(island())
  observeEvent(input$pl_trend_clicked_serie, {
    w <- input$pl_trend_clicked_serie
    if (w %in% REGIONS) island(if (identical(island(), w)) "" else w)
  })
}

# A step of each indicator that a reader can picture, for sentences like "tiap 1 poin persen lebih tinggi".
indicator_step <- function(key) {
  switch(key,
         gini_total = , gini_kota = , gini_desa = list(size = 0.01, label = "0,01 poin"),
         persen_miskin = , tpt = list(size = 1, label = "1 poin persen"),
         rata_lama_sekolah = list(size = 1, label = "1 tahun"),
         ipm = list(size = 1, label = "1 poin"),
         pengeluaran_per_kapita = list(size = 1000, label = "Rp1 juta"))
}

strength_word <- function(r) {
  a <- abs(r)
  if (a < 0.3) "lemah" else if (a < 0.5) "sedang" else "kuat"
}

# The relationship on the scatter in plain words: direction, strength and whether it is more than chance; with the
# trend line on, how much the vertical indicator moves per step of the horizontal one.
relation_text <- function(year, axes, fit) {
  x <- axes[["x"]]
  y <- axes[["y"]]
  if (x == y) return(tags$p(class = "finding", "Pilih dua indikator yang berbeda."))
  d <- year_data(DATA, year)
  ok <- complete.cases(d[[x]], d[[y]])
  t <- cor.test(d[[x]][ok], d[[y]][ok])
  r <- unname(t$estimate)
  xs <- tolower_first(indicator(x)$short)
  ys <- tolower_first(indicator(y)$short)
  stats <- sprintf("r = %s; %s; %d provinsi", fmt_num(r, 2), fmt_p(t$p.value), sum(ok))
  first <- if (abs(r) < 0.1) {
    sprintf("Tidak ada pola yang jelas antara %s dan %s.", xs, ys)
  } else {
    sprintf("Provinsi dengan %s lebih tinggi cenderung punya %s lebih %s. Hubungannya %s dan %s.", xs, ys,
            if (r > 0) "tinggi" else "rendah", strength_word(r),
            if (t$p.value < 0.05) "nyata secara statistik" else "belum nyata secara statistik")
  }
  slope <- NULL
  if (isTRUE(fit)) {
    b <- unname(coef(lm(d[[y]][ok] ~ d[[x]][ok]))[2])
    s <- indicator_step(x)
    i <- indicator(y)
    slope <- sprintf("Garis tren: tiap %s lebih tinggi %s, %s rata-rata %s %s.", xs, s$label, ys,
                     if (b * s$size > 0) "naik" else "turun",
                     paste0(fmt_num(abs(b * s$size), i$decimals + 1), if (i$suffix == "%") " poin persen" else ""))
  }
  tagList(tags$p(class = "finding", title = stats, first), if (!is.null(slope)) tags$p(class = "finding-sub", slope))
}

# The five strongest correlations among the six main indicators, as choices that open the pair on the scatter.
strong_pairs <- function(year) {
  k <- OLAHAN$korelasi[OLAHAN$korelasi$tahun == year, ]
  k <- k[match(k$x, POLA_VARS) < match(k$y, POLA_VARS), ]
  k <- head(k[order(-abs(k$r)), ], 5)
  names <- vapply(seq_len(nrow(k)), function(i) {
    sprintf("%s dan %s: %s, %s", indicator(k$x[i])$short, tolower_first(indicator(k$y[i])$short),
            strength_word(k$r[i]), if (k$r[i] > 0) "searah" else "berlawanan")
  }, "")
  tags$div(class = "pair-list", radioButtons("pl_pair", NULL, choiceNames = names,
                                             choiceValues = paste(k$x, k$y, sep = "|"), selected = character(0)))
}

# Islands avoid the group colours (teal, violet, yellow) and vermilion, which marks the chosen province.
island_colors <- function() setNames(c(SG$ultra, SG$orange, SG$grass, SG$sienna, SG$ink2, SG$rose), REGIONS)

anova_sentence <- function(year) {
  a <- OLAHAN$anova[OLAHAN$anova$tahun == year, ]
  pairs <- OLAHAN$anova_pasangan[OLAHAN$anova_pasangan$tahun == year, ]
  top <- a[which.max(a$mean), ]
  test <- sprintf("Uji ANOVA: F(%d; %d) = %s; %s", top$df1, top$df2, fmt_num(top$f, 2), fmt_p(top$p))
  text <- if (nrow(pairs) == 0 || top$p >= 0.05) {
    sprintf("Rata-rata tertinggi di %s (%s), tetapi beda antarpulau tidak nyata.", top$wilayah, fmt_value(top$mean, "gini_total"))
  } else {
    lower <- pairs$lower[pairs$higher == top$wilayah]
    sprintf("%s rata-rata paling timpang (%s); bedanya dengan %s nyata.", top$wilayah, fmt_value(top$mean, "gini_total"),
            paste(lower, collapse = " dan "))
  }
  tags$p(class = "finding", title = test, text)
}

# Every province as a dot over its island, with the island average as a wide bar the visitor can click.
island_chart <- function(year, chosen, island, narrow = FALSE) {
  d <- year_data(DATA, year)
  a <- OLAHAN$anova[OLAHAN$anova$tahun == year, ]
  colors <- island_colors()
  nat <- indonesia_value("gini_total", year)$value
  dots <- lapply(seq_len(nrow(d)), function(r) {
    picked <- d$nama[r] == chosen
    list(name = d$nama[r], value = list(as.character(d$wilayah[r]), d$gini_total[r]),
         symbolSize = if (picked) 18 else 11,
         itemStyle = list(color = if (picked) SG$verm else colors[[as.character(d$wilayah[r])]],
                          opacity = if (nzchar(island) && d$wilayah[r] != island) 0.25 else 0.9),
         tooltip = list(formatter = sprintf("%s: %s", d$nama[r], fmt_value(d$gini_total[r], "gini_total"))))
  })
  means <- lapply(REGIONS, function(w) {
    m <- a$mean[a$wilayah == w]
    r <- a[a$wilayah == w, ]
    list(name = w, value = list(w, m), tooltip = list(formatter = sprintf("Rata-rata %s: %s (selang kepercayaan 95%%: %s sampai %s)",
                                                                          w, fmt_value(m, "gini_total"), fmt_value(r$lower, "gini_total"),
                                                                          fmt_value(r$upper, "gini_total"))))
  })
  # The 95% confidence interval of each island mean as a vertical line through its bar, as in the report (T07-015);
  # "-" breaks the line between islands.
  ci <- unlist(lapply(REGIONS, function(w) {
    r <- a[a$wilayah == w, ]
    list(list(w, r$lower), list(w, r$upper), "-")
  }), recursive = FALSE)
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = if (narrow) 30 else 8, right = 8, top = 12, bottom = 8, containLabel = TRUE),
      xAxis = list(type = "category", data = REGIONS, jitter = 34, jitterOverlap = FALSE,
                   axisLabel = if (narrow) list(interval = 0, fontSize = 11, color = SG$ink, rotate = 40)
                   else list(interval = 0, fontSize = 11, color = SG$ink, width = 90, overflow = "break")),
      yAxis = list(type = "value", min = 0.2, max = 0.45, axisLabel = list(formatter = AXIS_NUMBER)),
      tooltip = list(trigger = "item"),
      series = list(
        list(type = "scatter", name = "Provinsi", data = dots,
             markLine = reference_line("yAxis", nat, paste("Indonesia", fmt_value(nat, "gini_total")), "insideStartTop")),
        list(type = "scatter", name = "Rata-rata", data = means, symbol = "rect", symbolSize = c(46, 4), z = 3,
             itemStyle = list(color = SG$ink), cursor = "pointer"),
        list(type = "line", name = "Selang 95%", data = ci, symbol = "none", silent = TRUE, z = 2,
             lineStyle = list(color = SG$ink, width = 2), tooltip = list(show = FALSE))
      )
    )) |>
    sg_chart()
}

# Two indicators against each other for one year, coloured by island or by group, with Indonesia's figures as a
# crosshair and an optional least-squares line. The year sits large behind the points and changes as it plays.
scatter_chart <- function(year, axes, chosen, island, color_by = "pulau", fit = TRUE) {
  # Round axis ends, so the first and last ticks are numbers a reader would write.
  pad <- function(v) range(pretty(range(DATA[[v]], na.rm = TRUE)))
  d <- year_data(DATA, year)
  x <- axes[["x"]]
  y <- axes[["y"]]
  d$grup <- if (identical(color_by, "kelompok")) OLAHAN$klaster$klaster[match(d$nama, OLAHAN$klaster$nama)] else as.character(d$wilayah)
  colors <- if (identical(color_by, "kelompok")) group_colors() else island_colors()
  series <- lapply(names(colors), function(g) {
    rows <- d[d$grup == g & !is.na(d[[x]]) & !is.na(d[[y]]), ]
    list(type = "scatter", name = g,
         itemStyle = list(color = colors[[g]], opacity = 0.9),
         data = lapply(seq_len(nrow(rows)), function(r) {
           picked <- rows$nama[r] == chosen
           faded <- nzchar(island) && as.character(rows$wilayah[r]) != island
           c(list(name = rows$nama[r], value = c(rows[[x]][r], rows[[y]][r]), symbolSize = if (picked) 22 else 14,
                  tooltip = list(formatter = sprintf("%s<br>%s: %s<br>%s: %s", rows$nama[r], indicator(x)$short,
                                                   fmt_value(rows[[x]][r], x), indicator(y)$short, fmt_value(rows[[y]][r], y)))),
             if (faded) list(itemStyle = list(opacity = 0.15)),
             if (picked) list(itemStyle = list(color = SG$verm, borderColor = SG$ink, borderWidth = 2),
                              label = list(show = TRUE, formatter = rows$nama[r], position = "top", color = SG$ink, fontWeight = 700,
                                           # Near either edge the name runs inward, so it is never cut off.
                                           align = edge_align(rows[[x]][r], pad(x)))))
         }))
  })
  rx <- indonesia_value(x, year)
  ry <- indonesia_value(y, year)
  series[[1]]$markLine <- list(silent = TRUE, symbol = "none", lineStyle = ref_line_style(),
                                data = list(ref_mark("xAxis", rx, x), ref_mark("yAxis", ry, y)))
  ok <- complete.cases(d[[x]], d[[y]])
  # Six point slots (islands use six, groups three) and one line slot, so a redraw never leaves old series behind. The
  # trend line is solid so it does not read as the dashed Indonesia crosshair.
  trend <- list()
  if (isTRUE(fit) && x != y) {
    # unname: coef() names its values, and named vectors reach echarts as objects instead of number pairs.
    b <- unname(coef(lm(d[[y]][ok] ~ d[[x]][ok])))
    xr <- range(d[[x]][ok])
    trend <- list(c(xr[1], b[1] + b[2] * xr[1]), c(xr[2], b[1] + b[2] * xr[2]))
  }
  series <- c(pad_series(series, 6),
              list(list(type = "line", name = "Garis tren", data = trend, symbol = "none", silent = TRUE, z = 1,
                        tooltip = list(show = FALSE), lineStyle = list(color = SG$ink2, width = 2))))

  e_charts(dispose = FALSE) |>
    e_list(list(
      graphic = list(list(type = "text", left = "center", top = "middle", z = 0, silent = TRUE,
                          style = list(text = as.character(year), fontSize = 150, fontWeight = 800,
                                       fontFamily = "Archivo Narrow, sans-serif", fill = mix_hex(SG$grass, SG$leaf, 0.12)))),
      legend = list(top = 0, left = 0, itemWidth = 12, itemHeight = 12, textStyle = list(fontSize = 12),
                    data = as.list(names(colors))),
      grid = list(left = 36, right = 24, top = 48, bottom = 36, containLabel = TRUE),
      xAxis = list(type = "value", min = pad(x)[1], max = pad(x)[2], name = indicator(x)$short, nameLocation = "middle",
                   nameGap = 30, axisLabel = list(formatter = AXIS_NUMBER), splitLine = list(show = FALSE),
                   nameTextStyle = list(fontWeight = 700, color = SG$ink)),
      yAxis = list(type = "value", min = pad(y)[1], max = pad(y)[2], name = indicator(y)$short, nameLocation = "middle",
                   nameGap = 46, nameRotate = 90, axisLabel = list(formatter = AXIS_NUMBER),
                   nameTextStyle = list(fontWeight = 700, color = SG$ink)),
      tooltip = list(trigger = "item"),
      series = series
    )) |>
    sg_chart()
}

# Multiple regression, one sentence per factor: what a step of the factor goes with when the others are held equal.
regression_text <- function(year) {
  r <- OLAHAN$regresi[OLAHAN$regresi$tahun == year, ]
  r <- r[order(r$p), ]
  lines <- vapply(seq_len(nrow(r)), function(i) {
    k <- r$key[i]
    s <- indicator_step(k)
    if (r$p[i] >= 0.05) return(sprintf("%s: tidak terlihat hubungan yang nyata.", indicator(k)$short))
    sprintf("Tiap %s lebih tinggi %s, Gini Ratio rata-rata %s %s.", tolower_first(indicator(k)$short), s$label,
            if (r$estimate[i] > 0) "naik" else "turun", fmt_num(abs(r$estimate[i] * s$size), 3))
  }, "")
  tagList(
    tags$p(class = "finding", sprintf("Empat faktor ini bersama-sama menjelaskan %s%% perbedaan Gini Ratio antarprovinsi.",
                                      fmt_num(100 * r$r2[1], 0))),
    tags$ul(class = "reg-lines", lapply(seq_along(lines), function(i) {
      tags$li(class = if (r$p[i] >= 0.05) "is-faint", title = sprintf("koefisien %s; %s", coef_text(r$key[i], r$estimate[i]), fmt_p(r$p[i])),
              lines[i])
    }))
  )
}

# A coefficient per step a reader can picture (Rp1 juta of spending, 1 point of poverty): per thousand rupiah the
# spending coefficient printed as +0,0000 and read as zero (T07-015).
coef_text <- function(key, estimate) {
  s <- indicator_step(key)
  sprintf("%s per %s", fmt_signed(estimate * s$size, 3), s$label)
}

# Standardised effects, faded where the effect is not significant, so the sentences have a picture of their size.
regression_chart <- function(year) {
  r <- OLAHAN$regresi[OLAHAN$regresi$tahun == year, ]
  r <- r[order(-r$beta), ]
  labels <- vapply(r$key, function(k) indicator(k)$short, "")
  bars <- lapply(seq_len(nrow(r)), function(i) {
    sig <- r$p[i] < 0.05
    list(value = r$beta[i],
         itemStyle = list(color = mix_hex(if (r$beta[i] > 0) SG$grass else SG$sienna, SG$leaf, if (sig) 1 else 0.3)),
         label = list(show = TRUE, position = if (r$beta[i] > 0) "right" else "left", color = SG$ink2,
                      formatter = if (!sig) "tidak nyata" else if (r$beta[i] > 0) "naik" else "turun"),
         tooltip = list(formatter = sprintf("%s: koefisien %s, %s", labels[[i]], coef_text(r$key[i], r$estimate[i]), fmt_p(r$p[i]))))
  })
  lim <- max(abs(c(OLAHAN$regresi$beta_low, OLAHAN$regresi$beta_high)))
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = 8, right = 8, top = 8, bottom = 8, containLabel = TRUE),
      xAxis = list(type = "value", min = -lim, max = lim, axisLabel = list(show = FALSE),
                   splitLine = list(show = FALSE), axisLine = list(show = FALSE)),
      yAxis = list(type = "category", data = unname(labels), inverse = TRUE, axisLine = list(show = FALSE), axisTick = list(show = FALSE),
                   axisLabel = list(fontSize = 12, color = SG$ink)),
      tooltip = list(trigger = "item"),
      series = list(list(type = "bar", data = bars, barWidth = 16,
                         markLine = list(silent = TRUE, symbol = "none", label = list(show = FALSE),
                                         lineStyle = list(color = SG$ink, type = "solid", width = 1),
                                         data = list(list(xAxis = 0)))))
    )) |>
    sg_chart()
}

# Rank of the ten most unequal provinces of the last year, plus the chosen province, over all years (1 = most unequal).
bump_chart <- function(chosen) {
  ranks <- do.call(rbind, lapply(YEARS, function(y) {
    d <- year_data(DATA, y)
    data.frame(nama = d$nama, tahun = y, rank = rank(-d$gini_total, ties.method = "min"), value = d$gini_total)
  }))
  last <- ranks[ranks$tahun == max(YEARS), ]
  lead <- union(last$nama[order(last$rank)][1:10], if (nzchar(chosen)) chosen)
  # Ten different colours in rank order, so neighbouring lines differ most; vermilion for the chosen province.
  colors <- setNames(line_colors(length(lead)), lead)
  series <- lapply(lead, function(p) {
    r <- ranks[ranks$nama == p, ]
    r <- r[order(r$tahun), ]
    color <- if (p == chosen) SG$verm else colors[[p]]
    list(type = "line", name = p, z = if (p == chosen) 4 else 2, symbolSize = 8, labelLayout = list(moveOverlap = "shiftY"),
         lineStyle = list(width = if (p == chosen) 4 else 2.5, color = color),
         itemStyle = list(color = color),
         emphasis = list(focus = "series", lineStyle = list(width = 4)),
         endLabel = list(show = TRUE, formatter = sprintf("%d %s", r$rank[nrow(r)], p), color = if (p == chosen) SG$verm else SG$ink,
                         fontSize = 12),
         data = lapply(seq_len(nrow(r)), function(i) list(
           value = r$rank[i],
           tooltip = list(formatter = sprintf("%s, %d: urutan %d (%s)", p, r$tahun[i], r$rank[i], fmt_value(r$value[i], "gini_total")))
         )))
  })
  low <- max(unlist(lapply(series, function(s) vapply(s$data, function(p) p$value, 0))))
  # Redrawn whole: the chosen province adds an eleventh line, and the chart does not change with the year.
  e_charts(dispose = TRUE) |>
    e_list(list(
      grid = list(left = 40, right = 200, top = 12, bottom = 28),
      xAxis = list(type = "category", data = as.character(YEARS), boundaryGap = FALSE,
                   axisLabel = list(fontSize = 13, color = SG$ink)),
      yAxis = list(type = "value", inverse = TRUE, min = 1, max = low, minInterval = 1,
                   axisLabel = list(fontSize = 12, color = SG$muted)),
      tooltip = list(trigger = "item"),
      legend = list(show = FALSE),
      series = series
    )) |>
    sg_chart()
}

# A labelled reference line for markLine: `axis` is "xAxis" or "yAxis".
reference_line <- function(axis, value, label, position = "insideEndTop") {
  list(silent = TRUE, symbol = "none", lineStyle = ref_line_style(),
       label = list(formatter = label, position = position, color = SG$ink, fontWeight = 700, fontSize = 11,
                    backgroundColor = SG$leaf, padding = c(1, 3)),
       data = list(setNames(list(value), axis)))
}

# One arm of the Indonesia crosshair on the scatter, labelled with its value.
ref_mark <- function(axis, ref, key) {
  c(setNames(list(ref$value), axis),
    list(label = list(formatter = paste(ref$label, fmt_value(ref$value, key)), position = "insideEndTop", color = SG$ink,
                      fontWeight = 700, fontSize = 11, backgroundColor = SG$leaf, padding = c(1, 3))))
}

change_title <- function(span) {
  if (span[1] >= span[2]) return("Pilih tahun awal yang lebih dulu dari tahun akhir")
  ch <- change_between(DATA, span[1], span[2])
  n <- sum(ch$d_miskin < 0 & ch$d_gini > 0, na.rm = TRUE)
  if (n == 0) return(sprintf("Tidak ada provinsi yang kemiskinannya turun sementara Gini Ratio-nya naik, %d ke %d",
                             span[1], span[2]))
  sprintf("%d provinsi kemiskinannya turun tetapi Gini Ratio-nya naik, %d ke %d", n, span[1], span[2])
}

# Each province as a point: how much its poverty rate and its Gini Ratio changed between two years. The upper left
# quadrant (poverty down, Gini up) is shaded and its provinces are named; Indonesia is the diamond.
change_chart <- function(span, chosen = "") {
  ch <- change_between(DATA, span[1], span[2])
  ch <- ch[complete.cases(ch$d_miskin, ch$d_gini), ]
  odd <- ch$d_miskin < 0 & ch$d_gini > 0
  nat_from <- NATIONAL[NATIONAL$tahun == span[1], ]
  nat_to <- NATIONAL[NATIONAL$tahun == span[2], ]
  nat <- c(nat_to$persen_miskin - nat_from$persen_miskin, nat_to$gini_total - nat_from$gini_total)
  xlim <- range(pretty(c(ch$d_miskin, nat[1], 0)))
  ylim <- range(pretty(c(ch$d_gini, nat[2], 0)))
  point <- function(r) {
    picked <- ch$nama[r] == chosen
    c(list(name = ch$nama[r], value = c(ch$d_miskin[r], ch$d_gini[r]),
           tooltip = list(formatter = sprintf("%s<br>Penduduk miskin %s poin persen<br>Gini Ratio %s", ch$nama[r],
                                              fmt_signed(ch$d_miskin[r], 2), fmt_signed(ch$d_gini[r], 3)))),
      if (picked) list(itemStyle = list(color = SG$verm, borderColor = SG$ink, borderWidth = 2), symbolSize = 16),
      if (picked) list(label = list(show = TRUE, position = "right", formatter = short_name(ch$nama[r]), fontSize = 11,
                                    fontWeight = 700, color = SG$verm)))
  }
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = 40, right = 24, top = 16, bottom = 40, containLabel = TRUE),
      xAxis = list(type = "value", min = xlim[1], max = xlim[2], name = "Perubahan penduduk miskin (poin persen)",
                   nameLocation = "middle", nameGap = 28, axisLabel = list(formatter = AXIS_NUMBER),
                   splitLine = list(show = FALSE), nameTextStyle = list(fontWeight = 700, color = SG$ink)),
      yAxis = list(type = "value", min = ylim[1], max = ylim[2], name = "Perubahan Gini Ratio", nameLocation = "middle",
                   nameGap = 50, nameRotate = 90, axisLabel = list(formatter = AXIS_NUMBER),
                   nameTextStyle = list(fontWeight = 700, color = SG$ink)),
      tooltip = list(trigger = "item"),
      series = list(
        list(type = "scatter", name = "Provinsi lain", symbolSize = 10, z = 2,
             itemStyle = list(color = mix_hex(SG$ink, SG$leaf, 0.3)),
             data = lapply(which(!odd), point),
             markArea = list(silent = TRUE, itemStyle = list(color = mix_hex(SG$grass, SG$leaf, 0.12)),
                             label = list(show = TRUE, position = "insideTopLeft", color = SG$ink2, fontSize = 11,
                                          formatter = "Kemiskinan turun, Gini Ratio naik"),
                             data = list(list(list(xAxis = xlim[1], yAxis = 0), list(xAxis = 0, yAxis = ylim[2])))),
             markLine = list(silent = TRUE, symbol = "none", label = list(show = FALSE),
                             lineStyle = list(color = SG$ink, type = "solid", width = 1),
                             data = list(list(xAxis = 0), list(yAxis = 0)))),
        list(type = "scatter", name = "Kemiskinan turun, Gini Ratio naik", symbolSize = 12, z = 3,
             itemStyle = list(color = SG$ink),
             data = lapply(which(odd), point)),
        list(type = "scatter", name = "Indonesia", symbol = "diamond", symbolSize = 15, z = 4,
             itemStyle = list(color = SG$leaf, borderColor = SG$ink, borderWidth = 2),
             label = list(show = TRUE, position = "left", formatter = "Indonesia", fontWeight = 700, color = SG$ink,
                          fontSize = 11),
             data = list(list(name = "Indonesia", value = nat,
                              tooltip = list(formatter = sprintf("Indonesia<br>Penduduk miskin %s poin persen<br>Gini Ratio %s",
                                                                 fmt_signed(nat[1], 2), fmt_signed(nat[2], 3))))))
      )
    )) |>
    sg_chart()
}

# The provinces in the shaded quadrant, named once under the title: labels on the points crowd near zero.
change_names <- function(span) {
  if (span[1] >= span[2]) return(NULL)
  ch <- change_between(DATA, span[1], span[2])
  odd <- sort(ch$nama[ch$d_miskin < 0 & ch$d_gini > 0])
  if (length(odd) == 0) return(NULL)
  tags$p(class = "finding-sub", paste0(paste(short_name(odd), collapse = ", "), "."))
}

urban_title <- function(year) {
  u <- urban_rural_by_island(DATA, year)
  reversed <- u$wilayah[u$selisih < 0]
  if (length(reversed) == 0) return(sprintf("Di keenam pulau Gini Ratio kota lebih tinggi dari desa, %d", year))
  sprintf("Di %d pulau Gini Ratio kota lebih tinggi dari desa; %s sebaliknya, %d", sum(u$selisih > 0),
          paste(reversed, collapse = " dan "), year)
}

# Mean urban (filled dot) and rural (ring) Gini Ratio per island, joined by a line in the island's colour, largest
# urban lead on top. The x range covers every year, so playing the years moves the dots.
urban_chart <- function(year, island = "") {
  u <- urban_rural_by_island(DATA, year)
  colors <- island_colors()
  all <- do.call(rbind, lapply(YEARS, function(y) urban_rural_by_island(DATA, y)))
  r <- range(c(all$kota, all$desa))
  island_series <- lapply(REGIONS, function(w) {
    row <- u[u$wilayah == w, ]
    faded <- nzchar(island) && island != w
    # The lower value's label sits left of its dot and the higher one's right, so labels stay on the island's row.
    low <- if (row$desa <= row$kota) "desa" else "kota"
    point <- function(v, where, symbol) list(
      name = w, value = list(v, w), symbol = symbol,
      label = list(show = TRUE, position = if (where == low) "left" else "right", distance = 10, fontSize = 11,
                   color = SG$ink2,
                   formatter = paste(where, fmt_value(v, "gini_kota"))),
      tooltip = list(formatter = sprintf("%s, %s: %s", w, where, fmt_value(v, "gini_kota"))))
    list(type = "line", name = w, symbolSize = 14, z = 3,
         lineStyle = list(width = 4, color = colors[[w]], opacity = if (faded) 0.25 else 1),
         itemStyle = list(color = colors[[w]], borderWidth = 3, opacity = if (faded) 0.25 else 1),
         data = list(point(row$desa, "desa", "emptyCircle"), point(row$kota, "kota", "circle")))
  })
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = 8, right = 24, top = 16, bottom = 28, containLabel = TRUE),
      # One step of 0,05 of room on the left, so the label left of the lowest dot clears the island names.
      xAxis = list(type = "value", min = floor(r[1] * 20) / 20 - 0.05, max = ceiling(r[2] * 20) / 20,
                   axisLabel = list(formatter = AXIS_NUMBER)),
      yAxis = list(type = "category", data = as.list(u$wilayah), inverse = TRUE, axisLine = list(show = FALSE),
                   axisTick = list(show = FALSE), axisLabel = list(fontSize = 12, color = SG$ink)),
      tooltip = list(trigger = "item"),
      legend = list(show = FALSE),
      series = island_series
    )) |>
    sg_chart()
}

island_trend_title <- function() {
  g <- gini_by_island(DATA)
  first <- g[g$tahun == min(YEARS), ]
  last <- g[g$tahun == max(YEARS), ]
  last <- last[match(first$wilayah, last$wilayah), ]
  rose <- first$wilayah[last$gini >= first$gini]
  span <- sprintf("%d ke %d", min(YEARS), max(YEARS))
  if (length(rose) == 0) return(paste("Rata-rata Gini Ratio provinsi turun di keenam pulau,", span))
  sprintf("Rata-rata Gini Ratio provinsi turun di %d pulau; %s tidak, %s", nrow(first) - length(rose),
          paste(rose, collapse = " dan "), span)
}

# One line per island (mean of its provinces) in the island colours, and Indonesia (BPS) as the reference line. Redrawn
# whole: it does not change with the year.
island_trend_chart <- function(island = "") {
  g <- gini_by_island(DATA)
  colors <- island_colors()
  years <- as.character(YEARS)
  line <- function(name, values, color, faded = FALSE, ref = FALSE, note = "") list(
    type = "line", name = name, symbolSize = 8, z = if (ref) 4 else 2,
    lineStyle = if (ref) ref_line_style() else list(width = 3, color = color, opacity = if (faded) 0.25 else 1),
    itemStyle = list(color = color, opacity = if (faded) 0.25 else 1),
    emphasis = list(focus = "series"),
    endLabel = list(show = TRUE, formatter = name, color = if (ref) SG$ink else SG$ink2, fontSize = 12,
                    fontWeight = if (ref) 700 else 400),
    labelLayout = list(moveOverlap = "shiftY"),
    data = lapply(seq_along(YEARS), function(j) list(
      value = values[j],
      tooltip = list(formatter = sprintf("%s, %d: %s%s", name, YEARS[j], fmt_value(values[j], "gini_total"), note))))
  )
  series <- lapply(REGIONS, function(w) {
    v <- g$gini[g$wilayah == w][match(YEARS, g$tahun[g$wilayah == w])]
    line(w, v, colors[[w]], faded = nzchar(island) && island != w, note = " (rata-rata provinsi)")
  })
  nat <- vapply(YEARS, function(y) indonesia_value("gini_total", y)$value, 0)
  series <- c(series, list(line("Indonesia", nat, SG$ink, ref = TRUE)))
  e_charts(dispose = TRUE) |>
    e_list(list(
      grid = list(left = 8, right = 140, top = 16, bottom = 28, containLabel = TRUE),
      xAxis = list(type = "category", data = years, boundaryGap = FALSE, axisLabel = list(fontSize = 13, color = SG$ink)),
      yAxis = list(type = "value", scale = TRUE, axisLabel = list(formatter = AXIS_NUMBER, color = SG$muted)),
      tooltip = list(trigger = "item"),
      legend = list(show = FALSE),
      series = series
    )) |>
    sg_chart()
}

# Text alignment for a label over a point: right-aligned near the right end of the axis, left-aligned near the left.
edge_align <- function(value, limits) {
  at <- (value - limits[1]) / diff(limits)
  if (at > 0.75) "right" else if (at < 0.25) "left" else "center"
}
