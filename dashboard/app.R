# SIGI (Sebaran Indeks Gini Indonesia): consumption inequality across Indonesia's 38 provinces, 2024-2026.
# Files in R/ are loaded automatically by Shiny. Analysis results are read from data/olahan/, written once by
# tools/precompute.R, so start-up computes nothing (plan 09 section 3.1).

library(shiny)
library(bslib)
library(echarts4r)
library(reactable)

options(shiny.sanitize.errors = TRUE)
# Rendered outputs persist on disk across restarts. The folder is named after a hash of the R code, so a code change
# starts a fresh cache instead of serving output drawn by the old code.
code_version <- rlang::hash(tools::md5sum(c("app.R", list.files("R", full.names = TRUE))))
shinyOptions(cache = cachem::cache_disk(file.path("cache", code_version)))

ui <- page_sidebar(
  window_title = "SIGI: Sebaran Indeks Gini Indonesia",
  lang = "id",
  theme = sg_theme(),
  fillable = FALSE,
  padding = 0,
  sidebar = rail(),
  # A spinner and a dimmed chart while a computation runs, so a slow change is visibly at work.
  useBusyIndicators(),
  # The tab icon is the rail logo (www/, written by tools/make_favicon.R); PNG for browsers that skip SVG icons.
  tags$head(tags$link(rel = "icon", type = "image/svg+xml", href = "favicon.svg"),
            tags$link(rel = "icon", type = "image/png", sizes = "32x32", href = "favicon.png")),
  map_register(OLAHAN$batas_sederhana),
  navset_hidden(
    id = "tab",
    nav_panel_hidden("ikhtisar", ikhtisar_ui()),
    nav_panel_hidden("bandingkan", bandingkan_ui()),
    nav_panel_hidden("pola", pola_ui()),
    nav_panel_hidden("kelompok", kelompok_ui())
  )
)

server <- function(input, output, session) {
  observeEvent(input$page, nav_select("tab", input$page, session = session))

  # The chosen province follows the visitor through every page; the search box and chart clicks both set it. The
  # search box empties after a pick, because the panel below it already names the province in large type.
  chosen <- reactiveVal("")
  observeEvent(input$prov, {
    req(nzchar(input$prov))
    chosen(input$prov)
    updateSelectizeInput(session, "prov", selected = "")
  })
  # The rail keeps the chosen province in view on every page, with a way back to Indonesia.
  observeEvent(input$back_id, chosen(""))

  ikhtisar_server(input, output, session, chosen)
  bandingkan_server(input, output, session, chosen)
  pola_server(input, output, session, chosen)
  kelompok_server(input, output, session, chosen)
  observeEvent(input$ik_compare, updateRadioButtons(session, "page", selected = "bandingkan"))

  # The other pages draw in the background while the visitor reads Ikhtisar, so switching page shows them at once
  # instead of waiting a second for their first render.
  # ik_prov too: on a phone, a province chosen on another page left the Overview panel marked hidden after returning,
  # so it never redrew (plan 14, T07-009).
  for (id in c("ik_prov", "bd_pos_title", "bd_pos", "bd_trend_title", "bd_trend", "bd_kd_title", "bd_kd", "pl_scatter", "pl_relation",
              "pl_pairs", "pl_anova", "pl_island", "pl_reg_text", "pl_reg", "pl_bump", "pl_change_title", "pl_change",
              "pl_urban_title", "pl_urban", "pl_trend_title", "pl_trend", "kl_map")) {
    outputOptions(output, id, suspendWhenHidden = FALSE)
  }
}

shinyApp(ui, server)
