# T06-002: Garis tren, kota-desa satu provinsi, tooltip Urutan

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Garis tren tampil, grafik kota-desa benar untuk satu provinsi, tooltip Urutan berisi angka.

## Konteks
Plan 13 bagian 2 (P2 sampai P4) dan 3.1.

## Langkah
1. `scatter_chart()`: titik garis tren dengan `unname()`.
2. Data sumbu kategori dan legenda dari pilihan pengunjung lewat `as.list()`; telusuri semua `data =` di `R/`.
3. `rank_chart()`: tooltip teks jadi per provinsi.
4. `tools/series_check.R`: garis tren berupa pasangan angka; sumbu kota-desa berupa daftar untuk satu provinsi (diuji dengan DKI Jakarta dan Bali); tooltip Urutan tanpa "{@".

## Verifikasi
- `tools/series_check.R` lulus; screenshot scatter dengan garis tren dan kota-desa dengan satu provinsi.

## Di luar scope
Gaya garis acuan (T06-003).

## Hasil
Selesai 4 Desember 2026.
- Garis tren: `unname(coef(...))`; titiknya sekarang pasangan angka.
- Kota-desa: sumbu kategori `as.list(picked)`. Penelusuran `data =` di `R/` tidak menemukan sumbu atau legenda lain
  yang bisa berisi satu nilai dari pilihan pengunjung (sumbu tahun, pulau, dan indikator selalu lebih dari satu).
- Urutan: tooltip teks jadi per batang; label angka tetap memakai `{@teks}` karena label membacanya.
- `tools/series_check.R`: garis tren dua pasangan angka, kota-desa berupa daftar dengan 1 titik untuk DKI Jakarta dan
  2 untuk Bali, tooltip Urutan tanpa "{@". Lulus di 1366x700 dan 375x812.
