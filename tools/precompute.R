# Writes dashboard/data/olahan/: every analysis result and the simplified map geometry the app shows, computed once
# so the app only reads CSV files at start-up (plan 09 section 3.1, plan 10).
# Run from the project root after changing the data or the analysis: Rscript tools/precompute.R
# tests/test_analysis.R checks that these files match a fresh computation.

for (f in c("format.R", "data.R", "analysis.R")) source(file.path("dashboard/R", f))

out_dir <- "dashboard/data/olahan"
dir.create(out_dir, showWarnings = FALSE)
data <- load_data("dashboard/data/data_bersih.csv")
years <- sort(unique(data$tahun))

save <- function(df, name) {
  write.csv(df, file.path(out_dir, name), row.names = FALSE)
  cat(sprintf("%-26s %4d rows\n", name, nrow(df)))
}

# Map geometry: simplified with shared borders kept, one GeoJSON geometry per province, named as in the data.
bounds <- load_boundaries("dashboard/data/batas_provinsi_big_2024.csv")
simple <- rmapshaper::ms_simplify(bounds["provinsi_data"], keep = 0.1, keep_shapes = TRUE)
save(data.frame(
  nama = display_name(simple$provinsi_data),
  geometry = vapply(seq_len(nrow(simple)), function(i) {
    geojsonsf::sfc_geojson(sf::st_geometry(simple)[i], digits = 3)
  }, "")
), "batas_sederhana.csv")

anova <- lapply(setNames(years, years), function(y) anova_region(data, y))
save(do.call(rbind, lapply(years, function(y) {
  a <- anova[[as.character(y)]]
  data.frame(tahun = y, a$means, f = a$f, df1 = a$df1, df2 = a$df2, p = a$p, row.names = NULL)
})), "anova.csv")
save(do.call(rbind, lapply(years, function(y) {
  pairs <- anova[[as.character(y)]]$pairs
  if (nrow(pairs) == 0) return(NULL)
  data.frame(tahun = y, pairs, row.names = NULL)
})), "anova_pasangan.csv")

save(do.call(rbind, lapply(years, function(y) {
  r <- regression(data, y)
  data.frame(tahun = y, r$coefs[c("key", "estimate", "p", "beta", "beta_low", "beta_high")],
             r2 = r$r2, adj_r2 = r$adj_r2, n = r$n, row.names = NULL)
})), "regresi.csv")

keys <- c("gini_total", CORRELATES)
save(do.call(rbind, lapply(years, function(y) {
  pairs <- expand.grid(x = keys, y = keys, stringsAsFactors = FALSE)
  pairs <- pairs[pairs$x != pairs$y, ]
  tests <- Map(function(x, yk) cor_test(data, y, x, yk), pairs$x, pairs$y)
  data.frame(tahun = y, pairs, r = vapply(tests, `[[`, 0, "r"), p = vapply(tests, `[[`, 0, "p"), row.names = NULL)
})), "korelasi.csv")

k3 <- cluster(data, 3)
save(k3$members, "klaster.csv")
save(data.frame(
  klaster = rep(k3$profile$klaster, each = length(CLUSTER_VARS)),
  n = rep(k3$profile$n, each = length(CLUSTER_VARS)),
  key = rep(CLUSTER_VARS, nrow(k3$profile)),
  nilai = as.vector(t(as.matrix(k3$profile[CLUSTER_VARS]))),
  z = as.vector(t(as.matrix(k3$zprofile[CLUSTER_VARS])))
), "klaster_profil.csv")
