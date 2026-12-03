# Extracts the national (INDONESIA) March figures from the BPS source tables.
#
# Inputs: tools/bps/ (BPS CSV exports of Gini Ratio and P0 by province, 2024-2026)
# Output: dashboard/data/nasional.csv with columns tahun, gini_total, persen_miskin
#
# Run from the project root: Rscript tools/build_national.R

years <- 2024:2026
march_total_column <- 8 # "Perkotaan+Perdesaan" (Gini) or "Jumlah" (P0), Semester 1 (Maret)

read_indonesia <- function(path) {
  rows <- read.csv(path, header = FALSE, colClasses = "character", fileEncoding = "UTF-8-BOM")
  row <- rows[trimws(rows[[1]]) == "INDONESIA", ]
  stopifnot(nrow(row) == 1)
  as.numeric(row[[march_total_column]])
}

national <- data.frame(
  tahun = years,
  gini_total = vapply(years, function(y) {
    read_indonesia(sprintf("tools/bps/Gini Ratio Menurut Provinsi dan Daerah, %d.csv", y))
  }, 0),
  persen_miskin = vapply(years, function(y) {
    read_indonesia(sprintf("tools/bps/Persentase Penduduk Miskin (P0) Menurut Provinsi dan Daerah, %d.csv", y))
  }, 0)
)
stopifnot(!anyNA(national))

write.csv(national, "dashboard/data/nasional.csv", row.names = FALSE)
print(national)
