# 07: Performa dan keandalan

Lanjutan dari plan 01 sampai 06. Tujuannya satu: saat demo Kamis 10 Desember, dashboard terbuka cepat, setiap klik
langsung berubah, tidak ada pesan error, dan ada jalan keluar jika sesuatu tetap gagal. Plan 04 bagian 3 (demo lokal,
jalan tanpa internet) tetap berlaku; plan ini menambah target terukur, cara mencapainya, dan cara mengujinya.

## 1. Pengukuran awal (2 Desember 2026, laptop Galih)

| Yang diukur | Hasil |
|---|---|
| Memuat shiny, bslib, plotly, DT | sekitar 1,3 detik (3 kali ulang: 1,26; 1,29; 1,27) |
| Membaca data dan menjalankan semua analisis (k-means k = 1 sampai 8, ANOVA, Tukey) | 0,05 detik |
| Library JavaScript plotly yang dikirim ke browser | 4,4 MB, sekali per kunjungan |
| Batas provinsi hasil penggabungan | 875 KB, 46.142 titik koordinat |
| `sf` dan `leaflet` | belum terpasang, belum terukur |

Satu kejadian penting: **R crash (segmentation fault) satu kali** saat skrip uji memuat shiny, plotly, DT, dan bslib
lalu menjalankan analisis. Tidak terulang pada empat kali percobaan berikutnya, dan penyebabnya belum diketahui.
Kejadian seperti ini saat demo membuat app mati di tengah presentasi, jadi rencana cadangan di bagian 5 dibuat untuk
kasus ini, bukan hanya untuk internet putus.

Kesimpulan pengukuran: analisis tidak akan membuat app lambat. Yang berpotensi lambat adalah ukuran peta yang dikirim
ke browser, jumlah grafik plotly di satu halaman, dan start pertama di shinyapps.io.

## 2. Target

Diukur di laptop Galih, browser Chrome atau Edge, kecuali disebut lain.

| Ukuran | Target lokal | Target online (setelah aktif) |
|---|---|---|
| Dari `runApp` sampai tab Ringkasan tampil | di bawah 4 detik | tidak berlaku |
| Mengganti tahun, variabel, atau sorotan sampai grafik berubah | di bawah 0,5 detik | di bawah 1,5 detik |
| Mengganti variabel peta | di bawah 0,5 detik | di bawah 1,5 detik |
| Membuka tab Eksplorasi pertama kali (semua grafik) | di bawah 2 detik | di bawah 4 detik |
| Data peta yang dikirim per gambar | di bawah 400 KB | sama |
| Memori proses R | di bawah 300 MB | sama |
| Error yang terlihat pengguna, di semua kombinasi input | nol | nol |

Start pertama shinyapps.io setelah app tidur tidak bisa ditekan lewat kode (sekitar 30 detik, terlihat di ScotPHO);
ditangani dengan prosedur di bagian 5.

## 3. Cara mencapai target

### 3.1 Hitung sekali, bukan per klik

- Data, batas provinsi, angka nasional, dan semua hasil analisis untuk ketiga tahun dan k = 2 sampai 6 dihitung sekali
  di luar `server()` saat app dibuka (sudah di T01-004 langkah 5). Server hanya memilih hasil yang sudah ada.
- `bindCache()` pada render grafik dan peta, dengan kunci input yang memengaruhinya (tahun, variabel, sorotan, k).
  Kombinasinya kecil (misalnya 3 tahun x 9 variabel x 39 pilihan sorotan), jadi setelah satu kali tampil, kombinasi
  yang sama dikirim dari cache.

### 3.2 Peta ringan

- Geometri untuk tampilan disederhanakan lagi sampai di bawah 400 KB. Peta seluruh Indonesia selebar sekitar 1200 px
  tidak memerlukan detail 46 ribu titik; satu piksel di layar sekitar 4 km.
- Pergantian variabel atau tahun memakai `leafletProxy()` dan hanya mengganti warna, tidak mengirim ulang poligon jika
  paket mendukungnya; jika tidak, poligon dikirim ulang dari versi yang sudah disederhanakan. Diukur di T01-016.
- `sf` hanya dipakai saat start untuk membaca CSV WKT. Pengolahan geometri berat (union, buffer) tetap di
  `tools/build_province_boundaries.R`, tidak di app.

### 3.3 Grafik ringan

- Grafik di tab yang tidak dibuka tidak dirender (perilaku bawaan Shiny untuk output tersembunyi). Tidak dimatikan.
- Tidak memakai `plotly::partial_bundle()`: fungsi itu mengambil file dari internet saat dijalankan, bertentangan
  dengan syarat jalan tanpa internet (plan 04 bagian 3.2).
- Modebar plotly hanya tombol unduh PNG (plan 01); animasi transisi plotly dimatikan supaya grafik langsung berganti.
- Tanpa `invalidateLater`, polling, atau observer yang berjalan terus.

### 3.4 Tidak ada error yang terlihat

- Setiap render memakai `req()` untuk input yang belum siap dan `validate(need(...))` untuk kondisi data yang sah
  kosong, dengan pesan kalimat biasa. Daftar kondisi yang sudah diketahui:

  | Kondisi | Pesan |
  |---|---|
  | PDRB per kapita tahun 2026 | "PDRB per kapita 2026 belum terbit." |
  | Gini Ratio desa DKI Jakarta | "DKI Jakarta tidak memiliki daerah perdesaan." |
  | Scatter dengan X sama dengan Y | "Pilih dua indikator yang berbeda." |
  | Profil provinsi tanpa sorotan | Teks keadaan kosong dari plan 03 bagian 5.6 |

- `options(shiny.sanitize.errors = TRUE)`: jika tetap ada error yang belum terduga, pengguna melihat pesan umum, bukan
  isi error R.
- File data yang hilang saat start langsung menghentikan app dengan pesan yang menyebut nama filenya, satu kali di
  awal, supaya tidak muncul sebagai grafik kosong di tengah demo.

## 4. Pengujian

### 4.1 Semua kombinasi input diuji otomatis

`dashboard/tests/test_server.R` memakai `shiny::testServer()` (bawaan Shiny, tidak perlu paket tambahan) untuk
menjalankan server dengan setiap kombinasi: 3 tahun x 9 variabel peta, 3 tahun x pasangan X/Y scatter, 39 pilihan
sorotan, k = 2 sampai 6, dan semua filter tab Data. Lulus jika tidak ada satu pun output yang menghasilkan error selain
pesan `validate()` yang sudah terdaftar di bagian 3.4. Tes ini dijalankan ulang setiap ada perubahan setelah pembekuan.

### 4.2 Waktu diukur, bukan dirasa

Di browser pane: waktu muat halaman pertama, waktu pergantian input (dari klik sampai grafik berubah), dan ukuran data
yang dikirim (dari daftar request jaringan). Memori proses R dicatat saat app sudah membuka semua tab. Hasil ditulis di
`dashboard/tests/bukti/performa.md`, lokal dan online.

### 4.3 Layar proyektor

Proyektor kelas sering 1280 x 720 atau 1024 x 768, lebih kecil dari layar laptop. Semua tab diuji di dua ukuran itu:
navbar tidak terpotong, peta dan ranking tidak bertumpuk, pita kontrol tetap satu baris atau turun rapi.

## 5. Prosedur demo dan cadangan

Urutan cadangan, dari yang dipakai pertama:

1. **App lokal** di laptop Galih (plan 04 bagian 3.1).
2. **App online** di `https://kelompok1-sid205.shinyapps.io/ketimpangan-provinsi/`, dibuka dan dibiarkan aktif sejak
   sebelum giliran presentasi supaya tidak ada start pertama di depan dosen.
3. **Rekaman layar** 2 sampai 3 menit (Panduan Tim), disimpan di laptop dan di Google Drive.

Disiapkan dalam `dashboard/jalankan.R`: satu skrip yang memeriksa semua paket terpasang, lalu menjalankan app di port
tetap dan membuka browser. Jika paket kurang, skrip berhenti dengan pesan nama paketnya.

Daftar periksa hari demo (dicetak dan disimpan di `dashboard/tests/bukti/checklist-demo.md`):

| Kapan | Periksa |
|---|---|
| Malam sebelumnya | Jalankan `tests/test_analysis.R` dan `tests/test_server.R`, keduanya lulus. Isi daya laptop. Matikan pembaruan otomatis Windows sampai besok sore supaya tidak restart di kelas. |
| Malam sebelumnya | Cek sisa jam aktif bulan ini di dasbor shinyapps.io (paket gratis 25 jam). |
| Pagi | Buka link online dari HP lewat data seluler; semua tab tampil. |
| 15 menit sebelum giliran | Jalankan `jalankan.R` di sesi R yang baru dibuka. Buka semua tab sekali supaya cache terisi. Zoom browser 100%. |
| 10 menit sebelum giliran | Buka link online di tab lain, biarkan aktif. Buka file rekaman di pemutar video, dijeda. |
| Saat demo gagal | Pindah ke tab browser online. Jika online juga gagal, putar rekaman. Tidak memperbaiki kode di depan kelas. |

## 6. Pembekuan dan versi

- Setelah pembekuan Minggu 6 Desember siang, **tidak ada `install.packages()` atau pembaruan paket** di laptop demo.
  Pembaruan paket adalah penyebab umum app yang kemarin jalan menjadi error.
- Versi R dan semua paket dicatat dengan `sessionInfo()` ke `dashboard/tests/bukti/versi.txt` saat pembekuan. Versi
  yang sama dipakai saat deploy terakhir (`rsconnect` mencatat versi paket dari laptop yang men-deploy).
- Deploy terakhir dilakukan dari folder yang dibekukan, lalu link online diuji ulang dengan daftar periksa pagi hari.
- Perbaikan bug setelah pembekuan: ubah, jalankan kedua tes, deploy ulang, catat di bagian Hasil task terkait.

## 7. Dampak ke task

| Task | Perubahan | Waktu |
|---|---|---|
| T01-002 | Geometri tampilan di bawah 400 KB | +10 menit |
| T01-004 | `bindCache()`, `shiny.sanitize.errors`, pemeriksaan file saat start, transisi plotly mati | +20 menit |
| T01-016 (baru) | Tes semua kombinasi dengan `testServer()`, pengukuran waktu dan ukuran, uji 1280 x 720 dan 1024 x 768 | 1,5 jam |
| T01-017 (baru) | `jalankan.R`, daftar periksa demo, catatan versi, pembekuan | 45 menit |
| T01-013 | Bagian performa dipindah ke T01-016 | 0 |
| T01-014 | Uji online memakai target bagian 2 | +10 menit |

Total tambahan sekitar 2,5 jam. Estimasi tahap 1 menjadi sekitar 27 jam.

## 8. Pertanyaan Terbuka

Tidak ada.

## Log Revisi

- 2 Desember 2026: dibuat.
