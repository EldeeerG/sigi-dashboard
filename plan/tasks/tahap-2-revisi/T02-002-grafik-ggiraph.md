# T02-002: Tema ggplot dan grafik ggiraph

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | T02-001 |
| Estimasi | 2 jam |

## Tujuan
Semua grafik dibuat dengan ggplot2 dan ggiraph memakai satu tema Senjang, dan bisa disimpan sebagai PNG untuk laporan dan poster.

## Konteks
Plan 08 bagian 2 dan 3. Sekarang grafik memakai plotly di R/charts.R dan tab masing-masing.

## Langkah
1. R/charts.R: theme_senjang() (kertas, garis rambut tinta, Source Sans 3), skala warna (data biru, sorotan merah, tangga daratan, klaster), helper girafe() dengan tooltip dan opsi hover seragam, data_id provinsi untuk sorotan.
2. Fungsi grafik murni yang mengembalikan objek ggplot (ranking, dot plot, strip wilayah, dumbbell, tren, korelasi, scatter kuadran, ANOVA, koefisien, profil klaster, elbow, silhouette, tren kecil profil).
3. tools/export_figures.R: menyimpan grafik utama sebagai PNG 300 dpi ke folder figures/ untuk Bab 4 dan poster.
4. Hapus plotly dari app.

## Verifikasi
- Setiap fungsi grafik dipanggil di test_server.R tanpa error.
- tools/export_figures.R menghasilkan PNG yang bisa dibuka.
- Tidak ada pemanggilan plotly tersisa (grep).

## Di luar scope
Peta (T02-003).

## Hasil
Selesai 3 Des 2026.

- `dashboard/R/plots.R` berisi `theme_senjang()`, `as_girafe()`, dan 16 fungsi grafik murni yang mengembalikan objek
  ggplot. Garis acuan dan hitungan kuadran scatter juga dipindah ke sana (`scatter_refs()`, `scatter_quadrants()`),
  supaya app dan skrip ekspor memakai kode yang sama.
- Semua grafik ditampilkan lewat `chart_output()` di `R/ui.R`: tinggi mengikuti grafik, jadi tidak ada pita kosong di
  bawah SVG. Widget dibungkus `div` biasa karena di dalam sel `layout_columns` widget fill dengan tinggi auto jatuh ke
  0 px (ranking di Peta sempat tidak tampil karena ini).
- `tools/export_figures.R` menyimpan 17 grafik 2026 sebagai PNG 300 dpi ke `figures/`, memakai hasil start-up dari
  `app.R`. Font Source Sans 3 terbaca di PNG.
- Verifikasi: `test_server.R` 1475 output, 0 gagal; `test_analysis.R` 0 gagal; grep plotly di kode kosong (sisa hanya di
  plan dan catatan performa lama). Cek visual 1366x768 di Eksplorasi, Analisis, Peta, dan Profil.

Penyimpangan dari plan:
- Helper bernama `as_girafe()`, bukan `girafe()`, supaya tidak menimpa fungsi ggiraph.
- Skrip ekspor butuh paket `ragg` (dipasang 3 Des) untuk PNG dengan font terdaftar. Paket ini tidak dipakai app, jadi
  tidak ikut deploy.
- `test_server.R` sekarang membuka `pdf(NULL)` agar uji tidak meninggalkan `Rplots.pdf` di root project.
