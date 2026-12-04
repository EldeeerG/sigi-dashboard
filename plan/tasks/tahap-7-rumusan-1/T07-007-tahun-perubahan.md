# T07-007: Tahun awal dan akhir sebagai kotak tahun

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Scatter perubahan memakai dua kotak tahun "dari" dan "ke" dengan segitiga, sehingga tetap bisa dipakai untuk puluhan tahun.

## Konteks
Plan 14 bagian 3.4. Memakai kotak tahun yang sama dengan pemilih tahun utama (`year_input()`/`year_control()`) tanpa tombol Putar.

## Langkah
1. `year_input()` dan `year_control()` bisa tanpa Putar dan dengan nilai awal lain.
2. Dua kotak di lembar perubahan, bawaan tahun sebelum terakhir dan terakhir; bila tahun awal tidak sebelum tahun akhir, judul meminta tahun awal yang lebih dulu dan grafik tidak berubah.
3. `test_server.R` mencoba pasangan tahun yang sah dan yang terbalik.

## Verifikasi
- Diamati di browser: dua kotak, segitiga, dan ketikan; enam provinsi untuk 2025 ke 2026.

## Di luar scope
Perubahan untuk indikator lain.

## Hasil
Selesai 4 Desember 2026. `year_input()` dan `year_control()` menerima nilai awal dan bisa tanpa Putar; lembar perubahan
memakai kotak "dari" (2025) dan "ke" (2026). Bila tahun awal tidak sebelum tahun akhir, judul meminta tahun awal yang
lebih dulu dan grafik tetap. `test_server.R` mencoba semua pasangan tahun termasuk yang sama dan terbalik.
