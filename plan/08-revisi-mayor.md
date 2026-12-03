# 08: Revisi mayor tampilan: Senjang

Lanjutan dari plan 01 sampai 07. Pada 3 Desember 2026 user menolak tampilan hasil tahap 1: halaman serba putih, nama
dan NIM kelompok di situs, judul seperti laporan kuliah, deretan "label · label", keterangan yang mengulang isi grafik,
navigasi tab di atas, dan alat yang dipilih tanpa riset. Plan ini menggantikan keputusan tampilan di plan 01 sampai 07.
Analisis (R/analysis.R, R/format.R, R/data.R), data, dan tes tetap dipakai.

## 1. Batasan baru dari user (3 Desember)

1. Navigasi di rel samping, seperti dashboard pada umumnya.
2. Tidak ada teks yang mengulang apa yang sudah terlihat dari grafik atau angka. Contoh yang ditolak: "Lebih gelap: Gini
   Ratio lebih tinggi (lebih timpang)".
3. Situs dibaca sebagai situs publik: tanpa nama anggota, NIM, kode kelas, nama mata kuliah, atau bahasa laporan.
4. Tanpa deretan "a · b · c".
5. Tidak putih kosong, tidak seperti template admin, tidak ramai warna.
6. Pengunjung: semua kalangan (publik, pembuat kebijakan, pembaca data).

## 2. Riset alat (3 Desember)

Kandidat dipasang dan diuji di laptop Galih. Semua JavaScript-nya terbundel dalam paket, jadi jalan tanpa internet.

| Kebutuhan | Dipilih | Ditolak dan alasannya |
|---|---|---|
| Grafik | **ggiraph** 0.9.7 (ggplot2 interaktif, SVG, JavaScript 0,1 MB, scatter 0,4 detik) | plotly (3,8 MB, tampilan bawaan sulit dibuat khas); echarts4r (5,5 MB, opsi berbasis JavaScript); highcharter (lisensi Highcharts) |
| Peta | **leaflet** (tetap; canvas dan proxy sudah terbukti cepat) | ggiraph untuk peta: 2,5 detik dan 871 KB setiap digambar ulang; mapgl: memerlukan gaya peta dasar |
| Tabel | **reactable** 0.4.5 (0,8 MB, tampilan bisa dikendalikan penuh) | DT (4,4 MB, gaya bawaan jQuery); reactablefmtr (sudah tidak ada di CRAN) |
| Kerangka | **bslib** `page_sidebar` dengan rel samping | bs4Dash dan shinydashboard (terlihat seperti template admin) |

Keuntungan ggiraph: grafik ditulis dengan ggplot2, library yang diajarkan di mata kuliah, dan fungsi yang sama bisa
menyimpan gambar statis untuk Bab 4 dan poster, sehingga tampilannya sama di tiga luaran.

## 3. Arah visual: lempeng atlas sekolah

Dipilih user lewat halaman pilihan impeccable (pilihan Atlas Sekolah, setelah menolak undian Lembar Prangko). Kontrak
lengkap ada di `.impeccable/surfaces/dashboard-app-r.md`. Ringkasnya:

- Nama situs: **Senjang**. Subjudul kecil di rel: "38 provinsi, 2024-2026".
- Rel samping hijau atlas `#1d4a39` dengan teks warna kertas; dasar halaman kertas `#f6f7f3`.
- Peta adalah lempeng atlas: laut `#d6e7f0`, daratan tujuh tingkat coklat tanah (`#d8b37c` sampai `#46270c`), setiap
  provinsi bergaris tinta, huruf A-J di tepi atas dan angka 1-5 di tepi kiri, sisipan Jawa-Bali di sudut, legenda
  berkotak di laut, dan indeks provinsi dengan kode grid (contoh: DKI Jakarta C4). Peta tidak bisa digeser atau
  diperbesar; sisipan Jawa-Bali menggantikan tombol zoom.
- Grafik: tanda data biru atlas `#2b6c9e`; merah atlas `#c0261f` hanya untuk provinsi terpilih, tidak pernah di atas
  daratan coklat. Di peta, provinsi terpilih mendapat garis tinta tebal dan label merah di laut.
- Huruf: Source Serif 4 untuk judul lempeng dan judul halaman, Source Sans 3 untuk yang lain.

Validasi palet (skrip dataviz): biru data dan merah sorotan lolos uji buta warna (ΔE 19,3); merah di atas coklat gagal
(ΔE 1,6), sehingga dilarang; tangga daratan monoton dan satu hue; tingkat paling terang 1,55:1 terhadap laut, jadi garis
tinta pada setiap provinsi wajib.

## 4. Perubahan isi

Yang dibuang:
- Kaki halaman identitas kelompok dan bagian Penyusun di Data dan metode.
- Semua kalimat "cara membaca" dan keterangan arah ("makin tinggi makin timpang", "Lebih gelap: ...").
- Subjudul yang mengulang judul atau sumbu. Keterangan sumber diringkas menjadi satu baris pendek per grafik
  ("BPS, Susenas Maret 2026").

Yang tetap: judul temuan yang dihitung dari data, angka kunci, sorotan provinsi lintas halaman, uji dan kalimat
analisis, glosarium di Data dan metode.

## 5. Bagian plan lama yang digantikan

| Plan lama | Diganti |
|---|---|
| 01 bagian 3.2 (plotly, DT) | ggiraph, reactable (bagian 2) |
| 01 bagian 3.4, 06 bagian 2 dan 4 (palet, navbar atas, pita kontrol) | bagian 3; rel samping; kontrol tetap satu baris di atas konten |
| 02 pola 1 (Sorot provinsi di navbar) | kolom cari provinsi di rel samping |
| 03 bagian 5.1 (judul app dan kaki halaman) | nama Senjang, tanpa kaki halaman identitas |
| 05 aturan 1.8 dan bagian 3 kolom "Cara membaca"; 06 aturan legenda dengan arah | dibuang (batasan 2) |
| 05 bagian 3.3 kolom kata "di atas median (lebih buruk)" di profil | angka dan posisi saja |
| 04 bagian 2.1 tombol zoom Jawa dan Bali | sisipan Jawa-Bali permanen |

## 6. Task tahap 2

Daftar di `tasks/tahap-2-revisi/_index.md`. Tes `test_analysis.R` dan `test_server.R` harus tetap lulus di akhir
setiap task yang mengubah server.

## 7. Pertanyaan Terbuka

1. Nama app di shinyapps.io: `senjang` (link `kelompok1-sid205.shinyapps.io/senjang`) atau tetap `ketimpangan-provinsi`?

## Log Revisi

- 3 Desember 2026: dibuat.
