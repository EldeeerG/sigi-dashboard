# 15: Laporan akhir

Laporan UAS (35% nilai) disusun dari draf Bab 1 dan 2 Anggota B ("draft bab 1, 2" di Drive, 4 Desember), progress report,
dan semua yang sudah dikerjakan di SIGI. Tenggat unggah Rabu 9 Desember 2026 pukul 21.00.

## 1. Penilaian catatan revisi dari teman (8 Desember)

Catatan dicek terhadap draf, data, kode, dan Panduan Proposal dan Skripsi FTMM 2023.

| Butir | Benar? | Tindakan |
|---|---|---|
| Bab 1 no. 1: rumusan dan tujuan bernomor, berpasangan 1:1 | Benar soal nomor dan pasangan. Soal kalimat tanya: panduan FTMM (5.2.1 b) meminta kalimat pernyataan, template dosen tidak mengatur | Bernomor, tujuan 1:1. Kalimat pernyataan (keputusan 5) |
| Bab 1 no. 2: Gini 0,368 dibandingkan Maret 2025 | Benar. `nasional.csv`: 0,379 (2024), 0,375 (2025), 0,368 (2026); dashboard juga membandingkan Maret ke Maret | Ganti pembanding jadi Maret 2025, sitasi BRS BPS |
| Bab 1 no. 3: hasil analisis di latar belakang | Benar sebagai risiko | Paragraf "Gambaran awal" jadi dua kalimat |
| Bab 1 no. 4: "Anehnya" | Benar | Ganti "Namun" |
| Bab 2 no. 1: metode tanpa rujukan | Benar, 2.6 sampai 2.8 tanpa sitasi | Rujukan buku statistik dan artikel asli metode |
| Bab 2 no. 2: Kuznets dan Lorenz | Benar sebagai tambahan. Catatan: Kuznets menjelaskan perubahan dalam waktu; memakainya untuk perbandingan antarprovinsi satu tahun ditulis sebagai dugaan, bukan bukti | Tambah di landasan teori |
| Bab 2 no. 3: kategori Gini BPS | Benar, `kategori_gini` memakai batas 0,3 dan 0,5 | Definisi dan sumber di 2.1 |
| Bab 2 no. 4: definisi TPT, RLS, pengeluaran disesuaikan, IPM | Benar | Definisi BPS per indikator |
| Bab 2 no. 5: temuan Maluku-Papua di 2.5 | Benar, kalimat itu hasil data sendiri | Pindah ke Bab 4 |
| Bab 2 no. 6: Breusch-Pagan | Benar, kode belum menjalankannya. Dicek 8 Desember: BP = 2,49; df = 4; p = 0,65 (varians homogen) | Tambah ke analisis dan laporan |
| Bab 2 no. 7: Indeks Williamson | Benar. Williamson (1965) mengukur sebaran PDRB per kapita antarwilayah berbobot penduduk; wilayahnya bisa kabupaten/kota atau provinsi | Betulkan definisi |
| Bab 2 no. 8: Nowi dkk. K-Medoids | Benar, judulnya PCA dan K-Medoids | Sebut K-Medoids |
| Bab 2 no. 9: tabel penelitian terdahulu, gambar kerangka, hipotesis | Benar, lazim di skripsi. Panduan FTMM menaruh hipotesis di Pendahuluan "bila ada"; diletakkan di akhir Bab 2 setelah kerangka pemikiran | Tambah ketiganya |

Catatan tambahan yang tidak disebut teman: kesimpulan tren per pulau harus "turun dari 2024 ke 2026", bukan "turun
tiap tahun" (Maluku-Papua naik di 2025; T07-014). Nomor subbab Bab IV di template tertulis 1.1 sampai 1.4; dibetulkan
jadi 4.x.

## 2. Keputusan (jawaban user 8 Desember)

1. Kerangka 5 bab dan subbab template dosen dipertahankan; subbab gaya skripsi disisipkan di dalamnya.
2. Keluaran file Word di `laporan/` project, gambar dari `figures/` dan screenshot dashboard.
3. Bab 1 dan 2 Anggota B diperbaiki seperlunya dan ditambah, tidak ditulis ulang.
4. Nama klaster ikut dashboard: Banyak warga miskin, Makmur tapi timpang, Lebih merata. Alasan perubahan dari progress
   report ditulis di Bab 4.
5. Hal yang tidak diatur template dosen mengikuti Panduan Proposal dan Skripsi FTMM 2023. Akibatnya: rumusan masalah
   berupa kalimat pernyataan (5.2.1 b); hipotesis di Bab 1 setelah tujuan (5.2.1 d), bukan di Bab 2; manfaat
   penelitian untuk objek amatan dan ilmu, bukan untuk mahasiswa (5.2.1 e); 80% pustaka dari 5 tahun terakhir (5.2.2);
   APA 7 (5.3.1); Times New Roman 12 (6.2.1) dan aturan pengetikan lain di bagian 6.

## 3. Struktur

```
Halaman judul, Daftar Isi, Daftar Tabel, Daftar Gambar
BAB I PENDAHULUAN
  1.1 Latar Belakang  1.2 Rumusan Masalah  1.3 Tujuan Penelitian  1.4 Batasan Penelitian  1.5 Hipotesis Penelitian
  1.6 Manfaat Penelitian
BAB II TINJAUAN PUSTAKA
  2.1 Landasan Teori: kemiskinan dan ketimpangan; kurva Lorenz, Gini ratio, kategori BPS; hipotesis Kuznets;
      ketimpangan antarwilayah (Williamson) dan kota-desa; definisi indikator BPS
  2.2 Landasan Metode: analisis data eksploratif, ANOVA dan Tukey, korelasi dan regresi dengan uji asumsi klasik,
      k-means dengan elbow dan silhouette, visualisasi interaktif
  2.3 Penelitian Terdahulu (tabel)
  2.4 Kerangka Pemikiran (gambar)
BAB III METODOLOGI
  3.1 Sumber Data (populasi, variabel)  3.2 Metode Data Pre-processing  3.3 Metode Analisis Data
  3.4 Metode Visualisasi Data  3.5 Diagram Alir Penelitian
BAB IV ANALISIS DAN PEMBAHASAN
  4.1 Deskripsi Data  4.2 Data Pre-processing  4.3 Analisis Data Eksploratif
  4.4 Hasil Analisis (ANOVA, regresi, klaster)  4.5 Visualisasi Data R-Shiny  4.6 Pembahasan
BAB V KESIMPULAN DAN SARAN
  5.1 Kesimpulan (satu butir per rumusan)  5.2 Saran
DAFTAR PUSTAKA (APA 7)
LAMPIRAN: tautan dashboard dan repositori, tabel data 2026, keluaran uji
```

Angka di Bab 4 diambil dari kode (`dashboard/R/analysis.R`, `tests/test_analysis.R`), bukan diketik ulang.

## 4. Task tahap 8

| ID | Judul | Isi | Estimasi |
|---|---|---|---|
| T08-001 | Rujukan | Cari dan cek rujukan metode, teori, definisi BPS, rilis Gini Maret 2026; semua harus ada dan bisa dibuka | 1 jam |
| T08-002 | Bab 1 dan 2 | Catatan bagian 1, landasan teori dan metode, tabel penelitian terdahulu, gambar kerangka, hipotesis | 2 jam |
| T08-003 | Bab 3 | Sumber data, pre-processing, metode analisis (dengan Breusch-Pagan), visualisasi, diagram alir | 1 jam |
| T08-004 | Bab 4 dan 5 | Deskripsi, pre-processing, EDA, hasil analisis, dashboard dengan screenshot, pembahasan, kesimpulan, saran | 2,5 jam |
| T08-005 | Word dan tinjauan | Skrip Markdown ke Word (Times New Roman 12, 1,5 spasi, daftar isi, tabel, gambar), tinjauan reviewer, cek angka | 1,5 jam |

Pekerja: `research` dan `scout` untuk rujukan (T08-001), Direktur menulis (T08-002 sampai T08-004), `reviewer` untuk
tinjauan akhir (T08-005). Perkiraan 4 sampai 5 panggilan pekerja.

## 5. Pertanyaan Terbuka

1. Rumusan masalah sebagai kalimat tanya (catatan teman) atau kalimat pernyataan (panduan FTMM)?
   Jawaban: kalimat pernyataan; template dosen tidak mengatur, jadi panduan FTMM berlaku (keputusan 5).
2. Breusch-Pagan cukup dihitung untuk laporan (skrip di `tools/`), atau juga ditambahkan ke `analysis.R` dan tesnya?
   Usulan: ke `analysis.R` dan tes, supaya angka laporan dan kode satu sumber; tidak ditampilkan di dashboard.
   Jawaban: ke `analysis.R` dan tes (8 Desember).

## Log Revisi

- 8 Desember 2026: dibuat.
- 8 Desember 2026: Pertanyaan Terbuka 1 dijawab; aturan FTMM berlaku bila template dosen tidak mengatur (keputusan 5);
  hipotesis pindah ke Bab 1 (1.5), manfaat jadi 1.6.
- 8 Desember 2026: Pertanyaan Terbuka 2 dijawab; tahap 8 dimulai.
- 8 Desember 2026: aturan dosen di Panduan Tim dicatat dan didahulukan atas panduan FTMM: Word dan PDF, A4, font 12,
  margin 3 cm di keempat sisi, spasi 1,5, maksimal 30 halaman di luar lampiran; nama file EVD_KELAS_NIM1_NIM2_NIM3.
