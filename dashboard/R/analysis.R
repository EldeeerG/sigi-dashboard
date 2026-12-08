# Pure analysis functions: data frames in, numbers and sentences out. No UI, no file access.
# Methods match the group's analysis script (preprocessing data SDGs 10.R) so the numbers are identical.

DESCRIBED <- c("gini_total", "gini_kota", "gini_desa", "persen_miskin", "tpt", "ipm",
               "rata_lama_sekolah", "pengeluaran_per_kapita", "pdrb_per_kapita")
GAP_INDICATORS <- c("gini_total", "persen_miskin", "pengeluaran_per_kapita", "rata_lama_sekolah", "ipm", "tpt")
CORRELATES <- c("persen_miskin", "tpt", "ipm", "rata_lama_sekolah", "pengeluaran_per_kapita")
PREDICTORS <- c("persen_miskin", "tpt", "rata_lama_sekolah", "pengeluaran_per_kapita")
CLUSTER_VARS <- c("gini_total", "persen_miskin", "tpt", "rata_lama_sekolah", "pengeluaran_per_kapita")
CLUSTER_YEAR <- 2026L
CLUSTER_NAMES <- c(poverty = "Banyak warga miskin",
                   affluent = "Makmur tapi timpang",
                   lower = "Lebih merata")

year_data <- function(data, year) data[data$tahun == year, ]

# Descriptive statistics ----------------------------------------------------------------------

describe <- function(data, year) {
  d <- year_data(data, year)
  rows <- lapply(DESCRIBED, function(key) {
    x <- d[[key]]
    ok <- !is.na(x)
    if (!any(ok)) {
      return(data.frame(key = key, n = 0L, mean = NA, median = NA, sd = NA, min = NA, min_prov = NA,
                        max = NA, max_prov = NA, cv = NA))
    }
    data.frame(key = key, n = sum(ok), mean = mean(x[ok]), median = median(x[ok]), sd = sd(x[ok]),
               min = min(x[ok]), min_prov = d$nama[ok][which.min(x[ok])],
               max = max(x[ok]), max_prov = d$nama[ok][which.max(x[ok])],
               cv = sd(x[ok]) / mean(x[ok]))
  })
  do.call(rbind, rows)
}

gap_table <- function(data, year) {
  s <- describe(data, year)
  s <- s[s$key %in% GAP_INDICATORS, c("key", "max", "max_prov", "min", "min_prov")]
  s$ratio <- s$max / s$min
  s[order(-s$ratio), ]
}

rank_desc <- function(x) rank(-x, ties.method = "min", na.last = "keep")

# Mean urban and rural Gini Ratio per island for one year, largest urban lead first (plan 14, 3.2). Only provinces with
# both figures count, so the two means compare the same provinces: DKI Jakarta has no rural area and is left out.
urban_rural_by_island <- function(data, year) {
  d <- year_data(data, year)
  d <- d[complete.cases(d$gini_kota, d$gini_desa), ]
  out <- do.call(rbind, lapply(REGIONS, function(w) {
    x <- d[d$wilayah == w, ]
    data.frame(wilayah = w, kota = mean(x$gini_kota, na.rm = TRUE), desa = mean(x$gini_desa, na.rm = TRUE))
  }))
  out$selisih <- out$kota - out$desa
  out[order(-out$selisih), ]
}

# Mean Gini Ratio of the provinces of each island in each year (T07-014). An average of provinces, not a BPS figure.
gini_by_island <- function(data) {
  aggregate(list(gini = data$gini_total), list(wilayah = data$wilayah, tahun = data$tahun), mean)
}

# Change per province from one year to another: poverty in percentage points and Gini Ratio (plan 14, 3.3).
change_between <- function(data, from, to) {
  a <- year_data(data, from)
  b <- year_data(data, to)
  b <- b[match(a$nama, b$nama), ]
  data.frame(nama = a$nama, wilayah = a$wilayah, d_miskin = b$persen_miskin - a$persen_miskin,
             d_gini = b$gini_total - a$gini_total)
}

# Correlation --------------------------------------------------------------------------------

cor_test <- function(data, year, x, y) {
  d <- year_data(data, year)
  ok <- complete.cases(d[[x]], d[[y]])
  t <- cor.test(d[[x]][ok], d[[y]][ok])
  list(r = unname(t$estimate), p = t$p.value, n = sum(ok))
}

cor_with_gini <- function(data, year) {
  rows <- lapply(CORRELATES, function(key) {
    t <- cor_test(data, year, key, "gini_total")
    data.frame(key = key, r = t$r, p = t$p)
  })
  out <- do.call(rbind, rows)
  out[order(-out$r), ]
}

cor_matrix <- function(data, year) {
  keys <- c("gini_total", CORRELATES)
  cor(year_data(data, year)[keys])
}

correlation_word <- function(r) {
  a <- abs(r)
  strength <- ifelse(a < 0.3, "lemah", ifelse(a < 0.5, "sedang", "kuat"))
  paste(strength, ifelse(r >= 0, "positif", "negatif"))
}

# ANOVA by region ----------------------------------------------------------------------------

anova_region <- function(data, year) {
  d <- year_data(data, year)
  fit <- aov(gini_total ~ wilayah, data = d)
  tab <- summary(fit)[[1]]
  tukey <- TukeyHSD(fit)$wilayah
  # Row names are "A-B", and two region names contain a hyphen themselves, so match against the known names.
  first <- vapply(rownames(tukey), function(rn) {
    REGIONS[vapply(REGIONS, function(r) startsWith(rn, paste0(r, "-")) && substring(rn, nchar(r) + 2) %in% REGIONS, TRUE)]
  }, "")
  tukey <- data.frame(a = first, b = substring(rownames(tukey), nchar(first) + 2),
                      diff = tukey[, "diff"], p = tukey[, "p adj"], row.names = NULL)
  # Report each significant pair as "higher region vs lower region".
  sig <- tukey[tukey$p < 0.05, ]
  sig$higher <- ifelse(sig$diff > 0, sig$a, sig$b)
  sig$lower <- ifelse(sig$diff > 0, sig$b, sig$a)
  sig$diff <- abs(sig$diff)
  means <- do.call(rbind, lapply(levels(d$wilayah), function(w) {
    x <- d$gini_total[d$wilayah == w]
    half <- qt(0.975, length(x) - 1) * sd(x) / sqrt(length(x))
    data.frame(wilayah = w, n = length(x), mean = mean(x), lower = mean(x) - half, upper = mean(x) + half)
  }))
  list(
    f = tab$`F value`[1], df1 = tab$Df[1], df2 = tab$Df[2], p = tab$`Pr(>F)`[1],
    shapiro_p = shapiro.test(residuals(fit))$p.value,
    bartlett_p = bartlett.test(gini_total ~ wilayah, data = d)$p.value,
    kruskal_p = kruskal.test(gini_total ~ wilayah, data = d)$p.value,
    pairs = sig[order(sig$p), c("higher", "lower", "diff", "p")],
    means = means[order(-means$mean), ]
  )
}

# Linear regression --------------------------------------------------------------------------

regression <- function(data, year, exclude = character()) {
  d <- year_data(data, year)
  d <- d[!d$provinsi %in% exclude, ]
  fit <- lm(gini_total ~ persen_miskin + tpt + rata_lama_sekolah + pengeluaran_per_kapita, data = d)
  s <- summary(fit)
  ci <- confint(fit)[PREDICTORS, ]
  scale <- vapply(PREDICTORS, function(k) sd(d[[k]]), 0) / sd(d$gini_total)
  coefs <- data.frame(
    key = PREDICTORS,
    estimate = coef(fit)[PREDICTORS],
    p = s$coefficients[PREDICTORS, "Pr(>|t|)"],
    vif = car::vif(fit)[PREDICTORS],
    beta = coef(fit)[PREDICTORS] * scale,
    beta_low = ci[, 1] * scale,
    beta_high = ci[, 2] * scale,
    row.names = NULL
  )
  cooks <- cooks.distance(fit)
  limit <- 4 / nrow(d)
  influential <- data.frame(nama = d$nama[cooks > limit], cooks = cooks[cooks > limit])
  # Studentized Breusch-Pagan test for constant error variance (Koenker's version, as lmtest::bptest):
  # n times R-squared of the squared residuals regressed on the predictors (plan 15).
  aux <- lm(residuals(fit)^2 ~ ., data = d[PREDICTORS])
  bp <- nrow(d) * summary(aux)$r.squared
  list(
    coefs = coefs, r2 = s$r.squared, adj_r2 = s$adj.r.squared, n = nrow(d),
    f = unname(s$fstatistic["value"]), df1 = unname(s$fstatistic["numdf"]), df2 = unname(s$fstatistic["dendf"]),
    shapiro_p = shapiro.test(residuals(fit))$p.value,
    bp = bp, bp_p = pchisq(bp, length(PREDICTORS), lower.tail = FALSE),
    influential = influential[order(-influential$cooks), ],
    fitted = fitted(fit), residuals = residuals(fit), nama = d$nama
  )
}

# Effects in units a reader can picture: per 1 percentage point of poverty, per Rp1 million of expenditure.
regression_effects <- function(reg) {
  e <- setNames(reg$coefs$estimate, reg$coefs$key)
  list(per_poverty_point = e[["persen_miskin"]], per_million = e[["pengeluaran_per_kapita"]] * 1000)
}

# Clustering ---------------------------------------------------------------------------------

cluster_matrix <- function(data) scale(year_data(data, CLUSTER_YEAR)[CLUSTER_VARS])

wss_by_k <- function(data, ks = 1:8) {
  z <- cluster_matrix(data)
  vapply(ks, function(k) {
    set.seed(123)
    kmeans(z, centers = k, nstart = 25)$tot.withinss
  }, 0)
}

silhouette_by_k <- function(data, ks = 2:6) {
  z <- cluster_matrix(data)
  dz <- dist(z)
  vapply(ks, function(k) {
    set.seed(123)
    km <- kmeans(z, centers = k, nstart = 25)
    mean(cluster::silhouette(km$cluster, dz)[, "sil_width"])
  }, 0)
}

# Clusters are relabelled so that ids do not depend on kmeans' random numbering:
# for k = 3 they get names from their profile (plan 03 section 6); otherwise they are numbered by size.
cluster <- function(data, k) {
  d <- year_data(data, CLUSTER_YEAR)
  z <- cluster_matrix(data)
  set.seed(123)
  km <- kmeans(z, centers = k, nstart = 25)
  raw <- aggregate(d[CLUSTER_VARS], list(id = km$cluster), mean)
  zp <- aggregate(as.data.frame(z), list(id = km$cluster), mean)
  sizes <- as.vector(table(factor(km$cluster, levels = raw$id)))
  if (k == 3) {
    poverty <- raw$id[which.max(raw$persen_miskin)]
    rest <- raw[raw$id != poverty, ]
    affluent <- rest$id[which.max(rest$pengeluaran_per_kapita)]
    lower <- setdiff(raw$id, c(poverty, affluent))
    labels <- setNames(unname(CLUSTER_NAMES[c("poverty", "affluent", "lower")]), c(poverty, affluent, lower))
  } else {
    by_size <- raw$id[order(-sizes)]
    labels <- setNames(paste("Klaster", seq_len(k)), by_size)
  }
  label_of <- function(id) unname(labels[as.character(id)])
  members <- data.frame(provinsi = d$provinsi, nama = d$nama, klaster = label_of(km$cluster))
  profile <- data.frame(klaster = label_of(raw$id), n = sizes, raw[CLUSTER_VARS])
  zprofile <- data.frame(klaster = label_of(zp$id), zp[CLUSTER_VARS])
  ord <- if (k == 3) unname(CLUSTER_NAMES) else paste("Klaster", seq_len(k))
  list(
    k = k,
    members = members[order(match(members$klaster, ord), members$nama), ],
    profile = profile[match(ord, profile$klaster), ],
    zprofile = zprofile[match(ord, zprofile$klaster), ],
    order = ord
  )
}

# Urban and rural Gini Ratio per region, over provinces that have both values (plan 06 section 1.2).
kota_desa_means <- function(data, year) {
  d <- year_data(data, year)
  d <- d[!is.na(d$gini_desa), ]
  out <- data.frame(wilayah = levels(d$wilayah),
                    kota = as.numeric(tapply(d$gini_kota, d$wilayah, mean)),
                    desa = as.numeric(tapply(d$gini_desa, d$wilayah, mean)))
  out$gap <- out$kota - out$desa
  out[order(out$gap), ]
}

# Pre-processing facts, recomputed from the cleaned data so the Data dan metode tab never states a typed number.
preprocessing_summary <- function(data) {
  numeric_keys <- INDICATORS$key
  missing <- vapply(numeric_keys, function(k) sum(is.na(data[[k]])), 0L)
  d26 <- year_data(data, 2026L)
  outlier_keys <- c("gini_total", "persen_miskin", "tpt", "ipm", "rata_lama_sekolah", "pengeluaran_per_kapita")
  outliers <- lapply(setNames(outlier_keys, outlier_keys), function(k) {
    out <- boxplot.stats(d26[[k]])$out
    d26$nama[d26[[k]] %in% out]
  })
  list(
    rows = nrow(data), provinces = length(unique(data$provinsi)), years = sort(unique(data$tahun)),
    missing = missing[missing > 0],
    duplicates = sum(duplicated(data[c("provinsi", "tahun")])),
    out_of_range = sum(data$gini_total < 0 | data$gini_total > 1, data$persen_miskin < 0 | data$persen_miskin > 100,
                       data$ipm < 0 | data$ipm > 100, data$rata_lama_sekolah > data$hls, na.rm = TRUE),
    outliers = outliers[lengths(outliers) > 0]
  )
}

# Change between years -----------------------------------------------------------------------

# Provinces where poverty fell but the Gini Ratio rose between two years.
poverty_down_gini_up <- function(data, from = 2025L, to = 2026L) {
  a <- year_data(data, from)
  b <- year_data(data, to)
  m <- merge(a[c("provinsi", "nama", "gini_total", "persen_miskin")],
             b[c("provinsi", "gini_total", "persen_miskin")], by = "provinsi", suffixes = c("_a", "_b"))
  m$d_gini <- m$gini_total_b - m$gini_total_a
  m$d_miskin <- m$persen_miskin_b - m$persen_miskin_a
  out <- m[m$d_gini > 0 & m$d_miskin < 0, c("nama", "d_gini", "d_miskin")]
  out[order(out$d_gini), ]
}

# Robustness (plan 04 section 1.4) ----------------------------------------------------------

robustness <- function(data) {
  years <- sort(unique(data$tahun))
  anova_by_year <- do.call(rbind, lapply(years, function(y) {
    a <- anova_region(data, y)
    data.frame(tahun = y, f = a$f, p = a$p, kruskal_p = a$kruskal_p)
  }))
  reg_rows <- function(label, reg) {
    data.frame(model = label, r2 = reg$r2,
               p_miskin = reg$coefs$p[reg$coefs$key == "persen_miskin"],
               p_pengeluaran = reg$coefs$p[reg$coefs$key == "pengeluaran_per_kapita"],
               p_tpt = reg$coefs$p[reg$coefs$key == "tpt"],
               p_sekolah = reg$coefs$p[reg$coefs$key == "rata_lama_sekolah"])
  }
  regression_rows <- do.call(rbind, c(
    lapply(years, function(y) reg_rows(paste("Maret", y), regression(data, y))),
    list(reg_rows("Maret 2026 tanpa DKI Jakarta", regression(data, 2026L, exclude = "DKI JAKARTA")))
  ))
  list(anova = anova_by_year, regression = regression_rows, influential = regression(data, 2026L)$influential)
}

# Sentences (plan 03 section 5.5, plan 05 section 3.2) --------------------------------------

significance_phrase <- function(p) {
  if (p < 0.05) "berbeda signifikan" else "tidak berbeda signifikan"
}

interpret_anova <- function(a) {
  first <- sprintf("Rata-rata Gini Ratio %s antarwilayah pada taraf 5%% (F(%d; %d) = %s; %s).",
                   significance_phrase(a$p), a$df1, a$df2, fmt_num(a$f, 2), fmt_p(a$p))
  if (nrow(a$pairs) == 0) return(first)
  by_higher <- split(a$pairs, a$pairs$higher)
  parts <- vapply(names(by_higher), function(h) {
    rows <- by_higher[[h]]
    others <- sprintf("%s (selisih %s; %s)", rows$lower, fmt_num(rows$diff, 3), fmt_p(rows$p))
    sprintf("rata-rata provinsi di %s lebih tinggi daripada %s", h, paste(others, collapse = " dan "))
  }, "")
  paste0(first, " Pasangan yang berbeda: ", paste(parts, collapse = "; "), ".")
}

interpret_assumption <- function(p, name) {
  sprintf("%s: %s, %s.", name, fmt_p(p), if (p >= 0.05) "terpenuhi" else "tidak terpenuhi")
}

interpret_regression <- function(reg) {
  sig <- reg$coefs[reg$coefs$p < 0.05, ]
  nonsig <- reg$coefs[reg$coefs$p >= 0.05, ]
  fit <- sprintf("Empat indikator bersama-sama menjelaskan %s%% variasi Gini Ratio antarprovinsi (R² = %s; R² terkoreksi = %s).",
                 fmt_num(100 * reg$r2, 0), fmt_num(reg$r2, 2), fmt_num(reg$adj_r2, 2))
  e <- regression_effects(reg)
  effects <- character()
  if ("persen_miskin" %in% sig$key) {
    effects <- c(effects, sprintf("Dengan indikator lain tetap, provinsi yang penduduk miskinnya 1 poin persen lebih tinggi memiliki Gini Ratio rata-rata %s %s.",
                                  fmt_num(abs(e$per_poverty_point), 3), if (e$per_poverty_point > 0) "lebih tinggi" else "lebih rendah"))
  }
  if ("pengeluaran_per_kapita" %in% sig$key) {
    effects <- c(effects, sprintf("Provinsi dengan pengeluaran per kapita Rp1 juta per tahun lebih tinggi memiliki Gini Ratio rata-rata %s %s.",
                                  fmt_num(abs(e$per_million), 3), if (e$per_million > 0) "lebih tinggi" else "lebih rendah"))
  }
  if (nrow(nonsig) > 0) {
    labels <- vapply(nonsig$key, function(k) indicator(k)$short, "")
    labels[-1] <- vapply(labels[-1], tolower_first, "")
    effects <- c(effects, sprintf("%s tidak berhubungan signifikan pada taraf 5%%.", paste(labels, collapse = " dan ")))
  }
  paste(c(fit, effects), collapse = " ")
}

interpret_correlation <- function(t, x, y) {
  base <- sprintf("%s dan %s: korelasi %s", indicator(y)$short, tolower_first(indicator(x)$short), correlation_word(t$r))
  if (t$p >= 0.05) base <- paste0(base, ", tidak signifikan pada taraf 5%")
  sprintf("%s (r = %s; %s).", base, fmt_num(t$r, 2), fmt_p(t$p))
}

tolower_first <- function(s) {
  # Keep acronyms (TPT, IPM, PDRB) and the proper name Gini as they are.
  if (grepl("^([A-Z]{2,}|Gini)", s)) s else paste0(tolower(substring(s, 1, 1)), substring(s, 2))
}

# One sentence per cluster from its z-score profile (plan 05 section 3.2).
interpret_cluster <- function(zrow) {
  above <- CLUSTER_VARS[unlist(zrow[CLUSTER_VARS]) > 0.5]
  below <- CLUSTER_VARS[unlist(zrow[CLUSTER_VARS]) < -0.5]
  name_list <- function(keys) paste(vapply(keys, function(k) tolower_first(indicator(k)$short), ""), collapse = ", ")
  parts <- c(if (length(above)) paste(name_list(above), "jauh di atas rata-rata"),
             if (length(below)) paste(name_list(below), "jauh di bawah rata-rata"))
  if (!length(parts)) {
    z <- unlist(zrow[CLUSTER_VARS])
    far <- CLUSTER_VARS[which.max(abs(z))]
    return(sprintf("Semua indikator dekat rata-rata 38 provinsi; paling jauh %s (z = %s, %s rata-rata).",
                   tolower_first(indicator(far)$short), fmt_num(z[[far]], 2), if (z[[far]] < 0) "di bawah" else "di atas"))
  }
  out <- paste(parts, collapse = "; ")
  paste0(toupper(substring(out, 1, 1)), substring(out, 2), ".")
}
