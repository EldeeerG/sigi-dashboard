# T01-001: Folder dashboard dan paket R

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 20 menit |

## Tujuan
Folder `dashboard/` dan `tools/` ada sesuai plan induk bagian 3.5, berisi data yang dibutuhkan, dan semua paket R
terpasang.

## Konteks
R 4.6.1 terpasang di `C:\Program Files\R\R-4.6.1`, tidak ada di PATH. Paket yang belum ada: `sf`, `leaflet`,
`rsconnect`. `data_bersih.csv` dan CSV sumber BPS ada di zip Drive `project UAS EVD 2026-20261202T150113Z-1-001.zip`.

## Langkah
1. Pasang `sf`, `leaflet`, `rsconnect`, `testthat`, `png` dengan `install.packages()` lewat `Rscript.exe`.
2. Buat `dashboard/`, `dashboard/R/`, `dashboard/data/`, `dashboard/tests/`, `tools/`.
3. Salin `data_bersih.csv` dari zip ke `dashboard/data/`.
4. Salin tiga CSV Gini dan tiga CSV % miskin BPS ke `tools/bps/` sebagai masukan `build_national.R`.

## Verifikasi
- `Rscript -e 'library(sf); library(leaflet); library(rsconnect); library(testthat); library(png)'` keluar tanpa error.
- `dashboard/data/data_bersih.csv` berisi 114 baris dan 19 kolom (dicek dengan `read.csv`).

## Di luar scope
Pembuatan file batas provinsi dan `nasional.csv` (T01-002).

## Hasil
Paket sf, leaflet, rsconnect, testthat, png terpasang (binary CRAN; testthat dibangun untuk R 4.6.2, jalan di 4.6.1). Folder dashboard/{R,data,tests/bukti} dan tools/bps dibuat. data_bersih.csv tersalin, 114 baris 19 kolom. Enam CSV BPS Gini dan P0 tersalin ke tools/bps. Verifikasi: library() kelima paket tanpa error.
