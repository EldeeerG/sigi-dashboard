# 13: Revisi tahap 6: bug interaksi, garis acuan, judul grafik, dan pemilih tahun

Lanjutan dari plan 12. Pada 4 Desember 2026 user mencoba hasil tahap 5 dan menemukan bug serta meminta beberapa
perubahan. Semua bug sudah direproduksi di browser sebelum plan ini ditulis. Deploy (T04-009) menunggu tahap ini.

## 1. Catatan user (4 Desember, sore)

1. Blok rel "turun dari 0,375 (2025)": 2025 bulan apa? Kenapa tidak dibandingkan dengan Februari 2026?
2. Garis tren di scatter Patterns tidak terlihat.
3. Grafik kota-desa kosong ketika hanya satu provinsi dipilih; nama provinsi tampil per huruf.
4. Garis acuan (garis Indonesia) perlu warna yang lebih jelas.
5. Tooltip Urutan menampilkan "{@teks}".
6. Pemilih tahun jangan berupa daftar yang turun semua; sediakan ketik dengan keyboard dan tombol naik-turun tahun.
7. Judul halaman menulis "Maret" untuk semua tahun.
8. Grafik perlu judul.
9. (Opsional) Tambah visualisasi interaktif lain.
10. Setiap memilih pasangan penduduk miskin dan pengeluaran, tampilan rusak sampai halaman dimuat ulang.
11. Ikon tab browser masih ikon bola dunia bawaan; diurus sekarang atau saat deploy?
12. Kenapa bawaan Compare tiga provinsi itu? Grafik kota-desa juga rusak dengan Bali saja.
13. Di Tren Overview, nama provinsi hanya muncul di titik lingkaran, bukan saat garisnya disorot.
14. Ruang di kanan tab rel terlalu kosong.
15. Judul menulis "TPT" padahal chipnya "Pengangguran"; teks tab sebaiknya di tengah; jarak angka kunci ke keterangannya
    terlalu lebar dan angkanya sebaiknya rata tengah; apakah "8,8 kali" dan "2,0 kali" dari tertinggi ke terendah?

## 2. Penyebab yang ditemukan

| No | Catatan | Penyebab |
|---|---|---|
| P1 | 10 | Input radio yang disembunyikan (`position: absolute`) pada daftar pasangan dan chip tidak punya induk berposisi, jadi letaknya dihitung terhadap tata letak luar, bukan wadah yang digulir. Dokumen menjadi 3396 px dalam layar 557 px. Klik pada pasangan memfokuskan input itu, browser menggulir dokumen (`scrollTop` 552), dan seluruh halaman tergeser ke atas. Pasangan mana pun bisa memicunya, bukan hanya penduduk miskin dan pengeluaran. |
| P2 | 2 | Titik garis tren terkirim sebagai objek bernama (`{"1": 3,44, "(Intercept)": 14376}`) karena nama koefisien `lm()` ikut terbawa. echarts tidak bisa menggambarnya, jadi garis tren tidak pernah tampil sejak tahap 4. `tools/series_check.R` hanya menghitung jumlah titik, jadi tidak menangkapnya. |
| P3 | 3 | Vektor R berpanjang satu dikirim sebagai teks tunggal, bukan daftar. Sumbu kategori kota-desa menerima "DKI Jakarta" sebagai teks, dan echarts membacanya per huruf. |
| P4 | 5 | Template `{@teks}` hanya dibaca echarts di label, tidak di tooltip. Label angka Urutan benar, tooltipnya tidak. |
| P5 | 4 | Garis Indonesia di Urutan sengaja diletakkan di bawah batang (tahap 4, supaya tidak menimpa angka), sehingga hanya terlihat di celah antarbatang. Garis acuan di scatter dan sebaran pulau berwarna abu tipis. |
| P6 | 7 | Bukan bug. Judul sudah mengikuti periode indikator: TPT "Februari", IPM, pengeluaran, dan lama sekolah tanpa bulan. Gini Ratio dan penduduk miskin memang diukur BPS lewat Susenas Maret tiap tahun, jadi "Maret" benar untuk ketiga tahun. |
| P7 | 1 | Data Gini dan kemiskinan yang dipakai kelompok hanya Maret. Tidak ada angka Februari 2026; BPS merilis Gini untuk Maret dan September. Pembanding yang tersedia adalah Maret 2025, tetapi label "(2025)" tidak menyebut bulannya. |
| P8 | 12 | Bawaan Compare (DKI Jakarta, Papua Tengah, Bali) campuran satu ujung Gini dan dua ujung kemiskinan, ditulis tetap di kode (`COMPARE_DEFAULT`), dan tidak memuat Gini terendah. Grafik kota-desa dengan Bali saja adalah P3. |
| P9 | 13 | Tooltip Tren dipasang per titik tahun (`trigger: item`), jadi garis yang disorot hanya menebal; nama baru muncul tepat di titik. Garis Indonesia ikut memudar saat provinsi lain disorot. echarts 6 mendukung `triggerLineEvent` (pointer di sepanjang garis) dan label ujung yang hanya tampil saat disorot (`emphasis.endLabel`), dicek di kode echarts. |
| P10 | 14 | Jarak tab ke tepi kiri dan kanan rel sama (24 px); yang kosong adalah ruang di dalam tab: teks sekitar 110 px di tab selebar 203 px. User memilih rel yang lebih ramping. |
| P11 | 15 | Nama pendek indikator TPT di `format.R` tidak sama dengan label chip. Kolom angka kunci tetap 220 px. Keterangan "selisih" salah: angkanya hasil bagi tertinggi dengan terendah (Papua Tengah 30,41% / Bali 3,44%; DKI Jakarta 0,435 / Kep. Bangka Belitung 0,214), bukan selisih. |

## 3. Keputusan

### 3.1 Bug (P1 sampai P4), dikerjakan pertama
- Label chip, menu rel, dan daftar pasangan diberi `position: relative`, jadi input tersembunyi tetap di dalam wadahnya.
- Titik garis tren dikirim tanpa nama (`unname`).
- Semua data sumbu kategori dan legenda yang berasal dari pilihan pengunjung dikirim sebagai daftar (`as.list`).
- Tooltip Urutan memakai teks jadi per provinsi, seperti peta.
- `tools/series_check.R` diperluas: garis tren harus berisi pasangan angka, sumbu kota-desa harus berupa daftar, tooltip
  tidak boleh berisi "{@", dan dokumen tidak boleh bisa digulir setelah setiap klik pasangan dan chip.

### 3.2 Garis acuan lebih jelas (P5)
- Garis Indonesia di semua grafik: tinta, tebal 2 px, putus-putus, dengan label "Indonesia" atau "Rata-rata provinsi".
- Urutan: garis di atas batang; angka dipindah ke pangkal batang di dalam batang (teks terang), jadi garis tidak lagi
  menimpa angka.

### 3.3 Label periode (P6, P7)
- Bulan dihapus dari semua label: judul halaman ("GINI RATIO 2026", "TPT 2026"), judul blok rel ("Indonesia 2026"),
  dan pembanding ("turun dari 0,375 (2025)"). Tetap valid karena setiap indikator memakai bulan yang sama di ketiga
  tahun, jadi perbandingan antartahun setara.
- Periode disebut sekali di kaki halaman, supaya pengunjung yang mencocokkan dengan rilis BPS (yang juga punya angka
  September untuk Gini dan kemiskinan, dan Agustus untuk TPT) tahu bulannya: "© 2026 SIGI. Data: BPS; Gini Ratio dan
  kemiskinan per Maret, TPT per Februari."
- Data September, Februari, dan Agustus tidak ditambahkan, karena data kelompok dan laporan memakai bulan di atas.

### 3.4 Pemilih tahun (catatan 6)
- Kotak tahun yang bisa diketik, dengan dua segitiga bertumpuk di dalam kotak, di tempat ikon panah dropdown sekarang:
  segitiga atas menaikkan tahun, bawah menurunkan (jawaban nomor 1). Tombol Putar tetap di sebelah kotak.
- Tahun di luar data ditolak: ketikan di luar 2024 sampai 2026 kembali ke tahun terdekat; tombol tidak aktif di ujung.

### 3.5 Judul grafik (catatan 8)
- Lembar utama Overview diberi judul per tampilan: Peta "Sebaran <indikator> 38 provinsi", Urutan "38 provinsi dari
  tertinggi", Tren "<indikator> 38 provinsi, 2024-2026", Tabel "Semua indikator, <tahun>".
- Peta Clusters diberi judul "Peta tiga kelompok provinsi".
- Grafik lain sudah berjudul.

### 3.6 Ikon tab (catatan 11)
- Logo SIGI (kurva di kotak, sama dengan logo di rel) dipakai sebagai ikon tab browser: SVG di `dashboard/www/`,
  ditambah PNG 32 px untuk browser yang tidak membaca SVG. Dibuat sekarang, bukan saat deploy, karena ikon adalah file
  app yang ikut terunggah dan bisa diuji di preview lokal.

### 3.7 Bawaan Compare (P8)
- Bawaan dihitung dari data tahun terakhir: provinsi dengan Gini Ratio tertinggi dan terendah (sekarang DKI Jakarta dan
  Kep. Bangka Belitung). Garis atau penanda Indonesia menjadi pembanding ketiga, jadi alasannya terbaca tanpa teks.
- Provinsi yang dipilih pengunjung tetap masuk lebih dulu; batas tiga provinsi tetap.

### 3.8 Sorotan Tren (P9)
- Pointer di mana saja di sepanjang garis provinsi memicu sorotan, tidak hanya di titik tahun.
- Garis yang disorot menampilkan nama dan nilai tahun terakhirnya di ujung kanan, seperti label Indonesia.
- Garis Indonesia dan provinsi pilihan tidak memudar saat provinsi lain disorot.

### 3.9 Rel lebih ramping (P10)
- Lebar rel 252 menjadi 216 px; jarak kiri-kanan tetap 24 px. Tab, blok Indonesia, dan merek ikut menyempit; teks yang
  tidak muat dilipat rapi, tidak dipotong.

### 3.10 Label dan angka kunci (P11)
- Nama pendek TPT menjadi "Pengangguran" di semua judul dan kalimat; kaki halaman "pengangguran per Februari".
- Teks tab rel di tengah.
- Angka kunci: kolom angka selebar angka terlebar (subgrid), angka rata tengah di kolom itu; keterangan menyebut
  tertinggi dan terendah, bukan "selisih".

### 3.11 Visualisasi tambahan (catatan 9, opsional)
Ditunda atas permintaan user (jawaban nomor 2), dan pada 4 Desember sore user memilih sorotan Tren dulu. Usulan
yang sudah disampaikan: tampilan Perubahan (panah per provinsi antara dua tahun), peta perubahan, sebaran per kelompok.
T06-006 tetap ada dengan status belum dan tidak menahan deploy.

## 4. Task tahap 6

| ID | Judul | Isi |
|---|---|---|
| T06-001 | Halaman tergeser saat klik | 3.1 butir 1, plus tes gulir |
| T06-002 | Garis tren, kota-desa satu provinsi, tooltip Urutan | 3.1 butir 2 sampai 4, plus tes |
| T06-003 | Garis acuan Indonesia | 3.2 |
| T06-004 | Label periode dan judul grafik | 3.3, 3.5 |
| T06-005 | Pemilih tahun ketik dan tombol | 3.4 |
| T06-006 | Visualisasi tambahan | 3.11, ditunda |
| T06-008 | Ikon tab | 3.6 |
| T06-009 | Bawaan Compare | 3.7 |
| T06-010 | Sorotan Tren | 3.8 |
| T06-011 | Rel lebih ramping | 3.9 |
| T06-012 | Label dan angka kunci | 3.10 |
| T06-007 | Uji, sisir, tinjauan | Ketiga tes, sapuan tiga ukuran, dokumen; tidak menunggu T06-006 |

Rincian di `tasks/tahap-6-revisi/`. T04-009 bergantung pada T06-007.

## 5. Bagian plan lama yang digantikan

| Plan lama | Bagian | Diganti oleh |
|---|---|---|
| 12 | 3.3, tahun sebagai dropdown | 3.4 di sini |
| 11 | Garis Indonesia di Urutan di bawah batang (perbaikan tinjauan tahap 4) | 3.2 di sini |
| 12 | 3.4, kaki halaman hanya hak cipta dan tautan BPS | 3.3 di sini (ditambah periode) |
| 11 dan 12 | Bulan di judul halaman dan judul blok rel | 3.3 di sini |

## 6. Pertanyaan Terbuka

Terjawab 4 Desember 2026; jawaban di bawah tiap pertanyaan.

1. Tombol tahun: segitiga turun dan naik (seperti ikon panah pada dropdown sekarang) atau tanda minus dan plus (seperti
   tombol zoom peta)?
   Jawaban: segitiga bertumpuk, di dalam kotak tahun seperti ikon dropdown sekarang.
2. Visualisasi tambahan, kalau ingin. Usulan yang menjawab rumusan masalah:
   a. Overview, tampilan "Perubahan": tiap provinsi sebagai panah dari tahun awal ke tahun akhir yang dipilih, diurutkan
      dari yang paling membaik; klik memilih provinsi.
   b. Overview, peta perubahan: warna menunjukkan naik atau turun antara dua tahun.
   c. Tidak ada tambahan; cukup perbaikan.
   Jawaban: nanti dulu. Ditunda, bukan dibatalkan.

## Log Revisi

- 4 Desember 2026: dibuat.
- 4 Desember 2026: jawaban Pertanyaan Terbuka dimasukkan ke 3.4 dan 3.6; T06-007 tidak lagi bergantung pada T06-006.
- 4 Desember 2026: hasil tinjauan user pada 3.3. Bulan dihapus dari semua label dan periode disebut sekali di kaki
  halaman, menggantikan label "(Maret 2025)" di rel.
- 4 Desember 2026: catatan 11 (ikon tab) ditambahkan sebagai 3.6 dan T06-008; visualisasi tambahan menjadi 3.7.
- 4 Desember 2026: catatan 12 (bawaan Compare) ditambahkan sebagai P8, 3.7, dan T06-009; visualisasi tambahan menjadi 3.8.
- 4 Desember 2026: catatan 13 (sorotan Tren) ditambahkan sebagai P9, 3.8, dan T06-010; visualisasi tambahan menjadi 3.9.
- 4 Desember 2026: catatan 14 (ruang kosong di tab rel) ditambahkan sebagai P10, 3.9, dan T06-011; user memilih rel
  yang lebih ramping lewat pertanyaan; visualisasi tambahan menjadi 3.10.
- 4 Desember 2026: catatan 15 ditambahkan sebagai P11, 3.10, dan T06-012 (dikerjakan langsung atas permintaan user);
  visualisasi tambahan menjadi 3.11.
