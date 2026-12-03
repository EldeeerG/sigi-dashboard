# Site frame: logo, rail, page wrapper, shared controls.

# The Lorenz curve inside its unit square: the diagonal is perfect equality, the bow below it is the curve whose
# gap from the diagonal the Gini Ratio measures.
logo_mark <- function(size = 36) {
  tags$svg(
    width = size, height = size, viewBox = "0 0 36 36", `aria-hidden` = "true",
    tags$rect(x = 1, y = 1, width = 34, height = 34, rx = 6, fill = SG$leaf, stroke = SG$ink, `stroke-width` = 2),
    tags$path(d = "M5 31L31 5", stroke = SG$ultra, `stroke-width` = 2),
    tags$path(d = "M5 31C21 30 30 21 31 5", fill = "none", stroke = SG$verm, `stroke-width` = 3.2, `stroke-linecap` = "round")
  )
}

rail <- function() {
  sidebar(
    width = 216, bg = SG$ground, fg = SG$ink, padding = c(28, 0, 28, 24), gap = 0,
    open = list(desktop = "always", mobile = "always-above"),
    tags$div(class = "brand", logo_mark(), tags$span(class = "brand-name", "SIGI"),
             tags$span(class = "brand-full", "Sebaran Indeks Gini Indonesia")),
    radioButtons("page", NULL, choiceNames = PAGES$label, choiceValues = PAGES$id, selected = PAGES$id[1], width = "100%"),
    national_block(),
    uiOutput("rail_prov")
  )
}

# Indonesia's official figures for the last year, each with its change from the year before.
national_block <- function() {
  last <- NATIONAL[NATIONAL$tahun == max(NATIONAL$tahun), ]
  before <- NATIONAL[NATIONAL$tahun == max(NATIONAL$tahun) - 1, ]
  stat <- function(key, label) {
    change <- if (last[[key]] < before[[key]]) "turun" else "naik"
    tags$div(class = "rail-stat", tags$b(fmt_value(last[[key]], key)), tags$span(label),
             tags$small(sprintf("%s dari %s (%d)", change, fmt_value(before[[key]], key), before$tahun)))
  }
  tags$section(class = "rail-block", tags$h2(sprintf("Indonesia %d", last$tahun)),
               stat("gini_total", "Gini Ratio"), stat("persen_miskin", "penduduk miskin"))
}

# The chosen province in the rail, so it stays in view on every page; empty while the site shows Indonesia.
province_block <- function(name) {
  if (!nzchar(name)) return(NULL)
  d <- year_data(DATA, max(YEARS))
  tags$section(class = "rail-block rail-prov", tags$h2("Provinsi pilihan"),
               tags$div(class = "rail-stat", tags$b(fmt_value(d$gini_total[d$nama == name], "gini_total")), tags$span(short_name(name))),
               actionButton("back_id", "Kembali ke Indonesia", class = "btn-back"))
}

page_frame <- function(id, title, controls = NULL, ...) {
  tags$section(
    class = paste0("pg pg-", id),
    tags$header(class = "pg-head", tags$h1(class = "pg-title", title), if (!is.null(controls)) tags$div(class = "controls", controls)),
    ...,
    tags$footer(class = "pg-foot", "\u00a9 2026 SIGI. Data: ",
                tags$a(href = "https://www.bps.go.id", target = "_blank", rel = "noopener", "BPS", .noWS = "after"),
                # The months of the data are named here once instead of in every title (plan 13, 3.3).
                "; Gini Ratio dan kemiskinan per Maret, pengangguran per Februari.")
  )
}

# A radio group drawn as chips; the selected chip takes the page hue.
chip_input <- function(id, choices, selected = NULL) {
  tags$div(class = "chips", radioButtons(id, NULL, choices = choices, selected = selected, inline = TRUE))
}

# The year as a box the visitor can type into, with two stacked triangles inside it that step one year up or down, and
# Putar beside it. The box stays the same size however many years the data holds (plan 13, 3.4).
year_input <- function(id) {
  tags$div(class = "year-pick",
           tags$div(class = "year-box",
                    numericInput(id, NULL, value = max(YEARS), min = min(YEARS), max = max(YEARS), step = 1, width = "116px"),
                    tags$div(class = "year-step",
                             actionButton(paste0(id, "_up"), NULL, class = "step-up", `aria-label` = "Tahun berikutnya",
                                          disabled = TRUE),
                             actionButton(paste0(id, "_down"), NULL, class = "step-down", `aria-label` = "Tahun sebelumnya"))),
           actionButton(paste0(id, "_play"), "Putar", class = "btn-play"))
}

# The year the page shows, as a reactive. Typed years outside the data snap to the nearest year; while the box is empty
# or still being typed (fewer than four digits) the page keeps the last year. The triangles step one year and are
# disabled at either end. Putar shows each year from the current one (from the first if the last is showing) for 1.2
# seconds and stops on the last; pressing it while it plays pauses.
year_control <- function(input, session, id) {
  year <- reactiveVal(max(YEARS))
  show <- function(y) updateNumericInput(session, id, value = y)

  observeEvent(input[[id]], {
    y <- input[[id]]
    if (!is.numeric(y) || is.na(y) || y < 1000) return()
    snapped <- as.integer(min(max(YEARS), max(min(YEARS), round(y))))
    if (y != snapped) show(snapped)
    year(snapped)
  })
  observeEvent(year(), {
    updateActionButton(session, paste0(id, "_up"), disabled = year() >= max(YEARS))
    updateActionButton(session, paste0(id, "_down"), disabled = year() <= min(YEARS))
  })
  observeEvent(input[[paste0(id, "_up")]], show(min(max(YEARS), year() + 1L)))
  observeEvent(input[[paste0(id, "_down")]], show(max(min(YEARS), year() - 1L)))

  button <- paste0(id, "_play")
  playing <- reactiveVal(FALSE)
  next_year <- reactiveVal(max(YEARS))
  set_playing <- function(on) {
    playing(on)
    updateActionButton(session, button, label = if (on) "Jeda" else "Putar")
  }
  observeEvent(input[[button]], {
    if (playing()) return(set_playing(FALSE))
    next_year(if (year() == max(YEARS)) min(YEARS) else year())
    set_playing(TRUE)
  })
  observe({
    req(playing())
    y <- isolate(next_year())
    show(y)
    if (y >= max(YEARS)) return(set_playing(FALSE))
    next_year(y + 1L)
    invalidateLater(1200)
  })

  year
}
