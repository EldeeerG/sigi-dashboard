# File input. Everything else in R/ works on the data frames returned here.

REGIONS <- c("Sumatera", "Jawa", "Bali-Nusa Tenggara", "Kalimantan", "Sulawesi", "Maluku-Papua")

# Boundary names from BIG that differ from the BPS spelling in data_bersih.csv.
BOUNDARY_TO_DATA <- c(
  "DAERAH ISTIMEWA YOGYAKARTA" = "DI YOGYAKARTA",
  "KEPULAUAN BANGKA BELITUNG" = "KEP. BANGKA BELITUNG",
  "KEPULAUAN RIAU" = "KEP. RIAU"
)

require_file <- function(path) {
  if (!file.exists(path)) stop("Data file not found: ", path, call. = FALSE)
  path
}

load_data <- function(path) {
  d <- read.csv(require_file(path), stringsAsFactors = FALSE)
  d$tahun <- as.integer(d$tahun)
  d$wilayah <- factor(d$wilayah, levels = REGIONS)
  d$nama <- display_name(d$provinsi)
  d
}

load_national <- function(path) {
  read.csv(require_file(path))
}

# Results written by tools/precompute.R, one data frame per file name without ".csv".
load_olahan <- function(dir) {
  files <- list.files(require_file(dir), pattern = "\\.csv$", full.names = TRUE)
  setNames(lapply(files, read.csv, stringsAsFactors = FALSE), sub("\\.csv$", "", basename(files)))
}

# One GeoJSON FeatureCollection from the per-province geometries, with the province name as the feature name
# that echarts joins on. Built as text so the app does not load sf.
map_geojson <- function(bounds) {
  features <- sprintf('{"type":"Feature","properties":{"name":%s},"geometry":%s}',
                      vapply(bounds$nama, function(n) jsonlite::toJSON(n, auto_unbox = TRUE), ""),
                      bounds$geometry)
  paste0('{"type":"FeatureCollection","features":[', paste(features, collapse = ","), "]}")
}

load_boundaries <- function(path) {
  b <- read.csv(require_file(path), colClasses = "character")
  b$provinsi_data <- toupper(b$provinsi)
  renamed <- b$provinsi_data %in% names(BOUNDARY_TO_DATA)
  b$provinsi_data[renamed] <- BOUNDARY_TO_DATA[b$provinsi_data[renamed]]
  sf::st_as_sf(b, wkt = "geometry", crs = 4326)
}
