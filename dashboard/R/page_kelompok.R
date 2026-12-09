# Kelompok: the three province groups from k-means (computed by tools/precompute.R). Each group's leaf shows the five
# indicators the groups were formed from; its button highlights the members on the map, and a member chip chooses it.

# One sentence per group, shortened from the policy lines agreed for the report (plan 03 section 5.2).
GROUP_POLICY <- c(
  "Banyak warga miskin" = "Utamakan pengentasan kemiskinan dan akses sekolah dasar sampai menengah.",
  "Makmur tapi timpang" = "Utamakan pemerataan pengeluaran dan lapangan kerja.",
  "Lebih merata" = "Jaga capaian dan pantau anggota yang Gini Ratio-nya di atas angka nasional."
)

# No alarm colour on the poorest group (PRODUCT.md): teal, the page violet, and chrome yellow.
group_colors <- function() setNames(c(SG$teal, SG$violet, SG$yellow), names(GROUP_POLICY))

kelompok_ui <- function() {
  page_frame(
    "kelompok", "Tiga tipe provinsi",
    tags$div(
      class = "kl-grid",
      tags$section(class = "leaf kl-map", tags$h2(class = "leaf-title", "Peta tiga tipe provinsi"),
                   echarts4rOutput("kl_map", height = "400px")),
      tags$div(class = "kl-groups", group_leaves())
    )
  )
}

kelompok_server <- function(input, output, session, chosen) {
  # A group's button toggles its highlight; pressing it again shows all three.
  group <- reactiveVal("")
  lapply(seq_along(GROUP_POLICY), function(i) {
    g <- names(GROUP_POLICY)[i]
    observeEvent(input[[paste0("kl_pick_", i)]], group(if (identical(group(), g)) "" else g))
  })
  # The highlighted group's button is filled and says how to undo it; the chosen province's chip is filled too, and a
  # second press on either undoes it (plan 14, T07-012).
  lapply(seq_along(GROUP_POLICY), function(i) {
    g <- names(GROUP_POLICY)[i]
    members <- OLAHAN$klaster$nama[OLAHAN$klaster$klaster == g]
    output[[paste0("kl_btn_", i)]] <- renderUI({
      on <- identical(group(), g)
      actionButton(paste0("kl_pick_", i), if (on) "Hapus sorotan" else "Sorot di peta",
                   class = paste("btn-group", if (on) "is-on"))
    })
    output[[paste0("kl_members_", i)]] <- renderUI(lapply(members, function(m) {
      actionLink(paste0("kl_m_", match(m, PROVINCES)), m, class = paste("kl-member", if (identical(chosen(), m)) "is-on"))
    }))
  })

  output$kl_map <- renderEcharts4r(group_map(group(), chosen())) |> bindCache(group(), chosen())
  # Every member chip chooses its province; the chosen one's chip goes back to Indonesia.
  lapply(seq_along(PROVINCES), function(i) observeEvent(input[[paste0("kl_m_", i)]], toggle_province(chosen, PROVINCES[i])))
  observeEvent(input$kl_map_clicked_data, {
    name <- input$kl_map_clicked_data$name
    toggle_province(chosen, name)
  })
}

group_map <- function(group, chosen) {
  k <- OLAHAN$klaster
  colors <- group_colors()
  items <- lapply(seq_len(nrow(k)), function(r) {
    g <- k$klaster[r]
    on <- !nzchar(group) || g == group
    picked <- k$nama[r] == chosen
    list(name = k$nama[r], value = match(g, names(colors)),
         itemStyle = list(areaColor = if (on) colors[[g]] else mix_hex(colors[[g]], SG$leaf, 0.18),
                          borderColor = if (picked) SG$verm else SG$leaf, borderWidth = if (picked) 3 else 0.6),
         emphasis = list(itemStyle = list(areaColor = colors[[g]])),
         tooltip = list(formatter = sprintf("%s<br>%s", k$nama[r], g)))
  })
  e_charts(dispose = FALSE) |>
    e_list(list(
      tooltip = list(trigger = "item"),
      series = list(list(type = "map", map = MAP_NAME, roam = FALSE, aspectScale = 1, preserveAspect = "contain",
                         left = 12, right = 12, top = 8, bottom = 8, selectedMode = FALSE, data = items,
                         emphasis = list(label = list(show = FALSE))))
    )) |>
    sg_chart()
}

# One leaf per group: name, size, its five indicators against the 38-province average, one policy line, a button that
# highlights the group on the map, and its members as chips that choose a province. Groups are fixed by the
# precomputed clustering, so the leaves are built once with the page.
group_leaves <- function() {
  k <- OLAHAN$klaster
  colors <- group_colors()
  # Text on each group colour: ink where it reads at 4.3:1 or better, leaf on violet (ink would be 2.6:1).
  on_color <- c(SG$ink, SG$leaf, SG$ink)
  lapply(seq_along(colors), function(i) {
    g <- names(colors)[i]
    members <- k$nama[k$klaster == g]
    tags$section(
      class = "leaf kl-group", style = sprintf("--group: %s; --on-group: %s", colors[[g]], on_color[i]),
      tags$span(class = "kl-swatch"),
      tags$h2(class = "kl-name", g),
      tags$span(class = "kl-count", sprintf("%d provinsi", length(members))),
      group_traits(g),
      tags$p(class = "kl-policy", GROUP_POLICY[[g]]),
      # Button and member chips are drawn by the server, so the active ones can change colour (plan 14, T07-012).
      uiOutput(paste0("kl_btn_", i)),
      uiOutput(paste0("kl_members_", i), class = "kl-members")
    )
  })
}

# The group's average on each clustering indicator as a bar from the 38-province average (the centre line): right
# is higher than average, left is lower. Standard scores are drawn, not printed; the exact averages are in the title.
group_traits <- function(g) {
  p <- OLAHAN$klaster_profil[OLAHAN$klaster_profil$klaster == g, ]
  span <- 2
  rows <- lapply(seq_len(nrow(p)), function(r) {
    z <- max(-span, min(span, p$z[r]))
    width <- abs(z) / span * 50
    tags$span(
      class = "kl-trait", title = paste(indicator(p$key[r])$short, fmt_value(p$nilai[r], p$key[r])),
      tags$span(class = "kl-trait-name", indicator(p$key[r])$short),
      tags$span(class = "kl-trait-track",
                tags$span(class = "kl-trait-bar",
                          style = sprintf("left: %.1f%%; width: %.1f%%;", if (z < 0) 50 - width else 50, width)),
                # A bar too short to see reads as missing data, so it says what it means (T07-015).
                if (abs(z) < 0.15) tags$span(class = "kl-trait-near", "\u2248 rata-rata"))
    )
  })
  tags$span(class = "kl-traits", rows,
            tags$span(class = "kl-trait-ends", tags$span("rendah"), tags$span("rata-rata"), tags$span("tinggi")))
}
