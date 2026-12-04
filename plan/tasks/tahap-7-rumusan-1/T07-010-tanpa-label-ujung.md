# T07-010: Tanpa label ujung di grafik posisi

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Titik ujung grafik posisi Compare tidak lagi diberi nama dan nilai.

## Konteks
Plan 14 bagian 3.4. User: warna dan letak sudah cukup.

## Langkah
1. Hapus seri label "Ujung" dan deteksi layar sempit yang hanya dipakai untuk label itu.
2. Sesuaikan `tools/series_check.R`.

## Verifikasi
- Screenshot Compare; cek browser lulus.

## Di luar scope
Grafik lain.

## Hasil
Selesai 4 Desember 2026. Rasio di kanan tetap; nama dan nilai tertinggi dan terendah ada di tooltip titik ujung.
