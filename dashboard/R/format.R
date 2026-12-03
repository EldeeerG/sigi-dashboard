# Indonesian number formatting (decimal comma, thousands dot) and indicator metadata.
# Every number shown in the dashboard goes through these helpers (plan 03 section 4).

fmt_num <- function(x, decimals = 2) {
  out <- formatC(x, format = "f", digits = decimals, big.mark = ".", decimal.mark = ",")
  out[is.na(x)] <- "tidak ada data"
  out
}

fmt_signed <- function(x, decimals = 3) {
  paste0(ifelse(x > 0, "+", ifelse(x < 0, "-", "")), fmt_num(abs(x), decimals))
}

# Non-breaking spaces keep "p = 0,002" on one line.
fmt_p <- function(p) {
  vapply(p, function(x) {
    if (x < 0.001) "p < 0,001" else paste0("p = ", fmt_num(x, if (x >= 0.1) 2 else 3))
  }, "")
}

# Indicator metadata (plan 03 section 3). `decimals` and `suffix` drive fmt_value().
INDICATORS <- data.frame(
  key = c("gini_total", "gini_kota", "gini_desa", "persen_miskin", "tpt",
          "rata_lama_sekolah", "pengeluaran_per_kapita", "ipm", "pdrb_per_kapita"),
  full = c("Gini Ratio (perkotaan+perdesaan)", "Gini Ratio daerah perkotaan", "Gini Ratio daerah perdesaan",
           "Persentase penduduk miskin (P0)", "Tingkat pengangguran terbuka (TPT)", "Rata-rata lama sekolah",
           "Pengeluaran riil per kapita yang disesuaikan", "Indeks Pembangunan Manusia (IPM)",
           "PDRB per kapita atas dasar harga berlaku"),
  # "Pengangguran" rather than TPT, so titles match the chip a visitor clicked (plan 13, T06-012).
  short = c("Gini Ratio", "Gini Ratio kota", "Gini Ratio desa", "Penduduk miskin", "Pengangguran", "Lama sekolah",
            "Pengeluaran per kapita", "IPM", "PDRB per kapita"),
  unit = c("indeks 0-1", "indeks 0-1", "indeks 0-1", "persen", "persen", "tahun",
           "ribu rupiah per orang per tahun", "indeks 0-100", "ribu rupiah"),
  period = c("Maret", "Maret", "Maret", "Maret", "Februari", "tahunan", "tahunan", "tahunan", "tahunan"),
  source = c("BPS, Susenas", "BPS, Susenas", "BPS, Susenas", "BPS, Susenas", "BPS, Sakernas",
             "BPS, komponen IPM", "BPS, komponen IPM", "BPS", "BPS"),
  higher_is_worse = c(TRUE, TRUE, TRUE, TRUE, TRUE, FALSE, FALSE, FALSE, FALSE),
  decimals = c(3, 3, 3, 2, 2, 2, 0, 2, 0),
  suffix = c("", "", "", "%", "%", " tahun", "", "", ""),
  prefix = c("", "", "", "", "", "", "Rp", "", "Rp"),
  thousands = c("", "", "", "", "", "", " ribu", "", " ribu"),
  stringsAsFactors = FALSE
)

indicator <- function(key) {
  row <- INDICATORS[INDICATORS$key == key, ]
  stopifnot(nrow(row) == 1)
  row
}

fmt_value <- function(x, key) {
  i <- indicator(key)
  out <- paste0(i$prefix, fmt_num(x, i$decimals), i$thousands, i$suffix)
  out[is.na(x)] <- "tidak ada data"
  out
}

# Province names: data uses upper case; the screen uses official mixed case (plan 03 section 3).
SPECIAL_NAMES <- c(
  "DKI JAKARTA" = "DKI Jakarta",
  "DI YOGYAKARTA" = "DI Yogyakarta",
  "KEP. BANGKA BELITUNG" = "Kepulauan Bangka Belitung",
  "KEP. RIAU" = "Kepulauan Riau"
)

display_name <- function(x) {
  out <- vapply(strsplit(tolower(x), " ", fixed = TRUE), function(w) {
    paste0(toupper(substring(w, 1, 1)), substring(w, 2), collapse = " ")
  }, "")
  special <- x %in% names(SPECIAL_NAMES)
  out[special] <- SPECIAL_NAMES[x[special]]
  out
}

SHORT_NAMES <- c(
  "Nusa Tenggara Barat" = "NTB",
  "Nusa Tenggara Timur" = "NTT",
  "Kepulauan Bangka Belitung" = "Kep. Bangka Belitung",
  "Kepulauan Riau" = "Kep. Riau"
)

short_name <- function(x) {
  out <- x
  hit <- x %in% names(SHORT_NAMES)
  out[hit] <- SHORT_NAMES[x[hit]]
  out
}

# The number alone, for table columns already headed "p".
p_value <- function(p) sub("^p (= )?", "", fmt_p(p))
