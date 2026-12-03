# 01: Dashboard R Shiny Ketimpangan Pengeluaran Antarprovinsi 2024-2026

Plan induk untuk luaran "Web interaktif R Shiny" (bobot 25%) project UAS EVD kelompok 1. Penanggung jawab: Anggota A
(Orang A di Panduan Tim). Dashboard belum dibuat sama sekali per 2 Desember 2026; progress report menulis rancangan
7 tab seolah sudah ada, jadi plan ini membangunnya dari nol.

## 1. Tujuan

Dashboard menjawab empat rumusan masalah penelitian dengan data 38 provinsi 2024-2026, bisa dibuka lewat link
di poster, dan jalan tanpa error saat demo Kamis 10 Desember.

Ukuran berhasil:
- Online di shinyapps.io paling lambat Jumat 4 Desember (link dibutuhkan untuk QR poster).
- Semua angka di dashboard sama dengan progress report dan laporan: Gini nasional Maret 2026 0,368, ANOVA F = 4,79
  (p = 0,002), regresi R² = 0,39, tiga klaster berisi 6, 8, dan 24 provinsi, rasio kemiskinan 8,8 kali.
- Setiap kombinasi tahun, variabel, provinsi, dan jumlah klaster bisa dipilih tanpa error.
- Dibekukan Minggu 6 Desember siang; setelah itu hanya perbaikan bug.

## 2. Batasan dari user

1. **100% R.** Semua kode project (dashboard, olah data, olah peta) ditulis dalam R. Library R untuk tampilan boleh.
   Akibatnya `buat_batas_provinsi.py` yang dibuat 2 Desember diganti versi R (T01-002).
2. **No slop.** Tanpa emoji, ikon hiasan, gradien, kartu warna-warni, atau animasi yang tidak membawa informasi.
   Gaya UI mengikuti skill `impeccable` (craft floor) dan bagian Anti-slop di CLAUDE.md.
3. **Tampilkan yang penting, bukan yang penting tampil.** Setiap grafik dan tabel harus menjawab salah satu dari empat
   rumusan masalah atau membantu pengguna menemukan provinsinya. Yang tidak lolos uji ini tidak ditampilkan.

## 3. Keputusan

### 3.1 Struktur tab

Rancangan 7 tab di progress report (Beranda, Data, Pre-processing, Eksplorasi, Tren, Analisis, Kesimpulan) diubah
menjadi 6 tab. Alasannya di kolom terakhir.

| Tab | Isi | Kontrol | Alasan |
|---|---|---|---|
| Ringkasan | Satu kalimat temuan utama, empat angka kunci, jawaban singkat empat rumusan masalah, saran kebijakan per klaster | tidak ada | Menggabungkan Beranda dan Kesimpulan: pengunjung dari QR poster langsung dapat jawabannya, tanpa harus membuka tab terakhir |
| Peta | Choropleth 38 provinsi; klik provinsi membuka Profil | tahun, variabel (Gini, Gini kota, Gini desa, % miskin, TPT, lama sekolah, pengeluaran, IPM, klaster 2026) | Pola pulau (Jawa timpang, Papua tertinggal) hanya terlihat di peta |
| Eksplorasi | Statistik deskriptif (tabel dan histogram), ranking, sebaran per wilayah, kota vs desa, tren 3 tahun, tabel kesenjangan antarprovinsi, korelasi dan scatter | tahun, variabel X/Y, provinsi untuk tren | Rumusan masalah 1; Tren digabung ke sini karena hanya 3 titik waktu, terlalu tipis untuk tab sendiri |
| Analisis | ANOVA wilayah, regresi linier, clustering k-means; tiap hasil diberi satu kalimat arti yang dihitung dari hasilnya | tahun (ANOVA, regresi), jumlah klaster k | Rumusan masalah 2, 3, 4 |
| Profil Provinsi | Nilai provinsi terpilih untuk semua indikator dibanding median 38 provinsi, peringkat, klaster, tren 3 tahun | provinsi | Pengguna umumnya mencari provinsinya sendiri; ini alur yang ditulis di progress report |
| Data dan Metode | Tabel data dengan filter dan unduh CSV, ringkasan 8 tahap pre-processing, sumber data, glosarium istilah | tahun, wilayah | Menggabungkan Data, Pre-processing, dan Tentang; ketiganya rujukan, bukan temuan, jadi cukup satu tab |

Yang sengaja tidak ditampilkan:
- Grafik missing value dan boxplot outlier dari tahap pre-processing. Cukup kalimat ringkas di Data dan Metode
  (berapa nilai kosong, provinsi mana yang outlier dan kenapa tidak dihapus); grafiknya tetap ada di laporan.
- Plot diagnostik regresi 2x2 tidak tampil default. Ditaruh di bagian yang bisa dibuka (accordion) karena hanya
  pembaca statistik yang memerlukannya.
- Tombol unduh grafik terpisah. Plotly sudah punya unduh PNG di modebar bawaannya.
- Model pembanding 2025 dengan PDRB. Hasilnya tidak signifikan dan hanya satu tahun; cukup satu kalimat di bawah
  regresi.

### 3.2 Teknologi

| Kebutuhan | Paket | Alasan |
|---|---|---|
| Kerangka dan tema | `shiny`, `bslib` (`page_navbar`, `bs_theme`) | Sudah terpasang, dipakai di kuliah P12 |
| Grafik | `plotly` (dibangun langsung dengan `plot_ly`, bukan `ggplotly`) | Hover menampilkan nama provinsi dan angka; `ggplotly` sering merusak legenda dan teks |
| Peta | `leaflet` + `sf` | Choropleth interaktif dengan klik per provinsi; `sf` membaca GeoJSON |
| Tabel | `DT` | Urut, cari, dan unduh CSV bawaan |
| Analisis | `stats` (aov, lm, kmeans, TukeyHSD), `car` (vif) | Sama dengan script analisis kelompok, supaya angka identik |
| Deploy | `rsconnect` | Ke shinyapps.io |

Paket yang belum terpasang per 2 Desember: `sf`, `leaflet`, `rsconnect`.

### 3.3 Data

- Sumber utama `data_bersih.csv` (114 baris, 19 kolom) dari folder Drive `02. data bersih/`. Dashboard menghitung
  ulang semua analisis dari file ini saat start, tidak membaca output script analisis, supaya tidak ada dua sumber angka.
- Klaster dihitung ulang dengan `set.seed(123)`, `nstart = 25`, lima variabel z-score, sama dengan script kelompok.
  Nomor klaster dari `kmeans` bisa berbeda urutan dengan progress report, jadi nama klaster (lihat plan 03
  bagian 6) ditetapkan dari profil rata-ratanya, bukan dari nomornya. Nama hanya dipakai saat k = 3;
  k lain memakai nomor.
- Angka nasional (Gini dan % miskin Indonesia, Maret) tidak ada di `data_bersih.csv`. Diambil dari baris INDONESIA di
  CSV sumber BPS: Gini 0,379 (2024), 0,375 (2025), 0,368 (2026); % miskin 9,03, 8,47, 8,07. Disimpan sebagai
  `nasional.csv` yang dibuat oleh script R dari CSV BPS, bukan diketik tangan.
- Batas provinsi: `batas_provinsi_big_2024.geojson`, diturunkan dari layanan BIG (Batas Wilayah Administrasi
  Kabupaten/Kota 1:50.000 edisi 2024, 539 fitur) lalu digabung ke 38 provinsi. Atribusi BIG wajib di tab Data dan
  Metode. Join ke data memakai nama provinsi huruf kapital dengan tiga pemetaan: DI YOGYAKARTA, KEP. BANGKA BELITUNG,
  KEP. RIAU.

### 3.4 Tampilan

- Referensi UI di progress report (gambar dashboard logistik ungu-kuning dan dashboard gelap neon) **tidak diikuti**.
  Keduanya penuh kartu warna-warni dan grafik hiasan, bertentangan dengan batasan 2 dan 3.
- Latar netral terang, teks gelap. Hierarki dengan ukuran dan nilai gelap-terang, bukan warna.
- Satu warna aksen per layar, dipakai untuk satu hal: menandai provinsi terpilih atau garis nasional.
- Skala warna peta dan ranking memakai satu palet sekuensial satu hue untuk variabel kontinu; korelasi memakai palet
  divergen; klaster memakai tiga warna kategorikal yang tetap sama di peta, scatter, dan tabel.
- Font teks dipilih di T01-004 mengikuti `impeccable`, di-host sendiri lewat `bslib::font_google()` (file font
  diunduh sekali dan dibundel bersama app, tidak memanggil Google saat dibuka).
- Angka memakai format Indonesia (koma desimal, titik ribuan) dengan satuan di label sumbu dan hover.
- Teks antarmuka bahasa Indonesia; kode, nama fungsi, dan komentar bahasa Inggris (konvensi CLAUDE.md).

### 3.5 Struktur folder

```
Final Project/
├── plan/                          ← plan ini
├── dashboard/                     ← folder yang di-deploy
│   ├── app.R                      ← UI dan server
│   ├── R/                         ← dimuat otomatis oleh shiny
│   │   ├── analysis.R             ← fungsi murni: kesenjangan, ANOVA, regresi, klaster, label klaster
│   │   └── charts.R               ← fungsi pembuat grafik plotly dan peta leaflet
│   ├── data/
│   │   ├── data_bersih.csv
│   │   ├── nasional.csv
│   │   └── batas_provinsi_big_2024.geojson
│   └── tests/
│       └── test_analysis.R        ← cek angka cocok dengan progress report
└── tools/
    ├── build_province_boundaries.R   ← unduh BIG dan gabung ke 38 provinsi
    └── build_national.R              ← baris INDONESIA dari CSV BPS ke nasional.csv
```

`tools/` tidak ikut di-deploy. Semua file .R ikut dikumpulkan di hebat sebagai lampiran kode.

## 4. Tahap

Hanya satu tahap karena tenggat 4 Desember. Daftar task di `tasks/tahap-1-dashboard/_index.md`.

| Hari | Task |
|---|---|
| Rabu 2 malam | T01-001 sampai T01-003 |
| Kamis 3 | T01-004, T01-015, T01-005 sampai T01-008 |
| Jumat 4 | T01-009 sampai T01-014 (deploy) |
| Sabtu 5 sampai Minggu 6 siang | Perbaikan dari hasil uji dan masukan kelompok, lalu beku |

Rekaman layar demo cadangan (Senin 7) dan latihan demo dikerjakan user sendiri, di luar plan ini.

## 5. Risiko

- **Paket `sf` di shinyapps.io.** Butuh GDAL di server. shinyapps.io mendukung `sf`, tapi deploy pertama bisa lama.
  Diuji sedini mungkin: T01-014 boleh didahulukan dengan app kosong yang hanya menampilkan peta.
- **Jam aktif paket gratis shinyapps.io** (25 jam per bulan). Jangan biarkan tab dashboard terbuka lama sebelum
  presentasi.
- **Waktu.** Total estimasi sekitar 16 jam dalam tiga hari. Jika tertinggal, urutan pemotongan: interpretasi otomatis
  menjadi teks statis dari progress report, lalu Profil Provinsi dipangkas menjadi tabel saja.

## 6. Pertanyaan Terbuka

1. Apakah kelompok setuju struktur 6 tab ini menggantikan 7 tab di progress report? Bab 3 dan Bab 4 laporan perlu
   menyebut tab yang sama dengan dashboard.
2. Terjawab 2 Desember: akun atas nama kelompok, "Kelompok 1" ditambah kode kelas EVD (SID205, dikonfirmasi user).
   Nama akun shinyapps.io hanya boleh huruf kecil, angka, dan tanda hubung, jadi `kelompok1-sid205` dengan app
   `ketimpangan-provinsi`, link `https://kelompok1-sid205.shinyapps.io/ketimpangan-provinsi/`. Pembuatan akun dan
   token dikerjakan user sendiri.
3. Terjawab 2 Desember: kode kelas SID205.

## Log Revisi

- 2 Desember 2026: dibuat.
- 2 Desember 2026 (hasil review user): statistik deskriptif ditampilkan di tab Eksplorasi (task baru T01-015);
  pertanyaan terbuka 2 terjawab, nama akun dan app diusulkan.
- 2 Desember 2026: "Maret 2024-2026" di bagian 1 menjadi "2024-2026" karena TPT diukur Februari dan IPM tahunan;
  nama klaster dirujuk ke plan 03 bagian 6.
- 2 Desember 2026 (koreksi user): kode kelas SID205, bukan SD-A2; nama akun menjadi `kelompok1-sid205`.
