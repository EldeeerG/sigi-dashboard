# Writes every number the report cites to laporan/angka.md, computed with the dashboard's own analysis code, so the
# report never carries a typed figure (plan 15, T08-004). Run from the project root: Rscript tools/report_numbers.R

for (f in c("format.R", "data.R", "analysis.R")) source(file.path("dashboard/R", f))
data <- load_data("dashboard/data/data_bersih.csv")
national <- load_national("dashboard/data/nasional.csv")

out <- character()
say <- function(...) out <<- c(out, paste0(...))
tab <- function(df, digits = 3) {
  df[] <- lapply(df, function(x) if (is.numeric(x)) round(x, digits) else x)
  say("")
  say(paste(capture.output(print(df, row.names = FALSE)), collapse = "\n"))
  say("")
}

say("# Angka laporan\n\nDitulis oleh `tools/report_numbers.R` pada ", format(Sys.Date()), ". Jangan disunting tangan.\n")

say("## Nasional (BPS)")
tab(national)

say("## Pre-processing")
pp <- preprocessing_summary(data)
say("baris ", pp$rows, "; provinsi ", pp$provinces, "; tahun ", paste(pp$years, collapse = ", "),
    "; duplikat provinsi-tahun ", pp$duplicates, "; nilai di luar rentang ", pp$out_of_range)
say("missing: ", paste(names(pp$missing), pp$missing, sep = " = ", collapse = "; "))
say("outlier boxplot 2026: ", paste(names(pp$outliers), vapply(pp$outliers, paste, "", collapse = ", "),
                                    sep = ": ", collapse = " | "))
say("kategori Gini per tahun:")
tab(as.data.frame.matrix(table(data$tahun, data$kategori_gini)))
say("kategori IPM per tahun:")
tab(as.data.frame.matrix(table(data$tahun, data$kategori_ipm)))

for (y in YEARS_ALL <- sort(unique(data$tahun))) {
  say("## Deskriptif ", y)
  tab(describe(data, y))
}

say("## Urutan Gini 2026")
d26 <- year_data(data, 2026L)
r <- d26[order(-d26$gini_total), c("nama", "wilayah", "gini_total", "gini_kota", "gini_desa", "persen_miskin")]
tab(r)

say("## Gini per pulau per tahun (rata-rata provinsi)")
g <- gini_by_island(data)
tab(reshape(g, idvar = "wilayah", timevar = "tahun", direction = "wide"))

say("## Penduduk miskin per pulau per tahun (rata-rata provinsi)")
pm <- aggregate(list(miskin = data$persen_miskin), list(wilayah = data$wilayah, tahun = data$tahun), mean)
tab(reshape(pm, idvar = "wilayah", timevar = "tahun", direction = "wide"), 2)

say("## Provinsi: Gini naik atau turun 2024 ke 2026")
d24 <- year_data(data, 2024L)
ch <- merge(d24[c("nama", "gini_total")], d26[c("nama", "gini_total")], by = "nama", suffixes = c("_24", "_26"))
say("turun ", sum(ch$gini_total_26 < ch$gini_total_24), "; naik ", sum(ch$gini_total_26 > ch$gini_total_24),
    "; tetap ", sum(ch$gini_total_26 == ch$gini_total_24))

say("## Kota dan desa per pulau 2026 (provinsi dengan kedua angka)")
tab(urban_rural_by_island(data, 2026L))
say("provinsi 2026 dengan Gini desa > kota: ",
    paste(d26$nama[!is.na(d26$gini_desa) & d26$gini_desa > d26$gini_kota], collapse = ", "))

say("## Kesenjangan antarprovinsi 2026")
tab(gap_table(data, 2026L))

say("## Kemiskinan turun, Gini naik")
tab(poverty_down_gini_up(data, 2025L, 2026L), 4)
tab(poverty_down_gini_up(data, 2024L, 2026L), 4)

say("## Korelasi dengan Gini 2026")
tab(cor_with_gini(data, 2026L))
say("## Matriks korelasi 2026")
tab(as.data.frame(cor_matrix(data, 2026L)), 2)

say("## ANOVA 2026")
a <- anova_region(data, 2026L)
say("F = ", round(a$f, 2), "; df = ", a$df1, ", ", a$df2, "; p = ", signif(a$p, 3), "; Shapiro p = ", round(a$shapiro_p, 3),
    "; Bartlett p = ", round(a$bartlett_p, 3), "; Kruskal p = ", signif(a$kruskal_p, 3))
tab(a$pairs)
tab(a$means)

say("## Regresi 2026")
reg <- regression(data, 2026L)
say("R2 = ", round(reg$r2, 3), "; R2 adj = ", round(reg$adj_r2, 3), "; F = ", round(reg$f, 2), " (", reg$df1, ", ",
    reg$df2, "); p F = ", signif(pf(reg$f, reg$df1, reg$df2, lower.tail = FALSE), 3), "; Shapiro p = ",
    round(reg$shapiro_p, 3), "; BP = ", round(reg$bp, 2), ", p = ", round(reg$bp_p, 3), "; n = ", reg$n)
fit <- lm(gini_total ~ persen_miskin + tpt + rata_lama_sekolah + pengeluaran_per_kapita, data = d26)
say("intersep = ", signif(coef(fit)[1], 4))
tab(reg$coefs, 5)
tab(reg$influential)
e <- regression_effects(reg)
say("efek per poin miskin = ", round(e$per_poverty_point, 4), "; per Rp1 juta = ", round(e$per_million, 4))

say("## Ketahanan")
rb <- robustness(data)
tab(rb$anova, 4)
tab(rb$regression, 4)
d25 <- year_data(data, 2025L)
pdrb <- lm(gini_total ~ persen_miskin + tpt + rata_lama_sekolah + log(pdrb_per_kapita), data = d25)
s <- summary(pdrb)$coefficients
say("model pembanding 2025 dengan log PDRB: koef = ", round(s["log(pdrb_per_kapita)", 1], 4), ", p = ",
    round(s["log(pdrb_per_kapita)", 4], 3), "; R2 = ", round(summary(pdrb)$r.squared, 3))

say("## Klaster")
say("WSS k = 1..8: ", paste(round(wss_by_k(data), 2), collapse = "; "))
say("Silhouette k = 2..6: ", paste(round(silhouette_by_k(data), 3), collapse = "; "))
cl <- cluster(data, 3)
tab(cl$profile)
tab(cl$zprofile, 2)
for (k in unique(cl$members$klaster)) say(k, ": ", paste(sort(cl$members$nama[cl$members$klaster == k]), collapse = ", "))

writeLines(out, "laporan/angka.md")
cat("saved laporan/angka.md\n")

# The appendix table of every province in 2026, written as Markdown rows for laporan/lampiran.md.
d <- d26
d$klaster <- cl$members$klaster[match(d$nama, cl$members$nama)]
d <- d[order(-d$gini_total), ]
f <- function(x, k) formatC(x, format = "f", digits = k, decimal.mark = ",", big.mark = ".")
rows <- sprintf("| %d | %s | %s | %s | %s | %s | %s | %s | %s | %s |", seq_len(nrow(d)), d$nama, d$wilayah,
                f(d$gini_total, 3), f(d$gini_kota, 3), ifelse(is.na(d$gini_desa), "-", f(d$gini_desa, 3)),
                f(d$persen_miskin, 2), f(d$tpt, 2), f(d$rata_lama_sekolah, 2), d$klaster)
writeLines(c("| No | Provinsi | Pulau | Gini | Gini kota | Gini desa | Miskin (%) | TPT (%) | Lama sekolah | Klaster |",
             "|---|---|---|---|---|---|---|---|---|---|", rows), "laporan/tabel-data-2026.md")
cat("saved laporan/tabel-data-2026.md\n")
