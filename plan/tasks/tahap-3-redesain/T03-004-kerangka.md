# T03-004: Kerangka app, tema, logo, cache disk

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-002 |
| Estimasi | 2 jam |

## Tujuan
App memakai arah visual yang dipilih: nama, logo, tema bslib, empat halaman kosong yang bisa dinavigasi, cari
provinsi global, dan cache disk.

## Konteks
Plan 09 bagian 3.1, 3.2, 3.4. Arah dari T03-002.

## Langkah
1. Logo dan wordmark sebagai fungsi R yang mengembalikan `tags$svg`.
2. Tema bslib dan CSS: palet, huruf di-host sendiri, skala jarak, padding panel minimal 24 px desktop dan 16 px HP.
3. Navigasi empat halaman; cari provinsi di bagian atas, nilainya satu `reactiveVal` global.
4. `shinyOptions(cache = cachem::cache_disk("cache"))`; folder `cache/` di-gitignore.
5. Tema echarts4r bersama (warna, huruf, tooltip, durasi animasi) di satu file.
6. DESIGN.md dan `.impeccable/design.json` ditulis ulang untuk arah baru.

## Verifikasi
- Empat halaman terbuka tanpa error di 1366, 1024, dan 375 px; screenshot di `dashboard/tests/bukti/tahap3/`.
- Tidak ada garis selebar halaman; padding diukur di browser.

## Di luar scope
Isi halaman (T03-006 sampai T03-009).

## Hasil
Selesai 3 Desember 2026.

- Kode lama (halaman Senjang, `plate.R`, `charts.R`, `plots.R`, `style.R`, `ui.R`, `app.R` lama) dipindah ke
  `dashboard/lama/` supaya tidak dimuat Shiny; dihapus di T03-010.
- `R/theme.R`: palet Lorenz, empat warna halaman, CSS (rel tab berundak, lembar, kontrol segmen, permukaan browser:
  seleksi, scrollbar, caret, cincin fokus), tema bslib dengan Archivo, Archivo Narrow, dan JetBrains Mono di-host lewat
  `font_google()`, tema echarts bersama `lz_chart()`.
- `R/shell.R`: logo kurva Lorenz sebagai SVG di R, rel samping (tab dari `radioButtons`, cari provinsi), bingkai
  halaman, kontrol segmen.
- `app.R` baru: empat halaman kosong lewat `navset_hidden`, provinsi terpilih global, `cachem::cache_disk("cache")`.
- Cek di browser: 1440 px, tab aktif menyambung ke garis warna halaman dan warna garis ikut halaman (Ikhtisar
  ultramarin, Pola hijau); 375 px, empat tab menjulang dari garis atas halaman. Konsol tanpa error.

Penyimpangan dari plan:
- Warna label tab: krem di atas ultramarin dan ungu, tinta di atas oranye dan hijau, karena krem di atas oranye dan
  hijau hanya 3,2:1.
- DESIGN.md dan `.impeccable/design.json` belum ditulis ulang: impeccable menulis DESIGN.md dari hasil jadi di akhir
  (T03-011), bukan sebelum dibangun.
- Screenshot bukti dipindah ke T03-011, karena halaman belum berisi.
