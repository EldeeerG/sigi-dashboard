# Bandingkan: up to three provinces side by side, with Indonesia as the reference. The globally chosen province is
# always in vermilion; the others take ink, teal and sienna in the order they were picked.

COMPARE_KEYS <- c("gini_total", "gini_kota", "gini_desa", "persen_miskin", "pengeluaran_per_kapita", "ipm", "tpt",
                  "rata_lama_sekolah")

bandingkan_ui <- function() {
  page_frame(
    "bandingkan", "Bandingkan provinsi",
    controls = tagList(
      tags$div(class = "bd-pick", selectizeInput("bd_prov", NULL, choices = PROVINCES, selected = COMPARE_DEFAULT,
                                                 multiple = TRUE, width = "100%", options = list(maxItems = 3))),
      year_input("bd_year")
    ),
    tags$div(
      class = "bd-grid",
      tags$section(class = "leaf bd-pos",
                   tags$h2(class = "leaf-title", textOutput("bd_pos_title", inline = TRUE)),
                   echarts4rOutput("bd_pos", height = "430px"),
                   tags$div(class = "axis-ends", tags$span("terendah"), tags$span("tertinggi"))),
      tags$section(class = "leaf bd-trend",
                   tags$div(class = "leaf-head", tags$h2(class = "leaf-title", textOutput("bd_trend_title", inline = TRUE)),
                            tags$div(class = "pick-small", selectInput("bd_key", NULL, MAP_INDICATORS, width = "220px", selectize = FALSE))),
                   echarts4rOutput("bd_trend", height = "320px")),
      tags$section(class = "leaf bd-kd",
                   tags$h2(class = "leaf-title", textOutput("bd_kd_title", inline = TRUE)),
                   echarts4rOutput("bd_kd", height = "320px"))
    )
  )
}

bandingkan_server <- function(input, output, session, chosen) {
  # A province chosen anywhere else becomes the first one compared.
  observeEvent(chosen(), {
    req(nzchar(chosen()))
    updateSelectizeInput(session, "bd_prov", selected = head(unique(c(chosen(), input$bd_prov)), 3))
  })
  picked <- reactive({
    p <- input$bd_prov
    if (length(p) == 0) COMPARE_DEFAULT[1] else p
  })
  year <- year_control(input, session, "bd_year")
  key <- reactive(input$bd_key)

  output$bd_pos_title <- renderText(sprintf("Di mana posisinya di antara 38 provinsi, %d", year()))
  output$bd_pos <- renderEcharts4r(position_chart(picked(), year(), chosen())) |> bindCache(picked(), year(), chosen())

  output$bd_trend_title <- renderText(paste0(indicator(key())$short, ", 2024-2026"))
  # On a narrow chart the province names move to a legend and the line ends carry only the value.
  narrow <- reactive({
    w <- session$clientData$output_bd_trend_width
    !is.null(w) && w > 0 && w < 520
  })
  output$bd_trend <- renderEcharts4r(trend_chart(picked(), key(), narrow(), chosen())) |>
    bindCache(picked(), key(), narrow(), chosen())

  output$bd_kd_title <- renderText(sprintf("Gini Ratio kota dan desa, %d", year()))
  output$bd_kd <- renderEcharts4r(kota_desa_chart(picked(), year(), chosen())) |> bindCache(picked(), year(), chosen())

  observeEvent(input$bd_pos_clicked_data, {
    name <- input$bd_pos_clicked_data$name
    toggle_province(chosen, name)
  })
}

# Each indicator as a row from the lowest province (left) to the highest (right) over all three years, so moving the
# year moves the dots. Grey dots are all 38 provinces; the compared ones are drawn on top in their colours. The right
# edge gives how many times the highest province is the lowest: the gap between provinces of research question 1
# (plan 14, 3.1). The two provinces are named in the tooltips of the end dots.
position_chart <- function(picked, year, chosen = "") {
  colors <- compare_colors(picked, chosen)
  d <- year_data(DATA, year)
  labels <- vapply(COMPARE_KEYS, function(k) indicator(k)$short, "")
  scale01 <- function(k, v) {
    r <- range(DATA[[k]], na.rm = TRUE)
    (v - r[1]) / diff(r)
  }
  point <- function(k, name) {
    v <- d[[k]][d$nama == name]
    if (is.na(v)) return(NULL)
    rank <- sum(d[[k]] > v, na.rm = TRUE) + 1
    list(name = name, value = list(scale01(k, v), labels[[k]]),
         tooltip = list(formatter = sprintf("%s<br>%s: %s, urutan %d dari %d", name, labels[[k]], fmt_value(v, k), rank,
                                            sum(!is.na(d[[k]])))))
  }
  everyone <- unlist(lapply(COMPARE_KEYS, function(k) lapply(d$nama, function(n) point(k, n))), recursive = FALSE)
  # Indonesia on each row as an ink diamond: the national figure where BPS has one, the provincial average elsewhere.
  indonesia <- lapply(COMPARE_KEYS, function(k) {
    ref <- indonesia_value(k, year)
    list(name = ref$label, value = list(scale01(k, ref$value), labels[[k]]),
         tooltip = list(formatter = sprintf("%s<br>%s: %s", ref$label, labels[[k]], fmt_value(ref$value, k))))
  })
  ratios <- vapply(COMPARE_KEYS, function(k) {
    sprintf("%s kali", fmt_num(max(d[[k]], na.rm = TRUE) / min(d[[k]], na.rm = TRUE), 1))
  }, "")
  series <- c(
    list(list(type = "scatter", name = "38 provinsi", data = Filter(Negate(is.null), everyone), symbolSize = 9,
              itemStyle = list(color = mix_hex(SG$ink, SG$leaf, 0.18)), z = 1)),
    list(list(type = "scatter", name = "Indonesia", data = indonesia, symbol = "diamond", symbolSize = 14, z = 2,
              itemStyle = list(color = SG$leaf, borderColor = SG$ink, borderWidth = 2))),
    lapply(seq_along(picked), function(i) list(
      type = "scatter", name = picked[i], symbolSize = 17, z = 3,
      itemStyle = list(color = colors[i], borderColor = SG$leaf, borderWidth = 2),
      data = Filter(Negate(is.null), lapply(COMPARE_KEYS, function(k) point(k, picked[i])))
    ))
  )
  e_charts(dispose = FALSE) |>
    e_list(list(
      legend = list(top = 0, left = 0, itemWidth = 12, itemHeight = 12, textStyle = list(fontSize = 13),
                    data = as.list(c("38 provinsi", "Indonesia", picked))),
      grid = list(left = 8, right = 16, top = 40, bottom = 8, containLabel = TRUE),
      xAxis = list(type = "value", min = -0.03, max = 1.03, axisLabel = list(show = FALSE), splitLine = list(show = FALSE)),
      yAxis = list(
        list(type = "category", data = unname(labels), inverse = TRUE,
             axisLabel = list(fontSize = 13, color = SG$ink), axisLine = list(show = FALSE),
             splitLine = list(show = TRUE, lineStyle = list(color = SG$line))),
        list(type = "category", data = as.list(unname(ratios)), inverse = TRUE, position = "right",
             axisLabel = list(fontSize = 13, fontWeight = 700, color = SG$ink), axisLine = list(show = FALSE),
             axisTick = list(show = FALSE), splitLine = list(show = FALSE))
      ),
      tooltip = list(trigger = "item"),
      series = pad_series(series, 2 + 3)
    )) |>
    sg_chart()
}

# One line per compared province over the years, with Indonesia (or the provincial average) dashed for reference.
trend_chart <- function(picked, key, narrow = FALSE, chosen = "") {
  colors <- compare_colors(picked, chosen)
  i <- indicator(key)
  line <- function(name, values, color, dashed = FALSE) list(
    type = "line", name = name, symbolSize = 9, lineStyle = list(width = 3, color = color, type = if (dashed) "dashed" else "solid"),
    itemStyle = list(color = color),
    # One label per line, at its end, with the last value; labels that would collide are moved apart.
    endLabel = list(show = TRUE, formatter = if (narrow) fmt_value(values[length(values)], key)
                    else paste(short_name(name), fmt_value(values[length(values)], key)), color = color,
                    fontWeight = 600),
    labelLayout = list(moveOverlap = "shiftY", hideOverlap = TRUE),
    data = lapply(seq_along(YEARS), function(j) list(
      value = values[j], tooltip = list(formatter = sprintf("%s, %d: %s", name, YEARS[j], fmt_value(values[j], key))),
      # The first year carries its value on the left, so each line shows where it started and where it ended.
      label = list(show = j == 1, position = "left", formatter = fmt_value(values[j], key), color = color, fontSize = 11)
    ))
  )
  series <- lapply(seq_along(picked), function(p) {
    v <- vapply(YEARS, function(y) DATA[[key]][DATA$nama == picked[p] & DATA$tahun == y], 0)
    line(picked[p], v, colors[p])
  })
  nat <- vapply(YEARS, function(y) indonesia_value(key, y)$value, 0)
  series <- c(series, list(line(indonesia_value(key, max(YEARS))$label, nat, SG$ink, dashed = TRUE)))
  # Redrawn whole: the series follow the picked provinces, and the chart does not change with the year.
  e_charts(dispose = TRUE) |>
    e_list(list(
      grid = list(left = if (narrow) 52 else 72, right = if (narrow) 60 else 210, top = if (narrow) 56 else 16, bottom = 32),
      xAxis = list(type = "category", data = as.character(YEARS), boundaryGap = FALSE),
      yAxis = list(type = "value", scale = TRUE, axisLabel = list(show = FALSE), splitLine = list(show = FALSE)),
      tooltip = list(trigger = "item"),
      legend = list(show = narrow, top = 0, left = 0, itemWidth = 14, itemHeight = 8, textStyle = list(fontSize = 12)),
      series = series
    )) |>
    sg_chart()
}

# Urban and rural Gini Ratio as a dumbbell per province: a filled dot for the city, a ring for the village.
kota_desa_chart <- function(picked, year, chosen = "") {
  colors <- compare_colors(picked, chosen)
  d <- year_data(DATA, year)
  rows <- d[match(picked, d$nama), ]
  r <- range(c(DATA$gini_kota, DATA$gini_desa), na.rm = TRUE)
  series <- unlist(lapply(seq_along(picked), function(p) {
    kota <- rows$gini_kota[p]
    desa <- rows$gini_desa[p]
    tip <- function(where, v) sprintf("%s, %s: %s", picked[p], where, if (is.na(v)) "tidak ada daerah perdesaan" else fmt_value(v, "gini_kota"))
    pts <- Filter(Negate(is.null), list(
      if (!is.na(desa)) list(value = list(desa, short_name(picked[p])), symbol = "emptyCircle", tooltip = list(formatter = tip("desa", desa)),
                             label = list(show = TRUE, position = "top", distance = 8, formatter = paste("desa", fmt_value(desa, "gini_desa")), color = SG$ink2, fontSize = 11)),
      list(value = list(kota, short_name(picked[p])), symbol = "circle", tooltip = list(formatter = tip("kota", kota)),
           label = list(show = TRUE, position = "bottom", distance = 8, formatter = paste("kota", fmt_value(kota, "gini_kota")), color = SG$ink2, fontSize = 11))
    ))
    list(list(type = "line", name = picked[p], data = pts, symbolSize = 16, lineStyle = list(width = 4, color = colors[p]),
              itemStyle = list(color = colors[p], borderWidth = 3)))
  }), recursive = FALSE)
  # as.list: one picked province would otherwise reach echarts as a string, read letter by letter.
  e_charts(dispose = FALSE) |>
    e_list(list(
      grid = list(left = 8, right = 24, top = 8, bottom = 32, containLabel = TRUE),
      xAxis = list(type = "value", min = floor(r[1] * 20) / 20, max = ceiling(r[2] * 20) / 20,
                   axisLabel = list(show = FALSE)),
      yAxis = list(type = "category", data = as.list(short_name(picked)), inverse = TRUE, axisLine = list(show = FALSE),
                   axisLabel = list(fontSize = 13, color = SG$ink)),
      tooltip = list(trigger = "item"),
      legend = list(show = FALSE),
      series = pad_series(series, 3, "line")
    )) |>
    sg_chart()
}

# Vermilion for the chosen province wherever it sits in the list; the others take the compare colours in order.
compare_colors <- function(picked, chosen) {
  out <- rep(NA_character_, length(picked))
  out[picked == chosen] <- SG$verm
  out[is.na(out)] <- COMPARE_COLORS[seq_len(sum(is.na(out)))]
  out
}
