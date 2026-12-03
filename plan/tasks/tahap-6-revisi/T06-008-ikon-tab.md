# T06-008: Ikon tab

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 20 menit |

## Tujuan
Tab browser menampilkan logo SIGI, bukan ikon bola dunia bawaan.

## Konteks
Plan 13 bagian 3.6. Logo di rel dibuat oleh `logo_mark()` di `shell.R` (SVG kurva di kotak).

## Langkah
1. Simpan logo yang sama sebagai `dashboard/www/favicon.svg`; buat `favicon.png` 32 px dari SVG itu dengan R (rsvg atau
   chromote, mana yang sudah terpasang).
2. `app.R`: `tags$head()` dengan `<link rel="icon">` untuk SVG dan PNG.
3. Pastikan `www/` ikut terunggah saat deploy (tidak di-`.rscignore`).

## Verifikasi
- Di preview lokal, tab browser menampilkan logo; `GET /favicon.svg` dan `/favicon.png` membalas 200.

## Di luar scope
Mengubah bentuk logo.

## Hasil
Selesai 4 Desember 2026.
- `tools/make_favicon.R` menulis `dashboard/www/favicon.svg` dari `logo_mark()` (logo yang sama dengan rel) dan
  merender `favicon.png` 32 px dengan sudut transparan lewat chromote, karena `rsvg` dan `magick` tidak terpasang.
- `app.R`: dua `<link rel="icon">` (SVG dan PNG) di `tags$head()`.
- Server lokal membalas 200 untuk `/favicon.svg` (image/svg+xml) dan `/favicon.png` (image/png); tautan ada di HTML
  halaman. Folder `www/` tidak dikecualikan dari deploy (tidak ada `.rscignore`).
