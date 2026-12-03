# ggplot2 versions of the dashboard's charts for the report (Bab 4) and the poster, in the SIGI palette and type
# (DESIGN.md). Used only by tools/export_figures.R; the app draws its charts with echarts.

FONT_BODY <- "Archivo"

# SIGI tokens under the names these chart functions were written with: the figure sits on a leaf, data marks take
# the Ikhtisar ultramarine, and vermilion is held for a highlighted province.
COL <- list(
  surface = "#f8f5ee",
  ink = "#1d1d1b",
  ink2 = "#4b463d",
  muted = "#6e675a",
  grid = "#e3dccb",
  axis = "#cfc6b2",
  data = "#2f3f9e",
  data_light = "#a7aedb",
  accent = "#e03a1e",
  context = "#cfc6b2"
)

# Correlations run from sienna (negative) through the leaf to grass (positive), as on the Pola page.
DIVERGING <- c("#8a4a2b", "#c7a48f", "#f8f5ee", "#a8cba3", "#4f9a48")

# Group colours as on the Kelompok page; the poorest group is never given an alarm colour.
CLUSTER_COLORS <- c(
  "Banyak warga miskin" = "#1f8f8a",
  "Makmur tapi timpang" = "#6a4aa8",
  "Lebih merata" = "#f2b71f"
)

# Axis labels take only the decimals the break spacing needs (0,25 rather than 0,250).
num_label <- function() scales::label_number(accuracy = NULL, decimal.mark = ",", big.mark = ".")

theme_lorenz <- function(base_size = 12) {
  theme_minimal(base_size = base_size, base_family = FONT_BODY) +
    theme(
      plot.background = element_rect(fill = COL$surface, colour = NA),
      panel.background = element_rect(fill = COL$surface, colour = NA),
      panel.grid.major = element_line(colour = COL$grid, linewidth = 0.3),
      panel.grid.minor = element_blank(),
      axis.text = element_text(colour = COL$ink2, size = rel(0.9)),
      axis.title = element_text(colour = COL$ink2, size = rel(0.9)),
      legend.position = "none",
      plot.margin = margin(8, 12, 8, 8)
    )
}

is_highlighted <- function(highlighted) !is.null(highlighted) && nzchar(highlighted)

national_value <- function(national, key, year) {
  if (!key %in% names(national)) return(NULL)
  national[[key]][national$tahun == year]
}

# Axis range fixed across all three years, so a year's chart uses the same scale as the dashboard.
fixed_range <- function(data, key, pad = 0.04) {
  r <- range(data[[key]], na.rm = TRUE)
  r + c(-1, 1) * pad * diff(r)
}

# Spread end-of-line label positions so neighbouring labels are at least `gap` apart (in data units).
spread_labels <- function(y, gap) {
  ord <- order(y)
  pos <- y[ord]
  for (i in seq_along(pos)[-1]) pos[i] <- max(pos[i], pos[i - 1] + gap)
  pos <- pos + min(mean(y[ord]) - mean(pos), 0)
  out <- y
  out[ord] <- pos
  out
}

highlight_fill <- function(nama, highlighted, base = COL$data) {
  if (!is_highlighted(highlighted)) return(rep(base, length(nama)))
  ifelse(nama == highlighted, COL$accent, base)
}

# National (dashed ink) or median (dotted muted) reference line with its own short label.
ref_vline <- function(value, label, kind = c("national", "median"), y = -Inf, vjust = -0.6) {
  kind <- match.arg(kind)
  colour <- if (kind == "national") COL$ink2 else COL$muted
  list(
    geom_vline(xintercept = value, colour = colour, linewidth = 0.4, linetype = if (kind == "national") "dashed" else "dotted"),
    annotate("label", x = value, y = y, label = label, hjust = -0.04, vjust = vjust, size = 3.3, family = FONT_BODY,
             colour = colour, fill = COL$surface, linewidth = 0, label.padding = unit(1.5, "pt"))
  )
}

# Ranked bars, one half of 38 provinces; bars start at zero because every ranked indicator is a ratio scale.
# The right axis gives each province's grid square on the map plate, so the list doubles as the plate's index.
plot_rank <- function(d, key, highlighted, part, xrange, national = NULL, codes = NULL) {
  d <- d[order(-d[[key]], na.last = TRUE), ]
  d$rank <- rank_desc(d[[key]])
  half <- ceiling(nrow(d) / 2)
  d <- d[if (part == 1) seq_len(half) else (half + 1):nrow(d), ]
  d$label <- ifelse(is.na(d$rank), short_name(d$nama), sprintf("%d. %s", d$rank, short_name(d$nama)))
  d$label <- factor(d$label, levels = rev(d$label))
  d$value <- ifelse(is.na(d[[key]]), 0, d[[key]])
  d$text <- ifelse(is.na(d[[key]]), "tidak ada data", fmt_value(d[[key]], key))
  d$fill <- highlight_fill(d$nama, highlighted)
  d$tip <- sprintf("%s<br>%s", d$nama, d$text)
  # The national line sits behind the bars, and paper behind each value breaks it where a label crosses it.
  p <- ggplot(d, aes(value, label)) +
    (if (!is.null(national)) geom_vline(xintercept = national, colour = COL$ink2, linewidth = 0.4, linetype = "dashed")) +
    geom_col_interactive(aes(fill = fill, tooltip = tip, data_id = nama), width = 0.66) +
    geom_label(aes(label = text), hjust = -0.08, size = 3.4, family = FONT_BODY, colour = COL$ink2, fill = COL$surface,
               border.colour = NA, label.padding = unit(0.08, "lines")) +
    scale_fill_identity() +
    # 30% headroom: on a phone the bars get about 110 px, and the value after the longest bar needs about 30 px
    scale_x_continuous(limits = c(0, xrange[2] * 1.3), expand = c(0, 0), labels = num_label()) +
    labs(x = NULL, y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank(), axis.text.y.right = element_text(colour = COL$muted))
  if (!is.null(codes)) p <- p + scale_y_discrete(sec.axis = dup_axis(labels = unname(rev(codes[as.character(d$nama)]))))
  p
}

# One dot per province, stacked within equal bins on a fixed axis.
plot_dots <- function(d, key, highlighted, xrange, national = NULL) {
  d <- d[!is.na(d[[key]]), ]
  width <- diff(xrange) / 30
  bin <- floor((d[[key]] - xrange[1]) / width)
  d$x <- xrange[1] + (bin + 0.5) * width
  d$y <- ave(seq_along(bin), bin, FUN = seq_along)
  d$fill <- highlight_fill(d$nama, highlighted)
  d$tip <- sprintf("%s<br>%s", d$nama, fmt_value(d[[key]], key))
  med <- median(d[[key]])
  p <- ggplot(d, aes(x, y)) +
    geom_point_interactive(aes(fill = fill, tooltip = tip, data_id = nama), shape = 21, size = 3.6, colour = COL$surface, stroke = 0.4) +
    scale_fill_identity() +
    scale_x_continuous(limits = xrange, labels = num_label()) +
    scale_y_continuous(limits = c(0.5, max(d$y) + 1.5)) +
    labs(x = NULL, y = NULL) +
    theme_lorenz() + theme(axis.text.y = element_blank(), panel.grid.major.y = element_blank()) +
    ref_vline(med, paste("median", fmt_value(med, key)), "median", y = Inf, vjust = 1.4)
  if (!is.null(national)) p <- p + ref_vline(national, paste("nasional", fmt_value(national, key)), "national")
  p
}

# Provinces as dots per region, the region's mean as a short ink tick.
plot_strip <- function(d, highlighted, national, xrange) {
  means <- tapply(d$gini_total, d$wilayah, mean)
  order_regions <- names(sort(means))
  d$y <- match(as.character(d$wilayah), order_regions) + stats::runif(nrow(d), -0.18, 0.18)
  d$fill <- highlight_fill(d$nama, highlighted)
  d$tip <- sprintf("%s<br>%s", d$nama, fmt_value(d$gini_total, "gini_total"))
  m <- data.frame(wilayah = order_regions, y = seq_along(order_regions), mean = as.numeric(means[order_regions]))
  m$tip <- sprintf("%s<br>rata-rata provinsi %s", m$wilayah, fmt_num(m$mean, 3))
  ggplot() +
    geom_segment_interactive(data = m, aes(x = mean, xend = mean, y = y - 0.32, yend = y + 0.32, tooltip = tip),
                             colour = COL$ink, linewidth = 1.1) +
    geom_point_interactive(data = d, aes(gini_total, y, fill = fill, tooltip = tip, data_id = nama),
                           shape = 21, size = 3.2, colour = COL$surface, stroke = 0.4) +
    scale_fill_identity() +
    scale_y_continuous(breaks = m$y, labels = m$wilayah, limits = c(0.5, nrow(m) + 0.5)) +
    scale_x_continuous(limits = xrange, labels = num_label()) +
    labs(x = "Gini Ratio", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank()) +
    ref_vline(national, paste0("nasional\n", fmt_num(national, 3)), "national")
}

plot_dumbbell <- function(kd, xrange) {
  kd$y <- seq_len(nrow(kd))
  kd$tip <- sprintf("%s<br>kota %s, desa %s", kd$wilayah, fmt_num(kd$kota, 3), fmt_num(kd$desa, 3))
  long <- rbind(data.frame(y = kd$y, x = kd$kota, daerah = "Kota", tip = kd$tip),
                data.frame(y = kd$y, x = kd$desa, daerah = "Desa", tip = kd$tip))
  top <- kd[nrow(kd), ]
  ggplot() +
    geom_segment(data = kd, aes(x = desa, xend = kota, y = y, yend = y), colour = COL$axis, linewidth = 1) +
    geom_point_interactive(data = long, aes(x, y, fill = daerah, tooltip = tip), shape = 21, size = 3.8,
                           colour = COL$surface, stroke = 0.4) +
    annotate("text", x = c(top$kota, top$desa), y = top$y + 0.45, label = c("Kota", "Desa"),
             family = FONT_BODY, size = 3.4, colour = c(COL$data, COL$ink2)) +
    scale_fill_manual(values = c(Kota = COL$data, Desa = COL$data_light)) +
    scale_y_continuous(breaks = kd$y, labels = kd$wilayah, limits = c(0.5, nrow(kd) + 0.8)) +
    scale_x_continuous(limits = xrange, labels = num_label()) +
    labs(x = "Gini Ratio", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank())
}

# Three points in time: region means by default, 38 grey lines with the chosen province when one is chosen.
plot_trend <- function(data, national, key, highlighted, yrange) {
  years <- sort(unique(data$tahun))
  nat <- data.frame(tahun = national$tahun, v = national[[key]])
  if (is_highlighted(highlighted)) {
    d <- data.frame(nama = data$nama, tahun = data$tahun, v = data[[key]])
    d$tip <- sprintf("%s %d<br>%s", d$nama, d$tahun, fmt_value(d$v, key))
    last <- d[d$tahun == max(years), ]
    marks <- unique(c(last$nama[which.max(last$v)], last$nama[which.min(last$v)], highlighted))
    lab <- last[last$nama %in% marks, ]
    lab$colour <- ifelse(lab$nama == highlighted, COL$accent, COL$ink2)
    sel <- d[d$nama == highlighted, ]
    p <- ggplot() +
      geom_line_interactive(data = d, aes(tahun, v, group = nama, tooltip = nama, data_id = nama), colour = COL$context, linewidth = 0.4) +
      geom_line(data = sel, aes(tahun, v), colour = COL$accent, linewidth = 1.1) +
      geom_point_interactive(data = sel, aes(tahun, v, tooltip = tip), colour = COL$accent, size = 2.6)
    labels <- data.frame(y = lab$v, text = short_name(lab$nama), colour = lab$colour)
  } else {
    m <- aggregate(data[[key]], list(wilayah = data$wilayah, tahun = data$tahun), mean)
    m$tip <- sprintf("%s %d<br>rata-rata provinsi %s", m$wilayah, m$tahun, fmt_value(m$x, key))
    p <- ggplot(m, aes(tahun, x, group = wilayah)) +
      geom_line(colour = COL$data, linewidth = 0.9) +
      geom_point_interactive(aes(tooltip = tip, data_id = wilayah), colour = COL$data, size = 2.4)
    last <- m[m$tahun == max(years), ]
    labels <- data.frame(y = last$x, text = as.character(last$wilayah), colour = COL$ink2)
  }
  labels$y <- spread_labels(labels$y, gap = 0.05 * diff(yrange))
  p +
    geom_line(data = nat, aes(tahun, v), inherit.aes = FALSE, colour = COL$ink2, linewidth = 0.6, linetype = "dashed") +
    annotate("text", x = min(years) - 0.06, y = nat$v[1], label = "nasional", hjust = 1, size = 3.3, family = FONT_BODY, colour = COL$ink2) +
    annotate("text", x = max(years) + 0.06, y = labels$y, label = labels$text, hjust = 0, size = 3.3, family = FONT_BODY,
             colour = labels$colour) +
    scale_x_continuous(breaks = years, limits = c(min(years) - 0.45, max(years) + 0.85)) +
    scale_y_continuous(limits = yrange, labels = num_label()) +
    labs(x = NULL, y = NULL) +
    theme_lorenz() + theme(panel.grid.major.x = element_blank())
}

plot_cor <- function(cr) {
  cr <- cr[order(cr$r), ]
  cr$label <- factor(vapply(cr$key, function(k) indicator(k)$short, ""), levels = vapply(cr$key, function(k) indicator(k)$short, ""))
  cr$sig <- cr$p < 0.05
  cr$fill <- ifelse(cr$sig, COL$data, COL$data_light)
  # Significance is carried by the fill and named once in the caption; "tidak signifikan" after every bar did not
  # fit the narrow column.
  cr$text <- fmt_num(cr$r, 2)
  cr$tip <- sprintf("%s<br>r = %s, %s", cr$label, fmt_num(cr$r, 2), fmt_p(cr$p))
  ggplot(cr, aes(r, label)) +
    geom_col_interactive(aes(fill = fill, tooltip = tip), width = 0.6) +
    geom_text(aes(label = text), hjust = ifelse(cr$r >= 0, -0.08, 1.08), size = 3.3, family = FONT_BODY, colour = COL$ink2) +
    geom_vline(xintercept = 0, colour = COL$ink2, linewidth = 0.4) +
    scale_fill_identity() +
    scale_x_continuous(limits = c(-1, 1.3), labels = num_label()) +
    labs(x = "r", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank())
}

# Reference lines for the scatter: national values where BPS publishes both, otherwise the medians.
scatter_refs <- function(d, national, x, y, year) {
  nx <- national_value(national, x, year)
  ny <- national_value(national, y, year)
  list(x = if (is.null(nx)) median(d[[x]]) else nx, y = if (is.null(ny)) median(d[[y]]) else ny,
       national = !is.null(nx) && !is.null(ny))
}

# Corner counts: all four quadrants for poverty against Gini, otherwise only the two agreeing corners.
scatter_quadrants <- function(d, x, y, refs, xr, yr) {
  count <- function(ax, ay) sum((d[[x]] > refs$x) == ax & (d[[y]] > refs$y) == ay)
  if (refs$national && x == "persen_miskin" && y == "gini_total") {
    return(data.frame(x = c(xr[2], xr[1], xr[2], xr[1]), y = c(yr[2], yr[2], yr[1], yr[1]),
                      # Two lines each, so the two labels sharing a top or bottom edge do not meet on a phone
                      label = sprintf(c("Lebih miskin,\nlebih timpang: %d", "Kurang miskin,\nlebih timpang: %d",
                                        "Lebih miskin,\nkurang timpang: %d", "Kurang miskin,\nkurang timpang: %d"),
                                      c(count(TRUE, TRUE), count(FALSE, TRUE), count(TRUE, FALSE), count(FALSE, FALSE))),
                      hjust = c(1, 0, 1, 0), vjust = c(1, 1, 0, 0)))
  }
  word <- if (refs$national) "nasional" else "median"
  data.frame(x = c(xr[2], xr[1]), y = c(yr[2], yr[1]),
             label = c(sprintf("Keduanya di atas %s: %d", word, count(TRUE, TRUE)),
                       sprintf("Keduanya di bawah %s: %d", word, count(FALSE, FALSE))),
             hjust = c(1, 0), vjust = c(1, 0))
}

plot_scatter <- function(d, x, y, refs, highlighted, xr, yr, quadrants) {
  d$fill <- highlight_fill(d$nama, highlighted)
  d$tip <- sprintf("%s<br>%s %s<br>%s %s", d$nama, indicator(x)$short, fmt_value(d[[x]], x), indicator(y)$short, fmt_value(d[[y]], y))
  linetype <- if (refs$national) "dashed" else "dotted"
  # Corner labels get a band of their own above and below the data, so they never sit on a province; the paper
  # behind them breaks the reference line where a label crosses it.
  pad <- diff(yr) * if (any(grepl("\n", quadrants$label))) 0.12 else 0.06
  yr <- yr + c(-pad, pad)
  quadrants$y <- ifelse(quadrants$vjust == 1, yr[2], yr[1])
  p <- ggplot(d, aes(.data[[x]], .data[[y]])) +
    geom_vline(xintercept = refs$x, colour = COL$ink2, linetype = linetype, linewidth = 0.4) +
    geom_hline(yintercept = refs$y, colour = COL$ink2, linetype = linetype, linewidth = 0.4) +
    annotate("label", x = quadrants$x, y = quadrants$y, label = quadrants$label, hjust = quadrants$hjust, vjust = quadrants$vjust,
             size = 3.3, family = FONT_BODY, colour = COL$ink2, fill = COL$surface, border.colour = NA,
             label.padding = unit(0.1, "lines")) +
    geom_point_interactive(aes(fill = fill, tooltip = tip, data_id = nama), shape = 21, size = 3.6, colour = COL$surface, stroke = 0.4) +
    scale_fill_identity() +
    scale_x_continuous(limits = xr, labels = num_label()) +
    scale_y_continuous(limits = yr, labels = num_label()) +
    labs(x = indicator(x)$short, y = indicator(y)$short) +
    theme_lorenz()
  if (is_highlighted(highlighted) && highlighted %in% d$nama) {
    h <- d[d$nama == highlighted, ]
    p <- p + annotate("text", x = h[[x]], y = h[[y]], label = highlighted, vjust = -1.2, size = 3.4, family = FONT_BODY, colour = COL$accent)
  }
  p
}

plot_heatmap <- function(m) {
  labels <- vapply(colnames(m), function(k) indicator(k)$short, "")
  d <- expand.grid(a = seq_len(nrow(m)), b = seq_len(ncol(m)))
  d$r <- m[cbind(d$a, d$b)]
  d$x <- factor(labels[d$b], levels = labels)
  d$y <- factor(labels[d$a], levels = rev(labels))
  ggplot(d, aes(x, y, fill = r)) +
    geom_tile(colour = COL$surface, linewidth = 1) +
    geom_text(aes(label = fmt_num(r, 2)), size = 3.4, family = FONT_BODY, colour = COL$ink) +
    scale_fill_gradientn(colours = DIVERGING, limits = c(-1, 1)) +
    labs(x = NULL, y = NULL) +
    theme_lorenz() + theme(panel.grid.major = element_blank(), axis.text.x = element_text(angle = 30, hjust = 1))
}

plot_anova <- function(a, d, highlighted, national) {
  m <- a$means[order(a$means$mean), ]
  m$y <- seq_len(nrow(m))
  m$tip <- sprintf("%s, %d provinsi<br>rata-rata %s<br>rentang 95%%: %s sampai %s", m$wilayah, m$n, fmt_num(m$mean, 3),
                   fmt_num(m$lower, 3), fmt_num(m$upper, 3))
  d$y <- match(as.character(d$wilayah), m$wilayah) + stats::runif(nrow(d), -0.2, 0.2)
  d$fill <- highlight_fill(d$nama, highlighted, COL$data_light)
  d$tip <- sprintf("%s<br>%s", d$nama, fmt_value(d$gini_total, "gini_total"))
  ggplot() +
    geom_point_interactive(data = d, aes(gini_total, y, fill = fill, tooltip = tip, data_id = nama), shape = 21, size = 2.6,
                           colour = COL$surface, stroke = 0.3) +
    geom_segment(data = m, aes(x = lower, xend = upper, y = y, yend = y), colour = COL$ink, linewidth = 0.9) +
    geom_point_interactive(data = m, aes(mean, y, tooltip = tip), colour = COL$ink, size = 3.6) +
    scale_fill_identity() +
    scale_y_continuous(breaks = m$y, labels = sprintf("%s (%d)", m$wilayah, m$n), limits = c(0.5, nrow(m) + 0.5)) +
    scale_x_continuous(limits = c(0.15, 0.5), labels = num_label()) +
    labs(x = "Gini Ratio", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank()) +
    ref_vline(national, paste0("nasional\n", fmt_num(national, 3)), "national")
}

plot_coef <- function(co, lim) {
  co <- co[order(co$beta), ]
  co$y <- seq_len(nrow(co))
  co$sig <- co$p < 0.05
  co$colour <- ifelse(co$sig, COL$data, COL$data_light)
  co$label <- vapply(co$key, function(k) indicator(k)$short, "")
  co$tip <- sprintf("%s<br>koefisien terstandar %s<br>rentang 95%%: %s sampai %s<br>%s", co$label, fmt_num(co$beta, 2),
                    fmt_num(co$beta_low, 2), fmt_num(co$beta_high, 2), fmt_p(co$p))
  ggplot(co) +
    geom_vline(xintercept = 0, colour = COL$ink2, linewidth = 0.5) +
    geom_segment(aes(x = beta_low, xend = beta_high, y = y, yend = y, colour = colour), linewidth = 1) +
    geom_point_interactive(aes(beta, y, colour = colour, tooltip = tip), size = 3.6) +
    scale_colour_identity() +
    scale_y_continuous(breaks = co$y, labels = ifelse(co$sig, co$label, paste(co$label, "(tidak signifikan)")),
                       limits = c(0.5, nrow(co) + 0.5)) +
    scale_x_continuous(limits = c(-lim, lim), labels = num_label()) +
    labs(x = "Koefisien terstandar", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank())
}

plot_resid <- function(r) {
  d <- data.frame(fitted = r$fitted, resid = r$residuals, nama = r$nama)
  ggplot(d, aes(fitted, resid)) +
    geom_hline(yintercept = 0, colour = COL$ink2, linewidth = 0.4) +
    geom_point_interactive(aes(tooltip = nama, data_id = nama), colour = COL$data, size = 2.6) +
    scale_x_continuous(labels = num_label()) + scale_y_continuous(labels = num_label()) +
    labs(x = "Nilai dugaan", y = "Residual", title = "Residual dan nilai dugaan") +
    theme_lorenz() + theme(plot.title = element_text(size = 12, colour = COL$ink))
}

plot_qq <- function(r) {
  q <- stats::qqnorm(r$residuals, plot.it = FALSE)
  d <- data.frame(x = q$x, y = q$y, nama = r$nama)
  ggplot(d, aes(x, y)) +
    geom_abline(slope = stats::sd(r$residuals), intercept = 0, colour = COL$ink2, linewidth = 0.4) +
    geom_point_interactive(aes(tooltip = nama, data_id = nama), colour = COL$data, size = 2.6) +
    scale_y_continuous(labels = num_label()) +
    labs(x = "Kuantil normal teoretis", y = "Kuantil residual", title = "Q-Q plot residual") +
    theme_lorenz() + theme(plot.title = element_text(size = 12, colour = COL$ink))
}

# Cluster profile in z-scores. Past three clusters colour cannot separate them, so each dot carries its number.
plot_profile <- function(zprofile, colored) {
  labels <- vapply(CLUSTER_VARS, function(k) indicator(k)$short, "")
  n <- nrow(zprofile)
  d <- do.call(rbind, lapply(seq_len(n), function(i) data.frame(
    klaster = zprofile$klaster[i], var = labels, z = unlist(zprofile[i, CLUSTER_VARS]),
    y = rev(seq_along(CLUSTER_VARS)) + (i - (n + 1) / 2) * min(0.18, 0.7 / n), i = i
  )))
  d$colour <- if (colored) {
    vapply(seq_len(nrow(d)), function(j) if (d$klaster[j] %in% names(CLUSTER_COLORS)) CLUSTER_COLORS[[d$klaster[j]]] else unname(CLUSTER_COLORS)[d$i[j]], "")
  } else COL$data
  d$tip <- sprintf("%s<br>%s: z = %s", d$klaster, d$var, fmt_num(d$z, 2))
  lim <- max(2, ceiling(max(abs(d$z))))
  p <- ggplot(d, aes(z, y)) +
    geom_vline(xintercept = 0, colour = COL$ink2, linewidth = 0.5) +
    geom_point_interactive(aes(fill = colour, tooltip = tip, data_id = klaster), shape = 21, size = 3.8, colour = COL$surface, stroke = 0.4) +
    scale_y_continuous(breaks = rev(seq_along(CLUSTER_VARS)), labels = labels, limits = c(0.4, length(CLUSTER_VARS) + 0.6)) +
    scale_x_continuous(limits = c(-lim, lim), labels = num_label()) +
    labs(x = "z-score (0 = rata-rata 38 provinsi)", y = NULL) +
    theme_lorenz() + theme(panel.grid.major.y = element_blank())
  if (!colored) return(p + scale_fill_identity() + geom_text(aes(label = sub("Klaster ", "", klaster)), nudge_x = 0.16, size = 3, family = FONT_BODY,
                                       colour = COL$ink2))
  # Groups are named in a legend, never by colour alone.
  p + scale_fill_identity(guide = "legend", breaks = unname(CLUSTER_COLORS), labels = names(CLUSTER_COLORS), name = NULL) +
    theme(legend.position = "top", legend.justification = "left", legend.text = element_text(colour = COL$ink2))
}

plot_elbow <- function(w, k_selected) {
  d <- data.frame(k = seq_along(w), w = w)
  d$sel <- d$k == k_selected
  d$tip <- sprintf("k = %d<br>jumlah kuadrat dalam klaster %s", d$k, fmt_num(d$w, 1))
  ggplot(d, aes(k, w)) +
    geom_line(colour = COL$data, linewidth = 0.9) +
    geom_point_interactive(aes(colour = ifelse(sel, COL$accent, COL$data), size = ifelse(sel, 3.8, 2.6), tooltip = tip)) +
    scale_colour_identity() + scale_size_identity() +
    scale_x_continuous(breaks = d$k) + scale_y_continuous(labels = num_label()) +
    labs(x = "Jumlah klaster (k)", y = "Jumlah kuadrat dalam klaster", title = "Elbow") +
    theme_lorenz() + theme(plot.title = element_text(size = 12, colour = COL$ink))
}

plot_silhouette <- function(s, k_selected) {
  d <- data.frame(k = 2:6, s = s)
  d$fill <- ifelse(d$k == k_selected, COL$accent, COL$data)
  d$tip <- sprintf("k = %d<br>silhouette %s", d$k, fmt_num(d$s, 3))
  ggplot(d, aes(factor(k), s)) +
    geom_col_interactive(aes(fill = fill, tooltip = tip), width = 0.55) +
    geom_text(aes(label = fmt_num(s, 2)), vjust = -0.5, size = 3.3, family = FONT_BODY, colour = COL$ink2) +
    scale_fill_identity() + scale_y_continuous(limits = c(0, 0.5), labels = num_label()) +
    labs(x = "Jumlah klaster (k)", y = "Rata-rata silhouette", title = "Silhouette") +
    theme_lorenz() + theme(plot.title = element_text(size = 12, colour = COL$ink), panel.grid.major.x = element_blank())
}

plot_small_trend <- function(data, national, key, nama) {
  s <- data[data$nama == nama, ]
  s <- s[order(s$tahun), ]
  s$v <- s[[key]]
  s$tip <- sprintf("%s %d<br>%s", nama, s$tahun, fmt_value(s$v, key))
  nat <- data.frame(tahun = national$tahun, v = national[[key]])
  ggplot() +
    geom_line(data = nat, aes(tahun, v), colour = COL$ink2, linewidth = 0.6, linetype = "dashed") +
    geom_line(data = s, aes(tahun, v), colour = COL$accent, linewidth = 1.1) +
    geom_point_interactive(data = s, aes(tahun, v, tooltip = tip), colour = COL$accent, size = 2.8) +
    annotate("text", x = max(nat$tahun) + 0.06, y = c(tail(nat$v, 1), tail(s$v, 1)), label = c("nasional", short_name(nama)),
             hjust = 0, size = 3.3, family = FONT_BODY, colour = c(COL$ink2, COL$accent)) +
    scale_x_continuous(breaks = nat$tahun, limits = c(min(nat$tahun) - 0.1, max(nat$tahun) + 0.9)) +
    scale_y_continuous(labels = num_label()) +
    labs(x = NULL, y = NULL) +
    theme_lorenz() + theme(panel.grid.major.x = element_blank())
}
