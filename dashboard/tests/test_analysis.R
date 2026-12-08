# Checks that the dashboard's analysis reproduces the numbers in the progress report and plans 03-05.
# Run from the project root: Rscript dashboard/tests/test_analysis.R
# The printed summary at the end is the official number list for the report and poster (plan 04 section 5).

library(testthat)
for (f in c("format.R", "data.R", "analysis.R")) source(file.path("dashboard/R", f))

data <- load_data("dashboard/data/data_bersih.csv")
national <- load_national("dashboard/data/nasional.csv")

test_that("data and national figures load", {
  expect_equal(dim(data)[1], 114)
  expect_equal(national$gini_total, c(0.379, 0.375, 0.368))
  expect_equal(national$persen_miskin, c(9.03, 8.47, 8.07))
  expect_false(anyNA(data$wilayah))
})

test_that("descriptive statistics match base R and report missing values", {
  s <- describe(data, 2026)
  d <- data[data$tahun == 2026, ]
  for (k in c("gini_total", "persen_miskin", "tpt", "ipm", "rata_lama_sekolah", "pengeluaran_per_kapita")) {
    row <- s[s$key == k, ]
    expect_equal(row$mean, mean(d[[k]]))
    expect_equal(row$median, median(d[[k]]))
    expect_equal(row$sd, sd(d[[k]]))
  }
  expect_equal(s$n[s$key == "gini_desa"], 37)
  expect_equal(s$n[s$key == "pdrb_per_kapita"], 0)
  expect_equal(s$key[which.max(s$cv)], "persen_miskin")
  expect_equal(round(s$cv[s$key == "persen_miskin"], 2), 0.62)
})

test_that("gap table matches the progress report", {
  g <- gap_table(data, 2026)
  ratio <- setNames(round(g$ratio, 1), g$key)
  expect_equal(ratio[["persen_miskin"]], 8.8)
  expect_equal(ratio[["gini_total"]], 2.0)
  expect_equal(ratio[["pengeluaran_per_kapita"]], 3.6)
  expect_equal(g$max_prov[g$key == "gini_total"], "DKI Jakarta")
  expect_equal(g$min_prov[g$key == "gini_total"], "Kepulauan Bangka Belitung")
  expect_equal(g$key[1], "persen_miskin")
})

test_that("correlation of Gini Ratio with poverty is weak and not significant", {
  t <- cor_test(data, 2026, "persen_miskin", "gini_total")
  expect_equal(round(t$r, 2), 0.17)
  expect_equal(round(t$p, 2), 0.31)
  expect_equal(interpret_correlation(t, "persen_miskin", "gini_total"),
               "Gini Ratio dan penduduk miskin: korelasi lemah positif, tidak signifikan pada taraf 5% (r = 0,17; p = 0,31).")
})

test_that("ANOVA by region matches the progress report", {
  a <- anova_region(data, 2026)
  expect_equal(round(a$f, 2), 4.79)
  expect_equal(round(a$p, 3), 0.002)
  expect_equal(c(a$df1, a$df2), c(5, 32))
  expect_equal(round(a$shapiro_p, 2), 0.53)
  expect_equal(round(a$bartlett_p, 2), 0.61)
  expect_equal(nrow(a$pairs), 2)
  expect_true(all(a$pairs$higher == "Jawa"))
  expect_setequal(a$pairs$lower, c("Sumatera", "Kalimantan"))
  expect_equal(a$means$wilayah[1], "Jawa")
  expect_match(interpret_anova(a), "F(5; 32) = 4,79; p = 0,002", fixed = TRUE)
})

test_that("regression matches the progress report and plan 05", {
  r <- regression(data, 2026)
  expect_equal(round(r$r2, 2), 0.39)
  expect_equal(round(r$adj_r2, 2), 0.31)
  p <- setNames(r$coefs$p, r$coefs$key)
  expect_lt(p[["persen_miskin"]], 0.001)
  expect_lt(p[["pengeluaran_per_kapita"]], 0.001)
  expect_gt(p[["tpt"]], 0.05)
  expect_gt(p[["rata_lama_sekolah"]], 0.05)
  expect_true(all(r$coefs$vif < 3))
  # Breusch-Pagan, as lmtest::bptest on the same model on 8 December: BP = 2,49; df = 4; p = 0,65 (plan 15).
  expect_equal(round(c(r$bp, r$bp_p), 2), c(2.49, 0.65))
  e <- regression_effects(r)
  expect_equal(round(e$per_poverty_point, 3), 0.006)
  expect_equal(round(e$per_million, 3), 0.015)
  beta <- setNames(round(r$coefs$beta, 2), r$coefs$key)
  expect_equal(unname(beta[c("persen_miskin", "pengeluaran_per_kapita", "tpt", "rata_lama_sekolah")]),
               c(0.75, 0.77, 0.14, 0.03))
  expect_equal(r$influential$nama[1], "Papua Tengah")
  expect_match(interpret_regression(r), "Pengangguran dan lama sekolah tidak berhubungan signifikan", fixed = TRUE)
  no_dki <- regression(data, 2026, exclude = "DKI JAKARTA")
  expect_equal(round(no_dki$r2, 2), 0.30)
})

test_that("k-means with k = 3 reproduces the three clusters", {
  cl <- cluster(data, 3)
  sizes <- setNames(cl$profile$n, cl$profile$klaster)
  expect_equal(sizes[["Banyak warga miskin"]], 6)
  expect_equal(sizes[["Makmur tapi timpang"]], 8)
  expect_equal(sizes[["Lebih merata"]], 24)
  poverty <- cl$members$provinsi[cl$members$klaster == "Banyak warga miskin"]
  expect_setequal(poverty, c("NUSA TENGGARA TIMUR", "PAPUA BARAT", "PAPUA BARAT DAYA",
                             "PAPUA PEGUNUNGAN", "PAPUA SELATAN", "PAPUA TENGAH"))
  affluent <- cl$members$provinsi[cl$members$klaster == "Makmur tapi timpang"]
  expect_setequal(affluent, c("BANTEN", "DI YOGYAKARTA", "DKI JAKARTA", "JAWA BARAT", "KALIMANTAN TIMUR",
                              "KEP. RIAU", "PAPUA", "SULAWESI UTARA"))
  for (k in 2:6) expect_equal(nrow(cluster(data, k)$profile), k)
})

test_that("silhouette prefers k = 2 and k = 3 is weak (plan 04 section 1.3)", {
  s <- round(silhouette_by_k(data), 3)
  expect_equal(s[1:2], c(0.359, 0.288))
})

test_that("poverty down but Gini up lists the six provinces", {
  p <- poverty_down_gini_up(data)
  expect_setequal(p$nama, c("Jambi", "Kalimantan Selatan", "Nusa Tenggara Timur", "Papua Barat",
                            "Sulawesi Utara", "Sumatera Barat"))
  expect_true(all(p$d_gini <= 0.014 + 1e-9))
})

test_that("robustness: ANOVA significant every year, regression holds without DKI", {
  rb <- robustness(data)
  expect_true(all(rb$anova$p < 0.01))
  expect_lt(rb$anova$kruskal_p[rb$anova$tahun == 2026], 0.01)
  expect_true(all(rb$regression$p_miskin < 0.05))
  expect_true(all(rb$regression$p_pengeluaran < 0.05))
})

test_that("urban and rural Gini per island match the progress report (plan 14)", {
  u <- urban_rural_by_island(data, 2026)
  expect_equal(nrow(u), 6)
  mp <- u[u$wilayah == "Maluku-Papua", ]
  expect_equal(round(mp$kota, 3), 0.274)
  expect_equal(round(mp$desa, 3), 0.357)
  expect_equal(sum(u$selisih > 0), 5)
  expect_equal(u$wilayah[1], "Jawa")
  # Jawa without DKI Jakarta, which has no rural figure: urban 0,382 against rural 0,297.
  jw <- u[u$wilayah == "Jawa", ]
  expect_equal(round(c(jw$kota, jw$desa), 3), c(0.382, 0.297))
})

test_that("mean Gini per island fell from 2024 to 2026 on all six islands, not every year (T07-014)", {
  g <- gini_by_island(data)
  expect_equal(nrow(g), 6 * 3)
  at <- function(w, y) round(g$gini[g$wilayah == w & g$tahun == y], 3)
  expect_equal(c(at("Jawa", 2024), at("Jawa", 2026)), c(0.395, 0.382))
  expect_equal(c(at("Maluku-Papua", 2024), at("Maluku-Papua", 2025), at("Maluku-Papua", 2026)), c(0.352, 0.354, 0.342))
  expect_true(all(vapply(REGIONS, function(w) at(w, 2026) < at(w, 2024), TRUE)))
})

test_that("six provinces saw poverty fall and Gini rise, March 2025 to March 2026 (plan 14)", {
  ch <- change_between(data, 2025, 2026)
  expect_equal(nrow(ch), 38)
  both <- sort(ch$nama[ch$d_miskin < 0 & ch$d_gini > 0])
  expect_equal(both, sort(c("Jambi", "Kalimantan Selatan", "Nusa Tenggara Timur", "Papua Barat", "Sulawesi Utara",
                            "Sumatera Barat")))
})

test_that("formatting follows plan 03 section 4", {
  expect_equal(fmt_value(0.435, "gini_total"), "0,435")
  expect_equal(fmt_value(3.96, "persen_miskin"), "3,96%")
  expect_equal(fmt_value(21431, "pengeluaran_per_kapita"), "Rp21.431 ribu")
  expect_equal(fmt_value(11.76, "rata_lama_sekolah"), "11,76 tahun")
  expect_equal(fmt_p(0.0001), "p < 0,001")
  expect_equal(fmt_p(0.31), "p = 0,31")
  expect_equal(p_value(c(0.0001, 0.31)), c("< 0,001", "0,31"))
  expect_equal(display_name("KEP. BANGKA BELITUNG"), "Kepulauan Bangka Belitung")
  expect_equal(display_name("PAPUA BARAT DAYA"), "Papua Barat Daya")
})

test_that("precomputed files match a fresh computation (tools/precompute.R)", {
  o <- load_olahan("dashboard/data/olahan")
  for (y in 2024:2026) {
    a <- anova_region(data, y)
    ao <- o$anova[o$anova$tahun == y, ]
    expect_equal(ao$wilayah, a$means$wilayah)
    expect_equal(ao$mean, a$means$mean)
    expect_equal(unique(ao$f), a$f)
    expect_equal(unique(ao$p), a$p)
    po <- o$anova_pasangan[o$anova_pasangan$tahun == y, ]
    expect_equal(nrow(po), nrow(a$pairs))
    expect_equal(po$higher, a$pairs$higher)
    expect_equal(po$p, a$pairs$p)

    r <- regression(data, y)
    ro <- o$regresi[o$regresi$tahun == y, ]
    expect_equal(ro$key, r$coefs$key)
    expect_equal(ro$estimate, r$coefs$estimate)
    expect_equal(ro$p, r$coefs$p)
    expect_equal(unique(ro$r2), r$r2)

    co <- o$korelasi[o$korelasi$tahun == y & o$korelasi$y == "gini_total", ]
    ref <- cor_with_gini(data, y)
    expect_equal(co$r[match(ref$key, co$x)], ref$r)
    expect_equal(co$p[match(ref$key, co$x)], ref$p)
  }
  cl <- cluster(data, 3)
  expect_equal(o$klaster$nama, cl$members$nama)
  expect_equal(o$klaster$klaster, cl$members$klaster)
  expect_equal(as.vector(table(factor(o$klaster$klaster, levels = cl$order))), c(6, 8, 24))
  expect_setequal(o$batas_sederhana$nama, unique(data$nama))
  expect_equal(unique(o$anova$f[o$anova$tahun == 2026]), 4.79, tolerance = 0.005)
})

# Official number list --------------------------------------------------------------------------
a <- anova_region(data, 2026)
r <- regression(data, 2026)
g <- gap_table(data, 2026)
cl <- cluster(data, 3)
cat("\nAngka resmi (Maret 2026 kecuali disebut lain)\n")
cat("Gini Ratio nasional 2024/2025/2026:", paste(fmt_num(national$gini_total, 3), collapse = " / "), "\n")
cat("Penduduk miskin nasional 2024/2025/2026:", paste(fmt_num(national$persen_miskin, 2), collapse = " / "), "\n")
for (i in seq_len(nrow(g))) {
  cat(sprintf("Kesenjangan %s: %s (%s) / %s (%s) = %s kali\n", tolower_first(indicator(g$key[i])$short), g$max_prov[i],
              fmt_value(g$max[i], g$key[i]), g$min_prov[i], fmt_value(g$min[i], g$key[i]), fmt_num(g$ratio[i], 1)))
}
cat(interpret_anova(a), "\n")
cat(interpret_regression(r), "\n")
cat(interpret_correlation(cor_test(data, 2026, "persen_miskin", "gini_total"), "persen_miskin", "gini_total"), "\n")
cat("Silhouette k = 2..6:", paste(fmt_num(silhouette_by_k(data), 3), collapse = " / "), "\n")
for (i in seq_len(nrow(cl$profile))) cat(sprintf("Klaster %s: %d provinsi\n", cl$profile$klaster[i], cl$profile$n[i]))
