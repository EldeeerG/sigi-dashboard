# T06-003: Garis acuan Indonesia

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | T06-002 |
| Estimasi | 45 menit |

## Tujuan
Garis Indonesia terlihat jelas di Urutan, scatter, sebaran pulau, dan Compare.

## Konteks
Plan 13 bagian 2 (P5) dan 3.2.

## Langkah
1. Satu gaya garis acuan bersama (tinta, 2 px, putus-putus, label) untuk `reference_line()`, `ref_mark()`, dan Urutan.
2. Urutan: garis di atas batang; angka di dalam pangkal batang dengan teks terang.
3. Periksa kontras teks terang di batang ultramarine dan vermilion.

## Verifikasi
- Screenshot Urutan untuk keenam indikator: garis utuh dari atas ke bawah, angka tidak tertimpa; screenshot scatter dan sebaran pulau.

## Di luar scope
Judul grafik (T06-004).

## Hasil
Selesai 4 Desember 2026.
- `ref_line_style()` di `reference.R` (tinta, 2 px, putus-putus) dipakai Urutan, silang Indonesia di scatter, dan
  sebaran pulau; label garis tinta tebal dengan latar leaf. Garis Indonesia di tren Compare menjadi tinta putus-putus.
- Urutan: garis di atas batang. Labelnya pindah ke ujung atas (`start`), karena di ujung bawah tergambar di y=766 dalam
  kanvas setinggi 760, jadi tidak pernah terlihat sejak tahap 3.
- Penyimpangan: angka Urutan tidak dimasukkan ke pangkal batang seperti di plan, karena di HP batang terlalu pendek untuk
  memuat angka. Angka berdiri di satu kolom tetap di kanan batang terpanjang (seri titik tak terlihat yang ikut urutan
  batang); garis Indonesia selalu lebih pendek dari batang terpanjang, jadi tidak pernah menimpa angka.
- Tambahan dari pemeriksaan: garis tren scatter yang kini tampil (T06-002) dibuat garis utuh abu tua supaya tidak
  tertukar dengan silang Indonesia yang putus-putus; nama panjang di label ujung tren dan sumbu kota-desa Compare
  disingkat dengan `short_name()` (Kepulauan menjadi Kep.), karena bawaan baru (T06-009) memotongnya.
- Screenshot Urutan Gini Ratio dan penduduk miskin, scatter, sebaran pulau, tren Compare diperiksa.
