# Measures colour and composition of dashboard screenshots against the workspace colour rules: neutral frame share,
# accent share, background saturation, and where the map plate sits against the thirds.
# Reads PNG files (convert the JPG evidence first). Run: Rscript tools/measure_frame.R <png> [<png> ...]

hsv_of <- function(img) {
  rgb <- cbind(as.vector(img[, , 1]), as.vector(img[, , 2]), as.vector(img[, , 3]))
  t(grDevices::rgb2hsv(t(rgb), maxColorValue = 1))
}

measure <- function(path) {
  img <- png::readPNG(path)[, , 1:3]
  h <- nrow(img)
  w <- ncol(img)
  hsv <- hsv_of(img)
  s <- hsv[, "s"]
  v <- hsv[, "v"]
  hue <- hsv[, "h"] * 360
  x <- rep(seq_len(w), each = h)
  y <- rep(seq_len(h), times = w)

  # Sea of the map plate (#d6e7f0, hue about 200, low saturation): its bounding box marks the plate.
  sea <- hue > 185 & hue < 215 & s > 0.06 & s < 0.2 & v > 0.85
  plate <- if (sum(sea) > 0.02 * w * h) {
    c(x0 = unname(quantile(x[sea], 0.005)), x1 = unname(quantile(x[sea], 0.995)),
      y0 = unname(quantile(y[sea], 0.005)), y1 = unname(quantile(y[sea], 0.995)))
  }
  in_plate <- if (is.null(plate)) rep(FALSE, w * h) else x >= plate[["x0"]] & x <= plate[["x1"]] & y >= plate[["y0"]] & y <= plate[["y1"]]

  # The rail is the leftmost dark green band; the frame outside it and outside the plate is what the rules govern.
  is_rail <- colMeans(img[, , 2] < 0.45 & img[, , 1] < 0.3) > 0.6
  rail_w <- if (is_rail[1]) which(!is_rail)[1] - 1 else 0
  frame <- !in_plate & x > rail_w

  accent <- s > 0.45 & v > 0.5
  red <- (hue < 12 | hue > 350) & s > 0.6 & v > 0.45
  pct <- function(m, within = rep(TRUE, length(m))) round(100 * sum(m & within) / sum(within), 1)
  mean_hsv <- function(m) sprintf("h %3.0f s %.2f v %.2f", mean(hue[m]), mean(s[m]), mean(v[m]))

  list(
    size = sprintf("%d x %d", w, h),
    rail = if (rail_w) sprintf("%d px wide, %s", rail_w, mean_hsv(x <= rail_w)) else "none (folded)",
    page_ground = mean_hsv(x > w - 0.05 * w & y < 0.1 * h),
    neutral_in_frame = paste0(pct(s < 0.15, frame), "%"),
    accent_in_frame = paste0(pct(accent, frame), "%"),
    atlas_red_whole_screen = paste0(pct(red), "%"),
    plate = if (is.null(plate)) "not on screen" else sprintf(
      "x %.0f-%.0f, y %.0f-%.0f; centre at %.2f of width, %.2f of height; left edge at %.2f of width (thirds at 0.33, 0.67)",
      plate[["x0"]], plate[["x1"]], plate[["y0"]], plate[["y1"]], mean(plate[c("x0", "x1")]) / w,
      mean(plate[c("y0", "y1")]) / h, plate[["x0"]] / w)
  )
}

for (p in commandArgs(trailingOnly = TRUE)) {
  cat(basename(p), "\n")
  m <- measure(p)
  for (k in names(m)) cat(sprintf("  %-24s %s\n", k, m[[k]]))
}
