# T01-004: Kerangka app dan tema

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-003 |
| Estimasi | 2 jam |

## Tujuan
`dashboard/app.R` jalan dengan enam tab kosong berjudul sesuai plan induk, tema bslib final, dan fungsi grafik dasar
di `R/charts.R` yang dipakai semua tab.

## Konteks
Plan induk bagian 3.1 (struktur tab) dan 3.4 (tampilan). Baca `impeccable` `reference/craft-floor.md` sebelum
menetapkan tema. Referensi UI di progress report tidak diikuti.

## Langkah
1. `page_navbar()` dengan urutan dan label tab dari plan 03 bagian 5.1. Judul
   navbar dan kaki halaman juga dari plan 03 bagian 5.1. Helper format angka mengikuti plan 03 bagian 4.
2. `bs_theme()`: latar netral terang, teks gelap, satu warna aksen, font teks dan angka di-host sendiri lewat
   `font_google()`. Catat alasan tiap pilihan warna dan font di bagian Hasil.
3. Tema bawaan browser (seleksi teks, focus ring, scrollbar) disesuaikan ke palet lewat `bs_add_rules()`.
4. `R/charts.R`: konstanta palet (sekuensial, divergen, tiga warna klaster), helper format angka Indonesia, dan
   `base_layout()` untuk plotly (font, margin, tanpa gridline berlebih, modebar hanya unduh PNG).
5. Data, batas provinsi, nasional, dan hasil analisis dihitung sekali di luar `server()`.
6. Input "Sorot provinsi" di navbar (plan 02 pola 1), default kosong, dipakai semua tab.
7. `chart_caption()` di `R/charts.R`: baris satuan, arah, periode, dan sumber di bawah judul grafik (plan 02 pola 2).

Tambahan dari plan 05 bagian 1: helper hover standar (nama, nilai dan satuan, peringkat dari 38, selisih dari nasional atau median) dan garis acuan berlabel di `R/charts.R`; tidak ada pewarnaan merah-hijau.

Tambahan dari plan 06 bagian 2 sampai 4: konstanta palet persis dari plan 06 bagian 2 (tanpa warna baru); helper rentang sumbu tetap lintas tahun; lebar isi 1200 px, margin dan jarak 24 px; helper pita kontrol satu baris di atas tab (maks 48 px, tanpa kartu atau pill); ukuran huruf dan tanda dari plan 06 bagian 3; hanya mode terang.

Tambahan dari plan 07 bagian 3: `bindCache()` pada render grafik dan peta; `options(shiny.sanitize.errors = TRUE)`; pemeriksaan file data saat start dengan pesan nama file; animasi transisi plotly dimatikan; tanpa `partial_bundle()`.

## Verifikasi
- `shiny::runApp("dashboard")` membuka enam tab tanpa error di konsol.
- Screenshot halaman di 1366x768 dan 375x812 (HP, untuk pengunjung dari QR) tersimpan di `dashboard/tests/bukti/`;
  navbar tidak terpotong di HP.
- Tidak ada emoji atau ikon hiasan di UI.

## Di luar scope
Isi tiap tab.

## Hasil
dashboard/app.R (page_navbar 6 tab, Sorot provinsi di navbar, kaki halaman, semua hasil dihitung sekali di luar server), R/charts.R (palet plan 06, rentang sumbu tetap, kelas peta, base_layout plotly dengan modebar hanya PNG dan transisi mati, garis acuan berlabel, hover standar), R/ui.R (chart_block, control_band, select native), R/style.R (tema peramban: seleksi, focus ring, scrollbar, angka tabular di tabel). Font Public Sans lewat font_google: dirancang untuk antarmuka informasi publik, angka tabular tersedia, tidak di daftar font kebiasaan impeccable. Hanya mode terang. Verifikasi: app terbuka di 1366x768 dan 375x812 tanpa error konsol; navbar satu baris di 1366 px (judul dua baris, lebar 330 px). Penyimpangan: CSS ditulis sebagai string di R/style.R (bukan file .scss) supaya kode yang dikumpulkan hanya .R dan .csv; select di pita kontrol memakai select native (selectize=FALSE) karena selectize terpotong di pita satu baris; bindCache dipasang per render di tab masing-masing.
