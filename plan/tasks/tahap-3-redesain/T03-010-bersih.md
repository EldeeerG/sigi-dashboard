# T03-010: Hapus kode lama, sesuaikan tes

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-006 sampai T03-009 |
| Estimasi | 1 jam |

## Tujuan
Kode halaman lama, leaflet, ggiraph di app, dan teks yang tidak dipakai hilang; `test_server.R` menguji empat halaman
baru.

## Konteks
Plan 09 bagian 6. `R/plots.R` tetap ada untuk ekspor gambar laporan (T03-013), tetapi tidak dimuat app.

## Langkah
1. Hapus `tab_*.R` lama, `plate.R`, `charts.R` yang tidak dipakai, kode atlas di `style.R`.
2. Pindahkan `R/plots.R` ke luar folder yang dimuat otomatis.
3. `test_server.R`: semua kombinasi indikator, tahun, dan provinsi di empat halaman.
4. Jalankan deslop pada file yang diubah tahap 3.

## Verifikasi
- grep `leaflet`, `ggiraph`, `girafe` di `dashboard/R` kosong.
- Kedua tes lulus.

## Di luar scope
Fitur baru.

## Hasil
Selesai 3 Desember 2026.

- Kode halaman lama (`app.R` lama, `tab_*.R`, `plate.R`, `charts.R`, `style.R`, `ui.R`), `tools/build_places.R`, dan
  `data/letak_provinsi.csv` dipindah ke Recycle Bin Windows, bukan dihapus permanen. Fungsi atlas (`PLATE`,
  `grid_code()`, `province_places()`, `load_places()`) dan tesnya dibuang dari `analysis.R`, `data.R`, dan
  `test_analysis.R`.
- `plots.R` (ggplot untuk gambar laporan) dipindah ke `tools/figure_plots.R`; `tools/export_figures.R` belum jalan
  sampai T03-013 menulis ulang temanya dan menyambungkan ke hasil precompute.
- `test_server.R` ditulis ulang untuk empat halaman: semua indikator x tahun x provinsi pilihan, 38 provinsi sebagai
  pilihan, satu sampai tiga provinsi dibandingkan, 15 pasangan korelasi sebagai sumbu scatter, enam saringan pulau,
  tiga kelompok, dan klik peta. Hasil: 1.069 output dirender, 0 gagal (sekitar 1 menit).
- `test_analysis.R`: semua kelompok tes lulus.
- Deslop: parameter `height` yang tidak dipakai di `map_chart()` dan nilai cadangan `%||%` untuk input yang selalu
  terisi dibuang; `ISLAND_COLORS()` diganti `island_colors()` supaya sama dengan `group_colors()`. Tes dijalankan
  ulang setelahnya, tetap 0 gagal, dan app terbuka tanpa error di browser.

Penyimpangan dari plan: grep `leaflet`, `ggiraph`, `girafe` di `dashboard/R` kosong, tetapi `tools/figure_plots.R`
masih memakai ggiraph sampai T03-013.
