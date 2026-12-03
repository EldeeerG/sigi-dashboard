# 09: Redesain total: dashboard, bukan laporan

Lanjutan dari plan 08. Pada 3 Desember 2026, setelah tahap 2 dinyatakan selesai, user menolak hasilnya. Plan ini
mengganti arah visual, isi halaman, dan alat grafik serta peta. Yang tetap dipakai: data, fungsi analisis
(`R/analysis.R`, `R/data.R`, `R/format.R`), angka hasil analisis, dan aturan 100% R.

## 1. Kritik user (3 Desember)

1. Render grafik lambat. User minta hasil dirender sekali, disimpan permanen, lalu tinggal diambil saat ganti menu.
2. Tampilan tidak menarik dan terlalu hati-hati. User minta desain yang lebih berani.
3. Tidak ada logo. Yang dimaksud logo sungguhan, bukan emoji.
4. Terlalu banyak tulisan untuk sebuah dashboard. Ada kalimat yang terasa tidak nyambung atau tiba-tiba membahas hal
   lain.
5. Garis panjang selebar halaman terasa aneh. Padding hampir tidak ada, dan peletakan elemen janggal.
6. Interaksinya sedikit, padahal esensi R Shiny adalah web interaktif. Variasi grafik kurang, dan tampilan grafiknya
   tidak menarik.
7. Metode, batasan, tahap pengolahan, perhitungan, dan diagnostik model tidak dibutuhkan orang awam. Semua itu sudah
   ada di laporan.
8. Nama "Senjang" jelek.
9. Gaya Atlas Sekolah boleh diganti total.

## 2. Batasan

Tetap berlaku:
- 100% R. Library R untuk tampilan boleh. Tanpa emoji.
- File yang dikumpulkan hanya `.R` dan `.csv` (PRODUCT.md). Logo ditulis sebagai SVG di dalam kode R.
- Angka sama dengan laporan: Gini nasional 2026 0,368, ANOVA F = 4,79 (p = 0,002), R² = 0,39, klaster 6, 8, 24.

Baru:
- **Dashboard, bukan laporan.** Uji setiap elemen dengan satu pertanyaan: apakah orang awam butuh ini untuk paham
  ketimpangan antarprovinsi? Kalau tidak, elemen itu masuk laporan saja.
- **Anggaran teks.** Paling banyak 60 kata per halaman di luar label sumbu, nama provinsi, dan angka. Satu judul temuan
  per grafik, tanpa paragraf. Rincian angka pindah ke tooltip.
- **Setiap halaman punya interaksi yang mengubah lebih dari satu grafik sekaligus**, misalnya klik provinsi di peta
  menyorot provinsi itu di semua grafik.

## 3. Keputusan

### 3.1 Performa: hitung sekali, kirim seperlunya

Penyebab lambat sekarang ada tiga:
- Server menggambar SVG ggplot di setiap pergantian input.
- Peta leaflet mengirim ulang geometri 357 sampai 430 KB setiap ganti indikator.
- Semua analisis dihitung ulang saat start (5,7 detik).

| Bagian | Sekarang | Baru | Diuji 3 Des |
|---|---|---|---|
| Peta | leaflet, geometri dikirim ulang tiap ganti indikator | **mapgl** (MapLibre). Geometri disederhanakan dengan `rmapshaper` dan dikirim sekali, dengan nilai semua indikator dan tahun sebagai properti. Ganti indikator memakai `maplibre_proxy()` + `set_paint_property()`, jadi yang dikirim hanya aturan warna, bukan geometri | Geometri 392 KB menjadi 63 KB (`keep = 0.1`); peta tanpa peta dasar online bisa dibuat; JavaScript MapLibre terbundel di paket |
| Grafik | ggiraph, SVG digambar server | **echarts4r**. Server hanya mengirim data (beberapa KB), grafik digambar di browser, dengan transisi animasi saat data berubah | echarts 6.0.0 terbundel di paket, jalan tanpa internet |
| Analisis | dihitung saat start | `tools/precompute.R` menghitung sekali dan menyimpan hasilnya sebagai CSV di `dashboard/data/olahan/`. App hanya membaca. Tes memastikan isi CSV sama dengan hitungan ulang dari `data_bersih.csv` | belum |
| Sisa output server | `bindCache` di memori | `bindCache` dengan `cachem::cache_disk()`, sehingga hasil tetap tersimpan walau app di-restart | belum |

Target, diukur di laptop demo:
- Start di bawah 2 detik.
- Ganti indikator di peta di bawah 150 ms, dengan kiriman di bawah 5 KB.
- Pindah halaman di bawah 300 ms.

Keputusan ini menggantikan plan 01 bagian 3.3 ("dashboard menghitung ulang semua analisis saat start"). Kekhawatiran
soal dua sumber angka ditangani dengan tes di atas.

### 3.2 Isi: empat halaman

Halaman Data dan metode dihapus, begitu pula diagnostik regresi, elbow, silhouette, glosarium, tabel statistik
deskriptif, dan tahap pengolahan.

| Halaman | Isi | Interaksi | Rumusan masalah |
|---|---|---|---|
| Ikhtisar | Peta besar sebagai pusat halaman, empat angka kunci dengan sparkline 2024-2026, lima provinsi teratas dan terbawah | Pilih indikator dan tahun, dengan tombol putar untuk animasi 2024 ke 2026. Klik provinsi membuka panel ringkas provinsi itu | 1 |
| Bandingkan | Dua sampai tiga provinsi berdampingan: semua indikator, tren tiga tahun, Gini kota lawan desa | Pilih provinsi lewat cari atau klik di peta mini | 1 |
| Pola | Sebaran per pulau, scatter Gini lawan indikator lain yang bergerak per tahun, peta panas korelasi, perubahan peringkat 2024-2026 | Klik pulau menyaring scatter; brush di scatter menandai provinsi; klik sel korelasi mengganti sumbu scatter | 1, 2, 3 |
| Kelompok | Peta berwarna klaster, profil tiap klaster, daftar anggota, satu kalimat saran kebijakan per klaster | Klik klaster menyorot anggotanya di peta dan di profil | 4 |

Hasil uji statistik tampil sebagai kalimat awam ("Jawa rata-rata lebih timpang dari pulau lain, dan bedanya nyata"),
dengan angka F dan p di tooltip, bukan di tabel.

Cari provinsi ada di bagian atas semua halaman. Provinsi yang dipilih terbawa ke semua halaman.

### 3.3 Variasi grafik

Setiap jenis grafik dipilih karena pertanyaannya, bukan supaya bervariasi. Jenis yang sama tidak dipakai dua kali untuk
tujuan yang berbeda.

| Pertanyaan | Grafik |
|---|---|
| Di mana provinsi yang timpang? | Peta choropleth |
| Bagaimana tren tiap angka kunci? | Sparkline |
| Siapa yang paling dan paling sedikit timpang? | Batang horizontal teratas dan terbawah |
| Siapa yang naik atau turun peringkat? | Bump chart 2024-2026 |
| Kota atau desa yang lebih timpang? | Dumbbell |
| Apakah pulau berbeda? | Beeswarm per pulau dengan garis rata-rata |
| Indikator apa yang bergerak bersama Gini? | Peta panas korelasi |
| Seperti apa hubungannya? | Scatter dengan animasi per tahun |
| Apa ciri tiap kelompok? | Radar atau koordinat paralel, dipilih setelah prototipe |
| Bagaimana satu provinsi dibanding yang lain? | Batang berdampingan di Bandingkan |

### 3.4 Arah visual, nama, dan logo

Arah Atlas Sekolah (plan 08 bagian 3, `.impeccable/surfaces/dashboard-app-r.md`) dibatalkan. Arah baru dipilih lewat
ronde arah impeccable: tiga arah berbeda, masing-masing dengan nama, logo, palet, dan satu halaman Ikhtisar contoh.
User memilih satu. Syarat untuk ketiga arah:
- **Berani.** Satu ciri visual yang langsung dikenali, misalnya warna dasar yang kuat, tipografi besar, atau peta yang
  memenuhi layar. Bukan template admin, dan bukan lagi kertas putih bergaris.
- **Logo** berupa tanda geometris yang punya arti, misalnya kurva Lorenz (kurva yang menjadi dasar Gini Ratio),
  ditulis sebagai SVG di R, ditambah wordmark nama.
- **Ruang.** Skala jarak tetap (misalnya 8, 16, 24, 32, 48 px). Padding panel minimal 24 px di desktop dan 16 px di
  HP. Pemisah antarbagian berupa jarak atau perbedaan permukaan, bukan garis selebar halaman.
- **Gerak.** Ada satu momen gerak yang dirancang: peta dan grafik berpindah warna atau posisi dengan transisi saat tahun
  atau indikator berganti.
- Kontras dan uji buta warna tetap divalidasi dengan angka, seperti di plan 08.

Nama app di shinyapps.io mengikuti nama yang dipilih. Link ini dipakai untuk QR poster, jadi nama harus diputuskan
sebelum QR dicetak dan tidak boleh berubah setelahnya.

### 3.5 Grafik untuk laporan dan poster

Keputusan user 3 Desember: gambar laporan dan poster mengikuti gaya baru. `R/plots.R` (ggplot) tidak lagi dimuat app,
tetapi temanya ditulis ulang mengikuti palet, huruf, dan logo arah baru, lalu `tools/export_figures.R` mengekspor ulang
17 PNG di `figures/` (T03-013). Bentuk grafik di laporan boleh berbeda dari dashboard karena kertas tidak interaktif
(misalnya scatter beranimasi menjadi tiga panel tahun), tetapi warna dan hurufnya sama.

## 4. Jadwal

Batas tetap: bekukan Minggu 6 Desember siang, unggah Rabu 9 Desember 21.00, demo Kamis 10 Desember.

| Waktu | Isi |
|---|---|
| Kamis 3 Des malam | Plan 09 dan task tahap 3 direview user; ronde arah (nama, logo, tiga arah) |
| Jumat 4 Des | Precompute, kerangka dan tema baru, peta mapgl, halaman Ikhtisar |
| Sabtu 5 Des | Bandingkan, Pola, Kelompok; deploy sore |
| Minggu 6 Des pagi | Uji, ukur, perbaikan; bekukan siang |

Deploy (T01-014) mundur dari Jumat 4 Desember ke Sabtu 5 Desember (keputusan user 3 Desember). Ini aman karena link
shinyapps.io sudah bisa diketahui dari nama akun dan nama app sebelum deploy.

Risiko: jadwal ini padat. Ronde arah dibatasi satu putaran. Kalau sampai Sabtu siang ada halaman yang belum jadi,
halaman itu tidak ditampilkan dan yang sudah jadi tetap di-deploy.

## 5. Task tahap 3 (garis besar)

File task ditulis di `tasks/tahap-3-redesain/` setelah plan ini disetujui.

| ID | Judul | Dependensi |
|---|---|---|
| T03-001 | Perbarui PRODUCT.md (pengguna awam, tanpa metode) | |
| T03-002 | Riset referensi visual dan interaksi, lalu ronde arah: tiga arah dengan nama, logo, palet, contoh Ikhtisar | T03-001 |
| T03-003 | Precompute analisis ke CSV, dengan tes kesamaan | |
| T03-004 | Kerangka app, tema, logo, dan cache disk | T03-002 |
| T03-005 | Peta mapgl dengan geometri sekali kirim | T03-003, T03-004 |
| T03-006 | Halaman Ikhtisar | T03-005 |
| T03-007 | Halaman Bandingkan | T03-005 |
| T03-008 | Halaman Pola | T03-004 |
| T03-009 | Halaman Kelompok | T03-005 |
| T03-010 | Hapus halaman dan kode lama, sesuaikan tes server | T03-006 sampai T03-009 |
| T03-011 | Uji, ukur, dan tinjauan akhir | T03-010 |
| T03-012 | Deploy (menggantikan T01-014) | T03-011 |
| T03-013 | Tema ggplot gaya baru dan ekspor ulang `figures/`, Minggu 6 Des setelah pembekuan | T03-004 |

## 6. Bagian plan lama yang digantikan

| Plan lama | Diganti |
|---|---|
| 01 bagian 3.1 (enam tab) | Bagian 3.2 (empat halaman) |
| 01 bagian 3.3 (analisis dihitung saat start) | Bagian 3.1 (precompute) |
| 07 target performa | Bagian 3.1 |
| 08 bagian 2 (ggiraph, leaflet) | echarts4r, mapgl; reactable hanya kalau masih ada tabel |
| 08 bagian 3 (Atlas Sekolah, nama Senjang) | Bagian 3.4 |
| 08 bagian 4 (glosarium dan kalimat analisis tetap ada) | Bagian 3.2: glosarium dibuang, kalimat analisis jadi kalimat awam |
| 03 naskah teks | Ditulis ulang per halaman di task masing-masing, mengikuti anggaran 60 kata |
| PRODUCT.md "an expert can check every number and method" | Ahli membaca laporan; dashboard untuk orang awam (T03-001) |
| T01-014 (deploy Jumat 4 Des) | T03-012 (Sabtu 5 Des) |

## 7. Pertanyaan Terbuka

Semua pertanyaan awal sudah dijawab user 3 Desember:
1. Nama: user menyerahkan pilihan ("yang bagus"). Calon Lorenz, Jurang, Timbang, dan Rasio diuji bersama logonya di
   ronde arah. Ketiga arah boleh memakai nama yang sama atau berbeda, dan nama akhir ikut dengan arah yang dipilih user.
2. Unduh data CSV: diserahkan ke agen. Keputusan: dibuang. Dashboard untuk orang awam, dan data lengkap ada di
   lampiran laporan.
3. Gambar laporan dan poster: gaya baru (bagian 3.5, T03-013).

## Log Revisi

- 3 Desember 2026: dibuat.
- 3 Desember 2026 (jawaban user): pertanyaan terbuka 1 sampai 3 dijawab; bagian 3.5 diganti; T03-002 ditambah riset
  referensi; T03-013 ditambah.
