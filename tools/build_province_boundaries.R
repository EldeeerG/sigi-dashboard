# Builds the 38 province boundaries used by the dashboard map.
#
# Source: Badan Informasi Geospasial (BIG), regency/city administrative boundaries,
# scale 1:50,000, 2024 edition, layer 12 of the BATAS_WILAYAH map service.
# Regencies are dissolved into provinces and simplified for screen display.
#
# Run from the project root: Rscript tools/build_province_boundaries.R
# Output: dashboard/data/batas_provinsi_big_2024.csv (geometry stored as WKT)

library(sf)
sf_use_s2(FALSE) # buffer and simplify tolerances below are in degrees

source_url <- paste0(
  "https://geoservices.big.go.id/rbi/rest/services/BATASWILAYAH/BATAS_WILAYAH/MapServer/12/query",
  "?where=1%3D1&outFields=kdppum,wadmpr&maxAllowableOffset=0.002&geometryPrecision=5",
  "&outSR=4326&f=geojson"
)
output_path <- "dashboard/data/batas_provinsi_big_2024.csv"

close_gap <- 0.002  # regencies were generalised separately; buffer out and back to close slivers
max_gap_area <- 0.005 # holes smaller than this (about 60 km2) are slivers, not real features
simplify_tolerance <- 0.012
coordinate_decimals <- 3 # about 110 m; one screen pixel of the national map is about 4 km
min_island_area <- 1e-5  # about 0.12 km2; smaller islets are invisible on the national map

regencies <- st_read(source_url, quiet = TRUE)
stopifnot(nrow(regencies) == 539)
regencies$kdppum <- trimws(regencies$kdppum)
regencies$wadmpr <- trimws(regencies$wadmpr)

fill_small_holes <- function(geom) {
  polygons <- st_cast(st_sfc(geom, crs = 4326), "POLYGON")
  kept <- lapply(polygons, function(p) {
    rings <- unclass(p)
    holes <- rings[-1]
    keep <- vapply(holes, function(r) st_area(st_polygon(list(r))) > max_gap_area, TRUE)
    st_polygon(c(rings[1], holes[keep]))
  })
  st_union(st_sfc(kept, crs = 4326))
}

# st_as_text() rounds to significant digits, not decimals, so coordinates are rounded here instead.
round_coordinates <- function(geom) {
  multi <- st_cast(st_sfc(geom, crs = 4326), "MULTIPOLYGON")[[1]]
  rounded <- st_multipolygon(rapply(unclass(multi), round, how = "list", digits = coordinate_decimals))
  repaired <- st_collection_extract(st_make_valid(st_sfc(rounded, crs = 4326)), "POLYGON")
  parts <- st_cast(st_cast(repaired, "MULTIPOLYGON"), "POLYGON")
  parts <- parts[as.numeric(st_area(st_set_crs(parts, NA))) >= min_island_area] # planar, in square degrees
  st_union(parts)[[1]]
}

codes <- sort(unique(regencies$kdppum))
provinces <- lapply(codes, function(code) {
  parts <- st_make_valid(st_geometry(regencies[regencies$kdppum == code, ]))
  merged <- st_buffer(st_buffer(st_union(parts), close_gap), -close_gap)
  filled <- fill_small_holes(merged[[1]])
  simplified <- st_simplify(filled, preserveTopology = TRUE, dTolerance = simplify_tolerance)
  round_coordinates(st_make_valid(simplified)[[1]])
})

result <- st_sf(
  kode_prov = codes,
  provinsi = regencies$wadmpr[match(codes, regencies$kdppum)],
  geometry = st_sfc(provinces, crs = 4326)
)
stopifnot(nrow(result) == 38, all(st_is_valid(result)))

write.csv(
  data.frame(
    kode_prov = result$kode_prov,
    provinsi = result$provinsi,
    geometry = st_as_text(st_geometry(result), digits = 10)
  ),
  output_path,
  row.names = FALSE
)
cat(sprintf("%d provinces written to %s (%.0f KB)\n", nrow(result), output_path, file.size(output_path) / 1024))
