# 04: Tinjauan ulang sebelum implementasi

Lanjutan dari plan 01, 02, dan 03. Plan ini memeriksa hal yang bisa membuat dashboard salah, rapuh, atau gagal saat
demo, lalu menetapkan keputusannya. Bagian plan lama yang digantikan disebut di tiap keputusan.

Semua angka di bagian 1 dihitung ulang dari `data_bersih.csv` dengan R pada 2 Desember 2026.

## 1. Kekokohan hasil statistik

### 1.1 Korelasi Gini Ratio dengan penduduk miskin tidak signifikan

r = 0,17 dengan p = 0,31 (n = 38). Plan 03 menulis "korelasi lemah positif", yang benar tetapi kurang lengkap: dosen
bisa bertanya apakah korelasinya signifikan, dan jawabannya tidak.

**Keputusan:** kalimat korelasi selalu menyertakan hasil uji. Templat scatter di plan 03 bagian 5.4 menjadi
"{Y} dan {X}: korelasi {kata} {arah} (r = {r}; p = {p})", ditambah "tidak signifikan pada taraf 5%" bila p ≥ 0,05.
Angka kunci di Ringkasan menjadi "r = 0,17, tidak signifikan". Ini justru memperkuat judul utama: provinsi timpang
dan provinsi miskin tidak bergerak bersama.

### 1.2 Enam provinsi "kemiskinan turun, Gini Ratio naik" berubah sangat kecil

Kenaikan Gini Ratio keenam provinsi dari Maret 2025 ke Maret 2026: Sulawesi Utara +0,001, Sumatera Barat +0,003,
Jambi +0,004, NTT +0,004, Papua Barat +0,010, Kalimantan Selatan +0,014. Gini Ratio provinsi dihitung BPS dari
sampel Susenas, jadi kenaikan seperseribu belum tentu perubahan nyata. Menjadikan angka "6 provinsi" sebagai angka
kunci di halaman pertama memberi bobot berlebihan pada perubahan sekecil ini.

**Keputusan:**
- Angka kunci "6 provinsi" di Ringkasan (plan 03 bagian 5.2) diganti "2,0 kali": kesenjangan Gini Ratio antarprovinsi
  (DKI Jakarta 0,435 dibanding Kepulauan Bangka Belitung 0,214). Diletakkan berdampingan dengan "8,8 kali" untuk
  penduduk miskin, sehingga dua angka itu langsung menunjukkan kesenjangan antarprovinsi paling lebar pada
  kemiskinan.
- Daftar enam provinsi tetap ada di bagian tren Eksplorasi, dengan besar perubahannya tertulis dan catatan:
  "Perubahan Gini Ratio di bawah 0,01 bisa berasal dari galat sampel Susenas."

### 1.3 Struktur klaster lemah, dan k = 2 lebih baik menurut silhouette

| k | Rata-rata silhouette | Ukuran klaster |
|---|---|---|
| 2 | 0,359 | 6, 32 |
| 3 | 0,288 | 6, 8, 24 |
| 4 | 0,243 | 2, 9, 11, 16 |
| 5 | 0,279 | 2, 2, 5, 11, 18 |
| 6 | 0,270 | 2, 2, 5, 7, 9, 13 |

Elbow (dipakai kelompok) menunjuk k = 3, tetapi silhouette tertinggi di k = 2, dan semua nilai di bawah 0,5 (struktur
klaster lemah). Hasil k = 3 stabil: 20 kali ulang dengan seed berbeda selalu menghasilkan 6, 8, 24.

Ini pertanyaan yang hampir pasti muncul dari dosen statistika. Menyembunyikannya lebih berisiko daripada
menjelaskannya.

**Keputusan:**
- Bagian klaster menampilkan silhouette di samping elbow, untuk k yang dipilih di slider.
- Teks pemilihan k (menggantikan kalimat elbow di plan 03 bagian 5.5): "Penurunan jumlah kuadrat dalam klaster
  melandai setelah k = 3. Silhouette tertinggi ada di k = 2 (0,36), yang hanya memisahkan enam provinsi berkemiskinan
  tinggi dari 32 provinsi lain. k = 3 dipakai karena memisahkan lagi delapan provinsi dengan pengeluaran dan
  ketimpangan tinggi, kelompok yang membutuhkan kebijakan berbeda. Silhouette 0,29 menunjukkan batas antarklaster
  tidak tegas, jadi klaster dibaca sebagai pengelompokan untuk kebijakan, bukan tipe provinsi yang terpisah jelas."
- Kalimat ini dikirim ke Anggota B untuk Bab 4, karena laporan perlu alasan yang sama.

### 1.4 ANOVA dan regresi kokoh

Diperiksa supaya klaim di Ringkasan tidak bergantung pada satu tahun atau satu provinsi:
- ANOVA wilayah signifikan di ketiga tahun: F = 7,29 (2024), 5,21 (2025), 4,79 (2026), semua p < 0,01. Uji
  Kruskal-Wallis 2026, yang tidak memerlukan asumsi normal, juga signifikan (p = 0,006).
- Regresi: penduduk miskin dan pengeluaran per kapita signifikan positif di ketiga tahun, dan tetap signifikan tanpa
  DKI Jakarta (R² turun dari 0,39 ke 0,30). TPT dan lama sekolah tidak signifikan di ketiga tahun.
- Observasi paling berpengaruh (Cook's distance) adalah Papua Tengah (0,49), bukan DKI Jakarta. Jawa Barat, Kepulauan
  Bangka Belitung, dan Maluku juga di atas batas 4/n.

**Keputusan:** tab Analisis memuat accordion "Pemeriksaan kekokohan" berisi tiga baris di atas, dihitung dari data,
bukan diketik. Isinya menjawab pertanyaan dosen "kalau tahunnya diganti?" dan "kalau DKI dikeluarkan?" sebelum
ditanyakan.

### 1.5 Rata-rata wilayah tidak berbobot penduduk

Gini Ratio rata-rata Jawa (0,382) adalah rata-rata enam angka provinsi, bukan Gini Ratio penduduk Pulau Jawa. Jawa
Barat dan DI Yogyakarta dihitung sama berat.

**Keputusan:** label dan kalimat memakai "rata-rata Gini Ratio provinsi di Jawa", bukan "Gini Ratio Jawa". Glosarium
menambah satu baris: "Rata-rata wilayah adalah rata-rata sederhana angka provinsi, tanpa bobot jumlah penduduk."
Berlaku juga untuk grafik kota dan desa per wilayah.

## 2. Peta

### 2.1 Provinsi paling timpang hampir tidak terlihat

DKI Jakarta (Gini Ratio tertinggi 2026) dan DI Yogyakarta (tertinggi 2024, 0,435) adalah dua provinsi terkecil. Di
peta seluruh Indonesia keduanya hanya beberapa piksel, sedangkan enam provinsi Papua mengisi sebagian besar sisi
timur peta. Choropleth memberi bobot
visual menurut luas, padahal unit analisisnya provinsi.

**Keputusan:**
- Ranking di samping peta (plan 02 pola 4) adalah bagian wajib, bukan pelengkap.
- Kalimat di atas peta menyebut provinsi tertinggi dan terendah dengan namanya (sudah di plan 03 bagian 5.3).
- Tombol zoom cepat "Jawa dan Bali" di atas peta, karena enam provinsi Jawa paling sulit dilihat dan paling sering
  dibahas.

### 2.2 Tanpa basemap

Basemap leaflet diambil dari server ubin di internet. Demo dilakukan di laptop sendiri (Panduan Tim), dan internet
kelas tidak dijamin. Peta choropleth juga tidak memerlukan jalan atau label kota.

**Keputusan:** leaflet tanpa ubin; latar polos dari palet, hanya poligon provinsi. Menggantikan plan 01 tab Peta dan
T01-005 langkah 2 ("basemap polos tanpa label jalan").

## 3. Demo dan lingkungan

### 3.1 Demo memakai app lokal

Panduan Tim menetapkan demo di laptop sendiri. App online di shinyapps.io butuh sekitar 30 detik untuk start pertama
(terlihat di ScotPHO) dan bergantung pada internet kelas.

**Keputusan:** demo utama menjalankan `shiny::runApp("dashboard")` di laptop. Link online untuk poster dan untuk dosen
yang membuka sendiri. Rekaman layar cadangan tetap dibuat (Panduan Tim).

### 3.2 App harus jalan tanpa internet

Yang bisa butuh internet saat app jalan: font, ubin basemap, dan library JavaScript dari CDN.
- Font: `bslib::font_google()` mengunduh sekali lalu menyimpan di cache; harus diunduh sebelum hari demo dan ikut
  dibundel saat deploy.
- Basemap: dihapus (bagian 2.2).
- plotly, leaflet, DT: dibundel dalam paket R, tidak memakai CDN.

**Keputusan:** T01-013 menambah uji dengan Wi-Fi dimatikan. Semua tab harus tampil lengkap.

### 3.3 Laptop demo

Diputuskan 2 Desember (user menyerahkan pilihan): laptop demo, karena Anggota A yang memegang demo (Panduan Tim) dan R
4.6.1 sudah terpasang di sana. Laptop ini memerlukan semua paket di plan 01 bagian 3.2 dan folder `dashboard/` yang
sama persis dengan versi yang dibekukan.

## 4. Pengumpulan

Panduan Tim: kode dikumpulkan sebagai ".R dan .csv". App memerlukan file batas provinsi yang saat ini GeoJSON.
Jika dosen menjalankan app dari file yang dikumpulkan, GeoJSON yang tidak ikut terkumpul membuat tab Peta error.

Pilihan:
- Simpan batas provinsi sebagai CSV dengan kolom geometri WKT, dibaca `sf::st_read()`. Semua file app menjadi .R dan
  .csv. Ukuran sedikit lebih besar dari GeoJSON.
- Tetap GeoJSON dan tanyakan ke dosen apakah format lain boleh ikut dikumpulkan.

Diputuskan 2 Desember (user menyerahkan pilihan): CSV dengan WKT, karena tidak bergantung pada jawaban dosen dan
tidak menambah kode. Nama file `batas_provinsi_big_2024.csv`, kolom `kode_prov`, `provinsi`, `geometry` (WKT).
Menggantikan nama `.geojson` di plan 01 bagian 3.3 dan 3.5 serta T01-002.

## 5. Satu sumber angka

Script kelompok (`preprocessing data SDGs 10.R`) dan dashboard (`R/analysis.R`) menghitung hal yang sama dua kali.
Jika salah satunya berubah, laporan dan dashboard bisa berbeda angka, padahal Anggota C akan mencocokkan angka laporan,
poster, dan dashboard pada Senin 7.

**Keputusan:** setelah T01-003, angka untuk laporan dan poster diambil dari keluaran `tests/test_analysis.R`
(dicetak sebagai tabel), dan dikirim ke grup sebagai daftar angka resmi. Script kelompok tetap menjadi lampiran
laporan dan tidak diubah.

## 6. Dampak ke task

| Task | Perubahan | Tambahan waktu |
|---|---|---|
| T01-003 | Fungsi `cor_test()` (r dan p), `silhouette_by_k()`, `robustness()` (ANOVA tiga tahun, Kruskal-Wallis, regresi tiga tahun dan tanpa DKI, Cook's distance); tes untuk angka di bagian 1 | 45 menit |
| T01-005 | Tanpa basemap; tombol zoom "Jawa dan Bali" | 15 menit |
| T01-006 | Daftar enam provinsi dengan besar perubahan dan catatan galat sampel | 10 menit |
| T01-007 | Kalimat scatter dengan p | 5 menit |
| T01-008 | Accordion "Pemeriksaan kekokohan" | 30 menit |
| T01-009 | Silhouette dan teks pemilihan k | 20 menit |
| T01-011 | Angka kunci baru | 5 menit |
| T01-013 | Uji tanpa internet; ekspor daftar angka resmi | 20 menit |

Total tambahan sekitar 2,5 jam. Estimasi tahap 1 menjadi sekitar 20 jam.

## 7. Pertanyaan Terbuka

1. Terjawab 2 Desember: CSV dengan WKT (bagian 4).
2. Terjawab 2 Desember: laptop demo (bagian 3.3).

## Log Revisi

- 2 Desember 2026: dibuat.
- 2 Desember 2026: pertanyaan terbuka 1 dan 2 dijawab (CSV dengan WKT, laptop demo).
