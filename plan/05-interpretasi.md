# 05: Kemudahan interpretasi grafik

Lanjutan dari plan 01 sampai 04. Grafik dibuat untuk dibaca dan ditafsirkan, jadi plan ini memeriksa tiap grafik
dengan satu pertanyaan: apakah pembaca bisa menyebut kesimpulannya dengan benar dalam beberapa detik, tanpa
penjelasan dari kelompok? Grafik yang tidak lolos diganti bentuknya. Bagian plan lama yang digantikan disebut di tiap
butir.

Angka contoh dihitung dari `data_bersih.csv` tahun 2026 dengan R pada 2 Desember 2026.

## 1. Aturan untuk semua grafik

1. **Selalu ada pembanding.** Nilai "tinggi" atau "rendah" tidak bisa ditafsirkan tanpa acuan. Tiap grafik memuat
   garis atau penanda angka nasional (jika ada di data) atau median 38 provinsi, dengan label langsung di garisnya.
2. **Urutan bermakna.** Batang dan kategori diurutkan menurut nilai, kecuali urutannya sendiri bermakna (tahun).
   Wilayah diurutkan dari rata-rata tertinggi, bukan urutan barat ke timur.
3. **Label langsung, legenda seperlunya** (plan 02 pola 3).
4. **Hover menjawab "terus kenapa?"**: nama provinsi, nilai dengan satuan, peringkat dari 38, dan selisih dari angka
   nasional atau median. Contoh: "DKI Jakarta · Gini Ratio 0,435 · peringkat 1 dari 38 · 0,067 di atas nasional".
5. **Warna tidak menilai.** Tidak ada merah-hijau untuk baik-buruk. Selain buta warna merah-hijau, warna penilai
   membuat grafik terbaca sebagai vonis. Arah baik-buruk ditulis dengan kata di keterangan (plan 03 bagian 3, kolom
   Arah).
6. **Peta: lebih gelap berarti nilai lebih tinggi**, untuk semua indikator. Legenda menulis arahnya, misalnya "Lebih
   gelap: Gini Ratio lebih tinggi (lebih timpang)" atau "Lebih gelap: IPM lebih tinggi (lebih baik)". Angka nasional
   diberi tanda pada skala legenda.
7. **Satu grafik, satu pertanyaan.** Grafik yang menjawab dua pertanyaan dipecah.
8. **"Cara membaca" hanya untuk bentuk yang tidak lazim.** Satu kalimat kecil di bawah subjudul, hanya untuk grafik
   di bagian 3 yang ditandai. Ranking batang dan garis tren tidak memerlukannya.

## 2. Grafik yang diganti bentuknya

| Grafik di plan lama | Masalah tafsir | Pengganti |
|---|---|---|
| Histogram statistik deskriptif (T01-015) | Dengan 38 provinsi, bentuk histogram berubah banyak tergantung lebar kelas, dan pembaca tidak bisa tahu provinsi mana di batang mana | Dot plot: satu titik per provinsi pada satu sumbu, titik bertumpuk bila berdekatan, hover nama. Garis nasional dan median berlabel |
| Heatmap korelasi 6x6 (T01-007) | 15 pasangan sekaligus; pembaca awam tidak tahu harus mulai dari mana; separuh sel mengulang separuh lainnya | Batang horizontal korelasi tiap indikator dengan Gini Ratio, diurutkan, ditandai signifikan atau tidak. Heatmap lengkap pindah ke accordion "Semua pasangan korelasi" |
| Scatter dengan warna wilayah (T01-007) | Enam warna wilayah bersaing dengan pertanyaan utamanya (apakah provinsi miskin juga timpang) | Scatter dengan garis angka nasional di kedua sumbu, membagi bidang menjadi empat kuadran berlabel. Titik abu-abu, sorotan beraksen. Warna wilayah dihapus; wilayah ada di hover |
| Tabel koefisien regresi sebagai tampilan utama (T01-008) | Koefisien 0,00001 untuk pengeluaran terbaca "tidak berpengaruh" karena satuannya ribu rupiah | Kalimat dalam satuan yang bisa dibayangkan, lalu batang koefisien terstandar untuk membandingkan kekuatan hubungan. Tabel tetap ada di bawahnya |
| ANOVA hanya tabel F, p, Tukey (T01-008) | Tabel uji tidak menunjukkan wilayah mana yang tinggi | Grafik rata-rata per wilayah dengan interval kepercayaan 95% dan titik provinsi di belakangnya; tabel di bawah |
| Tabel profil klaster dalam satuan asli (T01-009) | Lima satuan berbeda (indeks, persen, tahun, ribu rupiah) tidak bisa dibandingkan sekilas | Grafik profil: tiap klaster satu baris titik pada sumbu z-score, nol = rata-rata 38 provinsi. Tabel satuan asli di bawahnya |
| Elbow dan silhouette di tampilan utama (T01-009, plan 04 bagian 1.3) | Grafik teknis yang hanya menjawab "kenapa k = 3", bukan "provinsi mana mirip mana" | Pindah ke accordion "Pemilihan jumlah klaster". Tampilan utama: profil, peta klaster kecil, daftar anggota |

## 3. Rancangan tafsir per grafik

Kolom "Cara membaca" diisi hanya bila perlu (aturan 1.8). Teks mengikuti gaya plan 03.

### 3.1 Eksplorasi

| Grafik | Pertanyaan yang dijawab | Pembanding | Cara membaca |
|---|---|---|---|
| Dot plot deskriptif | Seberapa menyebar nilai indikator ini antarprovinsi? | Garis nasional, garis median | "Satu titik adalah satu provinsi." |
| Ranking | Provinsi mana paling timpang? | Garis nasional | tidak perlu |
| Strip plot wilayah | Wilayah mana yang provinsinya lebih timpang? | Garis nasional; penanda rata-rata wilayah | "Satu titik adalah satu provinsi; garis pendek adalah rata-rata provinsi di wilayah itu." |
| Kota dan desa | Di wilayah mana ketimpangan kota lebih tinggi dari desa? | Batang kota dan desa berdampingan | tidak perlu |
| Tren | Naik atau turun dari 2024 ke 2026? | Garis nasional | tidak perlu |
| Kesenjangan antarprovinsi | Pada indikator apa provinsi paling berjauhan? | Rasio tertinggi/terendah | Kolom rasio diberi keterangan: "Rasio 8,8 berarti nilai tertinggi 8,8 kali nilai terendah." |
| Korelasi dengan Gini Ratio | Indikator apa yang bergerak bersama Gini Ratio? | Garis r = 0 | "Batang ke kanan: makin tinggi indikator, makin tinggi Gini Ratio. Batang pudar: tidak signifikan pada taraf 5%." |
| Scatter kuadran | Apakah provinsi yang miskin juga timpang? | Garis nasional pada kedua sumbu | "Garis putus-putus adalah angka nasional. Kanan atas: lebih miskin dan lebih timpang daripada nasional." |

Label kuadran scatter (Gini Ratio dan penduduk miskin, Maret 2026), dihitung dari data:

| Kuadran | Label | Jumlah 2026 |
|---|---|---|
| Kanan atas | Lebih miskin, lebih timpang | 5 (DI Yogyakarta, Gorontalo, Papua, Papua Barat, Papua Selatan) |
| Kiri atas | Kurang miskin, lebih timpang | 2 (DKI Jakarta, Jawa Barat) |
| Kanan bawah | Lebih miskin, kurang timpang | 15 |
| Kiri bawah | Kurang miskin, kurang timpang | 16 |

"Lebih" dan "kurang" di sini selalu dibanding angka nasional. Kuadran ini menunjukkan langsung isi judul utama:
hanya 5 dari 20 provinsi yang kemiskinannya di atas nasional juga memiliki Gini Ratio di atas nasional. Kuadran
hanya digambar bila sumbu X dan Y keduanya punya angka nasional (Gini Ratio dan penduduk miskin); pasangan lain memakai
garis median 38 provinsi dengan label "median".

### 3.2 Analisis

**ANOVA.** Grafik rata-rata wilayah dengan interval kepercayaan 95%. Cara membaca: "Titik besar adalah rata-rata
provinsi di wilayah itu; garis mendatar adalah rentang kepercayaan 95%. Rentang yang tidak saling tumpang-tindih
menunjukkan perbedaan yang jelas." Kalimat hasil dan Tukey tetap dari plan 03 bagian 5.5.

Catatan: rentang kepercayaan Bali-Nusa Tenggara (3 provinsi) akan sangat lebar. Itu informasi yang benar dan dibiarkan;
keterangan menyebut "Bali-Nusa Tenggara hanya 3 provinsi" (sudah di plan 03).

**Regresi.** Urutan tampilan:

1. Kalimat dalam satuan nyata (templat, contoh 2026):
   > Dengan indikator lain tetap, provinsi yang penduduk miskinnya 1 poin persen lebih tinggi memiliki Gini Ratio
   > rata-rata 0,006 lebih tinggi. Provinsi dengan pengeluaran per kapita Rp1 juta per tahun lebih tinggi memiliki
   > Gini Ratio rata-rata 0,015 lebih tinggi. TPT dan lama sekolah tidak berhubungan signifikan.

   Pengeluaran dinyatakan per Rp1 juta karena satuan data (ribu rupiah) membuat koefisiennya tampak nol.
2. Batang koefisien terstandar, judul "Penduduk miskin dan pengeluaran per kapita sama kuat hubungannya dengan Gini
   Ratio". Contoh 2026: penduduk miskin 0,75, pengeluaran 0,77, TPT 0,14, lama sekolah 0,03. Cara membaca: "Panjang
   batang membandingkan kekuatan hubungan antarindikator yang satuannya berbeda. Batang pudar: tidak signifikan."
3. Kalimat penjelas tanda yang tampak bertentangan (plan 03 bagian 5.2 catatan butir 3), di sini dengan angkanya:
   "Penduduk miskin dan pengeluaran per kapita saling berkorelasi negatif (r = -0,70): provinsi miskin umumnya
   berpengeluaran rendah. Regresi memisahkan keduanya. Di antara provinsi dengan tingkat kemiskinan yang sama, yang
   pengeluarannya lebih tinggi cenderung lebih timpang; di antara provinsi dengan pengeluaran yang sama, yang lebih
   miskin cenderung lebih timpang."
4. Tabel koefisien, R², VIF.
5. Accordion diagnostik dan kekokohan (plan 04 bagian 1.4).

**Klaster.** Urutan tampilan:

1. Grafik profil z-score (judul: "Tiga kelompok provinsi dengan masalah yang berbeda"). Cara membaca: "Nol adalah
   rata-rata 38 provinsi. Titik di kanan nol berarti klaster ini di atas rata-rata pada indikator tersebut." Profil
   2026 untuk acuan uji:

   | Klaster | Gini Ratio | Penduduk miskin | TPT | Lama sekolah | Pengeluaran |
   |---|---|---|---|---|---|
   | Kemiskinan tinggi, pendidikan rendah (6) | +0,4 | +1,8 | -0,2 | -1,3 | -1,4 |
   | Pengeluaran tinggi, ketimpangan tinggi (8) | +0,9 | -0,4 | +1,1 | +0,9 | +1,0 |
   | Ketimpangan lebih rendah (24) | -0,4 | -0,3 | -0,3 | 0,0 | 0,0 |

2. Satu kalimat per klaster yang menerjemahkan profil, disusun dari tanda z-score di atas ±0,5. Contoh: "Kemiskinan
   tinggi, pendidikan rendah: penduduk miskin jauh di atas rata-rata, lama sekolah dan pengeluaran jauh di bawah
   rata-rata."
3. Peta kecil klaster (sama dengan mode klaster di tab Peta) dan daftar anggota.
4. Accordion "Pemilihan jumlah klaster": elbow, silhouette, teks plan 04 bagian 1.3.

Saat slider k ≠ 3, grafik profil tetap jalan dengan nomor klaster, dan kalimat per klaster tetap disusun dari z-score
(tanpa nama).

### 3.3 Peta dan profil provinsi

**Peta.** Aturan 1.6. Legenda kontinu dengan tanda angka nasional (Gini Ratio, penduduk miskin) atau median (indikator
lain).

**Profil provinsi.** Kolom "Posisi di antara 38 provinsi" (plan 02 pola 7) digambar sebagai garis tipis dari nilai
terendah sampai tertinggi, tanda median, dan titik provinsi. Cara membaca di kepala kolom: "Garis: rentang 38
provinsi. Tanda: median. Titik: provinsi ini." Kolom tambahan berisi kata, bukan warna: "di atas median" atau "di
bawah median", dengan arah baik-buruk tertulis untuk indikator yang jelas arahnya (contoh: "penduduk miskin di atas
median (lebih buruk)").

## 4. Uji keterbacaan

Masuk ke T01-013. Uji lima detik dengan dua orang yang tidak membuat dashboard (Anggota B dan Anggota C, atau teman di luar
kelompok):
1. Tampilkan satu grafik selama sekitar lima detik, lalu tutup.
2. Tanyakan: "Apa kesimpulan grafik itu?"
3. Grafik lolos bila jawabannya sesuai judul grafik. Bila tidak, catat salah bacanya dan perbaiki grafik, bukan
   judulnya.

Grafik yang diuji: scatter kuadran, strip plot wilayah, batang koefisien terstandar, profil klaster, posisi di profil
provinsi. Hasil dicatat di `dashboard/tests/bukti/uji-keterbacaan.md`.

## 5. Dampak ke task

| Task | Perubahan | Waktu |
|---|---|---|
| T01-004 | Helper hover standar (aturan 1.4) dan garis acuan berlabel di `R/charts.R` | +20 menit |
| T01-005 | Legenda dengan arah dan tanda nasional atau median | +10 menit |
| T01-006 | Wilayah diurutkan menurut rata-rata; cara membaca strip plot | +5 menit |
| T01-007 | Heatmap menjadi batang korelasi dengan Gini Ratio (heatmap ke accordion); scatter kuadran tanpa warna wilayah | +30 menit |
| T01-008 | Grafik rata-rata wilayah dengan interval kepercayaan; kalimat regresi dalam satuan nyata; batang koefisien terstandar; kalimat korelasi negatif | +45 menit |
| T01-009 | Grafik profil z-score dan kalimat per klaster; elbow dan silhouette ke accordion | +30 menit |
| T01-010 | Kolom posisi dan kata "di atas/di bawah median" | +10 menit |
| T01-013 | Uji keterbacaan | +30 menit |
| T01-015 | Histogram menjadi dot plot | 0 |

Total tambahan sekitar 3 jam. Estimasi tahap 1 menjadi sekitar 23 jam. Jika waktu tidak cukup sampai Jumat, urutan
yang didahulukan: scatter kuadran dan kalimat regresi (keduanya menjawab judul utama), lalu profil klaster, lalu
sisanya. Deploy Jumat tetap jalan dengan bagian yang sudah selesai; sisanya masuk sebelum pembekuan Minggu siang.

## 6. Pertanyaan Terbuka

Tidak ada.

## Log Revisi

- 2 Desember 2026: dibuat.
