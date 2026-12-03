# Saves the report (Bab 4) and poster charts as 300 dpi PNG files in the SIGI style, from the same data and
# analysis functions as the dashboard. Year 2026, no province highlighted.
# Run from the project root: Rscript tools/export_figures.R

suppressPackageStartupMessages({ library(ggplot2); library(ggiraph) })
# Archivo is registered from the local gdtools cache (downloaded once) so ragg measures and draws it.
gdtools::register_gfont("Archivo")

out_dir <- normalizePath("figures", mustWork = FALSE)
dir.create(out_dir, showWarnings = FALSE)

for (f in c("format.R", "data.R", "analysis.R")) source(file.path("dashboard/R", f))
source("tools/figure_plots.R")
DATA <- load_data("dashboard/data/data_bersih.csv")
NATIONAL <- load_national("dashboard/data/nasional.csv")
YEARS <- sort(unique(DATA$tahun))
RESULTS <- list(
  ranges = c(
    setNames(lapply(INDICATORS$key, function(k) fixed_range(DATA, k)), INDICATORS$key),
    list(kota_desa = fixed_range(data.frame(v = unlist(lapply(YEARS, function(y) unlist(kota_desa_means(DATA, y)[c("kota", "desa")])))),
                                 "v", pad = 0.08))
  ),
  anova = setNames(lapply(YEARS, function(y) anova_region(DATA, y)), YEARS),
  regression = setNames(lapply(YEARS, function(y) regression(DATA, y)), YEARS),
  clusters = list("3" = cluster(DATA, 3)),
  wss = wss_by_k(DATA),
  silhouette = silhouette_by_k(DATA)
)
RESULTS$coef_range <- range(unlist(lapply(RESULTS$regression, function(r) c(r$coefs$beta_low, r$coefs$beta_high))))

year <- 2026
d <- year_data(DATA, year)
nat <- function(key) national_value(NATIONAL, key, year)
reg <- RESULTS$regression[[as.character(year)]]
refs <- scatter_refs(d, NATIONAL, "persen_miskin", "gini_total", year)
xr <- RESULTS$ranges$persen_miskin
yr <- RESULTS$ranges$gini_total

set.seed(1) # strip and ANOVA charts jitter their points
figures <- list(
  list("01_sebaran_gini", plot_dots(d, "gini_total", "", RESULTS$ranges$gini_total, nat("gini_total")), 11.5, 2.6),
  list("02_gini_per_wilayah", plot_strip(d, "", nat("gini_total"), RESULTS$ranges$gini_total), 5.6, 3.8),
  list("03_gini_kota_desa", plot_dumbbell(kota_desa_means(DATA, year), RESULTS$ranges$kota_desa), 5.6, 3.8),
  list("04_tren_gini", plot_trend(DATA, NATIONAL, "gini_total", "", RESULTS$ranges$gini_total), 11.5, 4.2),
  list("05_tren_penduduk_miskin", plot_trend(DATA, NATIONAL, "persen_miskin", "", RESULTS$ranges$persen_miskin), 11.5, 4.2),
  list("06_korelasi_dengan_gini", plot_cor(cor_with_gini(DATA, year)), 4.8, 2.8),
  list("07_miskin_dan_gini", plot_scatter(d, "persen_miskin", "gini_total", refs, "", xr, yr,
                                          scatter_quadrants(d, "persen_miskin", "gini_total", refs, xr, yr)), 6.6, 5.2),
  list("08_matriks_korelasi", plot_heatmap(cor_matrix(DATA, year)), 8, 4.6),
  list("09_anova_wilayah", plot_anova(RESULTS$anova[[as.character(year)]], d, "", nat("gini_total")), 11.5, 3.8),
  list("10_koefisien_regresi", plot_coef(reg$coefs, max(abs(RESULTS$coef_range))), 11.5, 2.8),
  list("11_residual_regresi", plot_resid(reg), 5.6, 3.6),
  list("12_qq_residual", plot_qq(reg), 5.6, 3.6),
  list("13_profil_klaster", plot_profile(RESULTS$clusters[["3"]]$zprofile, TRUE), 11.5, 3.4),
  list("14_elbow", plot_elbow(RESULTS$wss, 3), 5.6, 3.4),
  list("15_silhouette", plot_silhouette(RESULTS$silhouette, 3), 5.6, 3.4),
  list("16_urutan_gini_1", plot_rank(d, "gini_total", "", 1, RESULTS$ranges$gini_total, nat("gini_total")), 5.6, 5.8),
  list("17_urutan_gini_2", plot_rank(d, "gini_total", "", 2, RESULTS$ranges$gini_total, nat("gini_total")), 5.6, 5.8)
)

for (f in figures) {
  path <- file.path(out_dir, paste0(f[[1]], ".png"))
  ggsave(path, f[[2]], width = f[[3]], height = f[[4]], dpi = 300, device = ragg::agg_png, bg = COL$surface)
  cat(path, "\n")
}
