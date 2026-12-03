# The province map, drawn by echarts (plan 10). The geometry travels once: the app writes one GeoJSON file at start-up,
# the page registers it under MAP_NAME, and every redraw after that sends only the values.

MAP_NAME <- "indonesia"

# Writes the GeoJSON to a temporary folder served at /geo and returns the tag that registers it in the page.
map_register <- function(bounds) {
  dir <- file.path(tempdir(), "geo")
  dir.create(dir, showWarnings = FALSE)
  writeLines(map_geojson(bounds), file.path(dir, "indonesia.json"), useBytes = TRUE)
  addResourcePath("geo", dir)
  e_map_register_ui(MAP_NAME, "geo/indonesia.json")
}

# Indicators a visitor can colour the map by, in the order the control lists them.
MAP_INDICATORS <- c("Gini Ratio" = "gini_total", "Penduduk miskin" = "persen_miskin",
                    "Pengeluaran" = "pengeluaran_per_kapita", "IPM" = "ipm", "Pengangguran" = "tpt",
                    "Lama sekolah" = "rata_lama_sekolah")

# One colour scale per indicator across all years, so playing 2024 to 2026 shows change instead of a rescaled map.
map_range <- function(data, key) range(data[[key]], na.rm = TRUE)

# `values`: data frame with nama and value. `hue`: the page colour the ramp runs to. `chosen`: a province name or "".
map_chart <- function(values, key, hue, range, chosen = "", zoom = 1) {
  i <- indicator(key)
  picked <- values$nama == chosen
  values |>
    e_charts(nama, dispose = FALSE) |>
    e_map(value, map = MAP_NAME, name = i$short, roam = "move", zoom = zoom, scaleLimit = list(min = 1, max = 6), aspectScale = 1,
          # Keep the true shape; without it echarts stretches the map to fill the box.
          preserveAspect = "contain", left = 12, right = 12, top = 8, bottom = 44,
          selectedMode = FALSE,
          emphasis = list(label = list(show = FALSE), itemStyle = list(areaColor = SG$yellow)),
          itemStyle = list(borderColor = SG$leaf, borderWidth = 0.6)) |>
    with_items(
      lapply(seq_len(nrow(values)), function(r) list(
        name = values$nama[r], value = list(values$value[r], fmt_value(values$value[r], key)),
        itemStyle = list(borderColor = if (picked[r]) SG$verm else SG$leaf, borderWidth = if (picked[r]) 3 else 0.6),
        # Map series ignore dimension templates, so each province carries its finished tooltip line.
        tooltip = list(formatter = paste0(values$nama[r], ": ", fmt_value(values$value[r], key)))
      )),
      dimensions = c("nilai", "teks")
    ) |>
    e_visual_map(value, min = range[1], max = range[2], dimension = 0, calculable = TRUE, orient = "horizontal",
                 left = "left", bottom = 0, itemWidth = 12, itemHeight = 160, formatter = " ",
                 text = c(fmt_value(range[2], key), fmt_value(range[1], key)),
                 inRange = list(color = c(mix_hex(hue, SG$leaf, 0.12), hue)),
                 textStyle = list(fontFamily = "JetBrains Mono, monospace", fontSize = 12, color = SG$ink2)) |>
    e_tooltip(trigger = "item") |>
    sg_chart()
}

# Replaces the first series' data with prepared items. Each item carries the value already formatted in R as an extra
# dimension, so labels and tooltips show Indonesian number formats through a template such as "{@teks}".
with_items <- function(e, items, dimensions, encode = NULL) {
  e$x$opts$series[[1]]$data <- items
  e$x$opts$series[[1]]$dimensions <- dimensions
  if (!is.null(encode)) e$x$opts$series[[1]]$encode <- encode
  e
}

# A chart redrawn with dispose = FALSE is merged into the old one, and echarts keeps any series the new option leaves
# out. Charts that move between renders therefore always send `n` series; the unused slots are empty.
pad_series <- function(series, n, type = "scatter") {
  c(series, rep(list(list(type = type, name = "", data = list(), silent = TRUE)), n - length(series)))
}

# Blend two hex colours; `amount` is the share of `a`.
mix_hex <- function(a, b, amount) {
  m <- amount * grDevices::col2rgb(a) + (1 - amount) * grDevices::col2rgb(b)
  grDevices::rgb(m[1], m[2], m[3], maxColorValue = 255)
}
