# T03-013: Tema ggplot baru dan ekspor ulang figures

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-004 |
| Estimasi | 2 jam |

## Tujuan
17 PNG di `figures/` untuk laporan dan poster memakai palet, huruf, dan logo arah baru.

## Konteks
Plan 09 bagian 3.5. Dikerjakan Minggu 6 Desember setelah dashboard dibekukan.

## Langkah
1. Ganti `theme_senjang()` dengan tema arah baru di `R/plots.R`.
2. Grafik yang di dashboard beranimasi diubah ke bentuk kertas (misalnya tiga panel tahun).
3. `Rscript tools/export_figures.R`; cek setiap PNG.

## Verifikasi
- 17 PNG baru; cek visual label tidak bertabrakan.

## Di luar scope
Isi laporan.

## Hasil
Selesai 3 Desember 2026, lebih awal dari jadwal (Minggu setelah pembekuan).

- `tools/figure_plots.R`: kepala file diganti dengan token Lorenz (lembar `#f8f5ee`, tinta, ultramarin untuk data,
  vermilion untuk sorotan), warna kelompok dan peta panas korelasi sama dengan dashboard, huruf Archivo,
  `theme_lorenz()`. Fungsi khusus app (`as_girafe()`, `shown_width()`, CSS tooltip) dibuang; helper yang dulu ada di
  `charts.R` lama (`fixed_range()`, `national_value()`, `is_highlighted()`, `spread_labels()`) dipindah ke sini.
- `tools/export_figures.R`: tidak lagi memuat `app.R`; menghitung hasil analisis langsung dari fungsi di
  `dashboard/R/analysis.R`, lalu mengekspor 17 PNG 300 dpi ke `figures/`.
- Cek visual: semua angka berkoma desimal, huruf Archivo terbaca di PNG. Dua perbaikan saat cek: profil klaster diberi
  legenda nama kelompok (sebelumnya hanya warna), dan garis nasional di gambar urutan dipindah ke belakang batang dengan
  latar kertas di belakang label nilai supaya tidak menabrak angka.

Penyimpangan dari plan:
- Bentuk grafik dipertahankan seperti versi ggplot sebelumnya (statis, tahun 2026), bukan meniru grafik echarts
  (misalnya scatter tiga panel tahun): isi laporan Bab 4 sudah merujuk bentuk ini, dan gaya sudah sama dengan dashboard
  lewat palet dan huruf.
- Sebaran per wilayah di laporan memakai satu warna data, sedangkan dashboard memberi warna per pulau; di kertas nama
  pulau sudah ada di sumbu.
- `figure_plots.R` masih memakai geom ggiraph (`geom_*_interactive`), yang tetap bisa digambar statis; app tidak memuat
  ggiraph.
