# BAB IV ANALISIS DAN PEMBAHASAN

Semua angka pada bab ini dihitung dengan kode analisis yang sama dengan dashboard SIGI (`dashboard/R/analysis.R`) dan dapat diperiksa ulang dengan skrip `tools/report_numbers.R`. Angka ditulis dengan koma desimal.

## 4.1 Deskripsi Data

Data bersih berisi 114 baris (38 provinsi dikali tiga tahun) dan 19 kolom: identitas provinsi dan tahun, sebelas variabel numerik dari BPS, satu kolom status angka PDRB, dan lima variabel turunan. Statistik deskriptif tahun 2026 disajikan pada Tabel 4.1.

Tabel 4.1 Statistik deskriptif 38 provinsi, 2026

| Variabel | Rata-rata | Median | Simpangan baku | Minimum | Maksimum |
|---|---|---|---|---|---|
| Gini ratio total | 0,328 | 0,314 | 0,050 | 0,214 (Kep. Bangka Belitung) | 0,435 (DKI Jakarta) |
| Penduduk miskin (%) | 10,10 | 9,14 | 6,24 | 3,44 (Bali) | 30,41 (Papua Tengah) |
| Pengangguran terbuka (%) | 4,39 | 4,10 | 1,39 | 1,59 (Bali) | 7,02 (Papua) |
| IPM | 74,94 | 75,38 | 5,27 | 55,25 (Papua Pegunungan) | 85,88 (DKI Jakarta) |
| Rata-rata lama sekolah (tahun) | 9,19 | 9,22 | 1,27 | 4,31 (Papua Pegunungan) | 11,76 (DKI Jakarta) |
| Pengeluaran per kapita (ribu Rp) | 12.392 | 12.407 | 2.650 | 6.002 (Papua Pegunungan) | 21.431 (DKI Jakarta) |

Rata-rata Gini ratio provinsi turun dari 0,341 pada 2024 menjadi 0,336 pada 2025 dan 0,328 pada 2026. Gini ratio nasional dari BPS bergerak searah, dari 0,379 ke 0,375 lalu 0,368. Angka nasional selalu lebih tinggi daripada rata-rata provinsi karena dihitung dari seluruh rumah tangga Indonesia sekaligus, sehingga ikut menangkap jarak pengeluaran antarprovinsi, bukan hanya di dalam setiap provinsi.

Menurut penggolongan pada subbab 2.1.2, pada 2026 sebanyak 11 provinsi berada pada ketimpangan rendah (Gini di bawah 0,3) dan 27 provinsi pada ketimpangan sedang (0,3 sampai 0,5). Tidak ada provinsi berketimpangan tinggi pada ketiga tahun. Jumlah provinsi berketimpangan rendah naik dari 6 pada 2024 menjadi 11 pada 2025 dan bertahan pada 2026.

## 4.2 Data Pre-processing

Hasil kedelapan tahap pre-processing disajikan pada Tabel 4.2.

Tabel 4.2 Hasil pre-processing

| Tahap | Temuan dan perlakuan |
|---|---|
| 1-2. Struktur dan tipe data | Semua kolom terbaca sebagai teks; tanda desimal berbeda antartabel dan angka PDRB sementara dan sangat sementara diberi tanda bintang. Diubah ke angka; tanda PDRB disimpan di kolom `status_pdrb` |
| 3. Missing value | 3 nilai kosong Gini perdesaan DKI Jakarta (tidak memiliki daerah perdesaan) dan 38 nilai kosong PDRB 2026 (belum terbit). Tidak diisi |
| 4-5. Duplikasi dan nilai tidak logis | Tidak ada baris ganda atau nilai di luar rentang; setiap tahun berisi tepat 38 provinsi |
| 6. Outlier dan observasi berpengaruh | Outlier 2026: Papua Pegunungan dan Papua Tengah (kemiskinan, lama sekolah, IPM), DKI Jakarta dan DI Yogyakarta (IPM), DKI Jakarta dan Papua Pegunungan (pengeluaran). Berpengaruh menurut Cook's distance: Papua Tengah, Jawa Barat, Kep. Bangka Belitung, Maluku. Tidak dihapus |
| 7-8. Standardisasi dan variabel baru | Z-score untuk k-means; variabel wilayah, Jawa dan luar Jawa, selisih Gini kota-desa, kategori Gini, kategori IPM |

## 4.3 Analisis Data Eksploratif

### 4.3.1 Sebaran dan Urutan Provinsi

Sebaran Gini ratio 38 provinsi tahun 2026 ditunjukkan pada Gambar 4.1, dan urutan lengkapnya pada Lampiran 2. Tiga provinsi paling timpang berada di Jawa: DKI Jakarta (0,435), Jawa Barat (0,413), dan DI Yogyakarta (0,411). Urutan berikutnya diisi Papua Selatan (0,405) dan Papua (0,398). Provinsi paling merata adalah Kepulauan Bangka Belitung (0,214), Kalimantan Utara (0,253), dan Aceh (0,275). Rentang antara provinsi tertinggi dan terendah sekitar dua kali lipat.

![Gambar 4.1 Sebaran Gini ratio 38 provinsi, 2026](../figures/01_sebaran_gini.png)

### 4.3.2 Tren 2024 sampai 2026

Dari 2024 ke 2026, Gini ratio turun di 30 provinsi dan naik di 8 provinsi. Rata-rata per pulau turun di keenam pulau (Gambar 4.2 dan Tabel 4.3), tetapi tidak setiap tahun: rata-rata Maluku-Papua naik dari 0,352 menjadi 0,354 pada 2025 sebelum turun ke 0,342, dan Bali-Nusa Tenggara tetap 0,346 pada 2025. Jawa tetap menjadi pulau dengan rata-rata tertinggi pada ketiga tahun. Persentase penduduk miskin rata-rata provinsi turun setiap tahun di semua pulau (Gambar 4.3), dan secara nasional turun dari 9,03% ke 8,47% lalu 8,07%.

Tabel 4.3 Rata-rata Gini ratio provinsi menurut pulau

| Pulau | 2024 | 2025 | 2026 |
|---|---|---|---|
| Jawa | 0,395 | 0,390 | 0,382 |
| Sulawesi | 0,360 | 0,343 | 0,338 |
| Maluku-Papua | 0,352 | 0,354 | 0,342 |
| Bali-Nusa Tenggara | 0,346 | 0,346 | 0,340 |
| Sumatera | 0,307 | 0,302 | 0,293 |
| Kalimantan | 0,300 | 0,294 | 0,291 |
| Indonesia (BPS) | 0,379 | 0,375 | 0,368 |

![Gambar 4.2 Tren Gini ratio rata-rata provinsi menurut pulau dan nasional](../figures/04_tren_gini.png)

![Gambar 4.3 Tren persentase penduduk miskin menurut pulau dan nasional](../figures/05_tren_penduduk_miskin.png)

### 4.3.3 Ketimpangan Kota dan Desa

Rata-rata Gini perkotaan lebih tinggi daripada perdesaan di lima pulau, dengan selisih terbesar di Jawa (0,382 lawan 0,297) dan Sumatera (0,323 lawan 0,242). Maluku-Papua menunjukkan pola sebaliknya: Gini perdesaan 0,357, jauh di atas perkotaan 0,274 (Gambar 4.4). Pada tingkat provinsi, Gini perdesaan lebih tinggi daripada perkotaan di delapan provinsi pada 2026, yaitu keenam provinsi Papua, Nusa Tenggara Timur, dan Kalimantan Timur. Rata-rata ini hanya memakai provinsi yang memiliki kedua angka, sehingga DKI Jakarta tidak ikut dihitung.

![Gambar 4.4 Rata-rata Gini ratio perkotaan dan perdesaan menurut pulau, 2026](../figures/03_gini_kota_desa.png){w=8}

### 4.3.4 Kesenjangan Antarprovinsi

Tabel 4.4 membandingkan provinsi dengan nilai tertinggi dan terendah untuk enam indikator. Kesenjangan paling lebar terdapat pada persentase penduduk miskin, yaitu 8,8 kali lipat, disusul pengangguran (4,4 kali), pengeluaran per kapita (3,6 kali), dan lama sekolah (2,7 kali). Gini ratio sendiri hanya berbeda 2,0 kali. Papua Pegunungan dan Papua Tengah berada di posisi terbawah pada hampir semua indikator kesejahteraan, sedangkan DKI Jakarta berada di posisi teratas pada pengeluaran, pendidikan, dan IPM sekaligus memiliki Gini tertinggi.

Tabel 4.4 Kesenjangan antarprovinsi, 2026

| Indikator | Tertinggi | Terendah | Rasio |
|---|---|---|---|
| Penduduk miskin (%) | Papua Tengah (30,41) | Bali (3,44) | 8,8 |
| Pengangguran terbuka (%) | Papua (7,02) | Bali (1,59) | 4,4 |
| Pengeluaran per kapita (ribu Rp) | DKI Jakarta (21.431) | Papua Pegunungan (6.002) | 3,6 |
| Rata-rata lama sekolah (tahun) | DKI Jakarta (11,76) | Papua Pegunungan (4,31) | 2,7 |
| Gini ratio | DKI Jakarta (0,435) | Kep. Bangka Belitung (0,214) | 2,0 |
| IPM | DKI Jakarta (85,88) | Papua Pegunungan (55,25) | 1,6 |

### 4.3.5 Kemiskinan Turun, Ketimpangan Naik

Dari Maret 2025 ke Maret 2026, enam provinsi mencatat penurunan persentase penduduk miskin bersamaan dengan kenaikan Gini ratio (Tabel 4.5). Untuk rentang 2024 ke 2026 jumlahnya juga enam, tetapi dengan susunan provinsi yang berbeda; hanya Nusa Tenggara Timur dan Sumatera Barat yang muncul pada kedua rentang. Temuan ini menunjukkan bahwa penurunan kemiskinan tidak otomatis disertai pemerataan pengeluaran.

Tabel 4.5 Provinsi dengan kemiskinan turun dan Gini ratio naik

| Maret 2025 ke Maret 2026 | Perubahan Gini | Perubahan penduduk miskin (poin persen) |
|---|---|---|
| Kalimantan Selatan | +0,014 | -0,21 |
| Papua Barat | +0,010 | -1,98 |
| Nusa Tenggara Timur | +0,004 | -1,08 |
| Jambi | +0,004 | -0,52 |
| Sumatera Barat | +0,003 | -0,08 |
| Sulawesi Utara | +0,001 | -0,39 |

Untuk rentang Maret 2024 ke Maret 2026, keenam provinsi tersebut adalah Papua Barat Daya, DKI Jakarta, Kepulauan Riau, Nusa Tenggara Timur, Sumatera Barat, dan Kalimantan Barat.

### 4.3.6 Korelasi Antarindikator

Korelasi Pearson antara Gini ratio dan setiap indikator pada 2026 lemah dan tidak signifikan pada taraf 5% (Gambar 4.5). Korelasi tertinggi adalah dengan pengeluaran per kapita (r = 0,30; p = 0,07), sedangkan dengan penduduk miskin hanya r = 0,17 (p = 0,31). Artinya, provinsi yang miskin belum tentu timpang (Gambar 4.6). Sebaliknya, indikator kesejahteraan berkorelasi kuat satu sama lain (Lampiran 4): IPM dengan lama sekolah r = 0,89, IPM dengan pengeluaran r = 0,88, dan penduduk miskin dengan pengeluaran r = -0,70. Korelasi tinggi IPM dengan komponennya menjadi alasan IPM tidak dimasukkan ke model regresi.

![Gambar 4.5 Korelasi setiap indikator dengan Gini ratio, 2026](../figures/06_korelasi_dengan_gini.png) ![Gambar 4.6 Penduduk miskin dan Gini ratio, 2026](../figures/07_miskin_dan_gini.png)

## 4.4 Hasil Analisis

### 4.4.1 Perbedaan Gini Ratio Antarpulau (ANOVA)

ANOVA satu arah pada data 2026 menghasilkan F(5; 32) = 4,79 dengan p = 0,002, sehingga H0 ditolak: rata-rata Gini ratio berbeda nyata antarpulau. Kedua asumsi terpenuhi, yaitu residual berdistribusi normal (Shapiro-Wilk p = 0,53) dan varians antarkelompok homogen (Bartlett p = 0,61). Uji Kruskal-Wallis memberi kesimpulan yang sama (p = 0,006). Uji Tukey menemukan dua pasangan yang berbeda: rata-rata Jawa lebih tinggi daripada Sumatera (selisih 0,089; p = 0,002) dan Kalimantan (selisih 0,091; p = 0,010). Pasangan lain tidak berbeda nyata. Rata-rata tertinggi di Jawa (0,382; selang kepercayaan 95% 0,333 sampai 0,430) dan terendah di Kalimantan (0,291) serta Sumatera (0,293) (Gambar 4.7).

![Gambar 4.7 Gini ratio provinsi dan rata-rata menurut pulau, 2026](../figures/09_anova_wilayah.png)

Hasil ini tidak bergantung pada tahun: ANOVA juga signifikan pada 2024 (F = 7,29; p < 0,001) dan 2025 (F = 5,21; p = 0,001).

### 4.4.2 Variabel yang Berhubungan dengan Gini Ratio (Regresi)

Hasil pendugaan model regresi linier berganda tahun 2026 dituliskan pada Persamaan (4.1).

$$ Gini = 0,0551 + 0,00598 Miskin + 0,00507 TPT + 0,00112 RLS + 0,0000145 Pengeluaran || (4.1)

dengan pengeluaran dalam ribu rupiah per tahun. Model signifikan secara simultan (F(4; 33) = 5,22; p = 0,002), sehingga H0 simultan ditolak, dan menjelaskan 39% variasi Gini ratio antarprovinsi (R² = 0,39; R² terkoreksi = 0,31). Hasil uji parsial disajikan pada Tabel 4.6 dan Gambar 4.8.

Tabel 4.6 Koefisien regresi, 2026

| Variabel | Koefisien | p | Koefisien terstandar | VIF |
|---|---|---|---|---|
| Penduduk miskin (%) | 0,00598 | < 0,001 | 0,75 | 2,27 |
| Pengangguran terbuka (%) | 0,00507 | 0,396 | 0,14 | 1,47 |
| Rata-rata lama sekolah (tahun) | 0,00112 | 0,901 | 0,03 | 2,83 |
| Pengeluaran per kapita (ribu Rp) | 0,0000145 | < 0,001 | 0,77 | 2,40 |

Dua variabel berhubungan nyata dan positif. Dengan variabel lain tetap, provinsi yang penduduk miskinnya 1 poin persen lebih tinggi memiliki Gini ratio rata-rata 0,006 lebih tinggi, dan provinsi yang pengeluaran per kapitanya Rp1 juta per tahun lebih tinggi memiliki Gini ratio rata-rata 0,015 lebih tinggi. Pengangguran dan lama sekolah tidak berhubungan nyata. Dengan demikian H0 parsial ditolak untuk penduduk miskin dan pengeluaran per kapita, dan tidak ditolak untuk pengangguran dan lama sekolah. Koefisien terstandar keduanya hampir sama (0,75 dan 0,77), sehingga kekuatan hubungannya sebanding.

Uji asumsi klasik terpenuhi seluruhnya: semua VIF di bawah 3, residual normal (Shapiro-Wilk p = 0,76), varians residual homogen (Breusch-Pagan = 2,49; db = 4; p = 0,65), dan plot residual tidak menunjukkan pola (Lampiran 3). Empat observasi berpengaruh menurut Cook's distance, dengan Papua Tengah paling besar (0,49).

![Gambar 4.8 Koefisien terstandar regresi dan selang kepercayaan 95%, 2026](../figures/10_koefisien_regresi.png)

Kesimpulan ini bertahan pada pemeriksaan ketahanan. Penduduk miskin dan pengeluaran per kapita signifikan (p < 0,01) pada model 2024 (R² = 0,38), 2025 (R² = 0,47), dan 2026, serta tetap signifikan setelah DKI Jakarta dikeluarkan, meskipun R² turun menjadi 0,30; pengangguran dan lama sekolah tidak signifikan pada semua model. Pada model pembanding 2025, logaritma PDRB per kapita tidak berhubungan nyata dengan Gini ratio (p = 0,79).

### 4.4.3 Pengelompokan Provinsi (K-Means)

Kurva elbow (Gambar 4.9) melandai setelah k = 3: jumlah kuadrat dalam klaster turun dari 185,0 (k = 1) ke 133,7 (k = 2) dan 101,5 (k = 3), lalu penurunannya mengecil. Rata-rata silhouette (Gambar 4.10) tertinggi pada k = 2 (0,36) dan berikutnya pada k = 3 (0,29). Pilihan jatuh pada k = 3 karena dua klaster hanya memisahkan enam provinsi berkemiskinan tinggi dari 32 provinsi lain, sehingga provinsi seperti DKI Jakarta dan DI Yogyakarta tercampur dengan provinsi yang ketimpangannya rendah. Tiga klaster memisahkan kedua masalah tersebut.

![Gambar 4.9 Metode elbow](../figures/14_elbow.png) ![Gambar 4.10 Rata-rata silhouette](../figures/15_silhouette.png)

Profil ketiga klaster disajikan pada Tabel 4.7 dan Gambar 4.11.

Tabel 4.7 Profil klaster, 2026

| Klaster | Jumlah | Gini | Penduduk miskin (%) | TPT (%) | Lama sekolah (tahun) | Pengeluaran (ribu Rp) |
|---|---|---|---|---|---|---|
| Banyak warga miskin | 6 | 0,348 | 21,33 | 4,08 | 7,48 | 8.694 |
| Makmur tapi timpang | 8 | 0,372 | 7,44 | 5,90 | 10,32 | 15.074 |
| Lebih merata | 24 | 0,308 | 8,17 | 3,96 | 9,24 | 12.422 |

![Gambar 4.11 Profil klaster dalam z-score (0 = rata-rata 38 provinsi)](../figures/13_profil_klaster.png)

1. **Banyak warga miskin** (6 provinsi): Nusa Tenggara Timur, Papua Barat, Papua Barat Daya, Papua Pegunungan, Papua Selatan, Papua Tengah. Persentase penduduk miskin rata-rata 21,33%, sekitar 1,8 simpangan baku di atas rata-rata provinsi, dengan lama sekolah dan pengeluaran paling rendah.
2. **Makmur tapi timpang** (8 provinsi): Banten, DI Yogyakarta, DKI Jakarta, Jawa Barat, Kalimantan Timur, Kepulauan Riau, Papua, Sulawesi Utara. Gini ratio, pengeluaran, lama sekolah, dan pengangguran tertinggi di antara ketiga klaster, dengan kemiskinan terendah.
3. **Lebih merata** (24 provinsi): provinsi lainnya, dengan Gini ratio dan pengangguran terendah.

Nama klaster berbeda dari progress report ("Tertinggal", "Maju tapi timpang", "Relatif merata") karena dua alasan. Pertama, "tertinggal" merupakan status resmi pemerintah untuk kabupaten, bukan provinsi, sehingga dapat dibaca sebagai penetapan yang tidak dimiliki penelitian ini. Kedua, rata-rata Gini klaster ketiga adalah 0,308, yang menurut penggolongan pada subbab 2.1.2 termasuk ketimpangan sedang; karena itu klaster ini disebut "lebih merata" dibanding dua klaster lain, bukan "relatif merata". Nama yang sama dipakai di dashboard dan poster.

## 4.5 Visualisasi Data R-Shiny

Hasil penelitian disajikan dalam dashboard SIGI (Sebaran Indeks Gini Indonesia) yang dapat dibuka di https://sigi-id.shinyapps.io/indonesia/. Dashboard terdiri atas empat halaman, masing-masing menjawab satu rumusan masalah (Tabel 4.8).

Tabel 4.8 Halaman dashboard SIGI

| Halaman | Rumusan | Isi utama |
|---|---|---|
| Ringkasan | 1 | Peta, urutan, tren 38 provinsi, dan tabel indikator dengan tombol unduh data, dengan pilihan indikator dan tahun serta animasi antartahun |
| Bandingkan | 1 | Posisi sampai tiga provinsi di antara 38 provinsi untuk setiap indikator, rasio tertinggi terhadap terendah, tren, dan Gini kota-desa |
| Pola | 2, 3 | Scatter dua indikator pilihan, sebaran per pulau dengan hasil ANOVA dan selang kepercayaan, koefisien regresi, kemiskinan turun dan Gini naik, kota-desa dan tren per pulau |
| Tipe Provinsi | 4 | Peta tiga klaster, profil, anggota, dan arah kebijakan setiap klaster |

![Gambar 4.12 Halaman Ringkasan](img/overview.png) ![Gambar 4.13 Halaman Bandingkan](img/compare.png)

![Gambar 4.14 Halaman Pola](img/patterns.png) ![Gambar 4.15 Halaman Tipe Provinsi](img/clusters.png)

Beberapa keputusan rancangan memengaruhi cara pembaca menafsirkan hasil. Dashboard dibuka pada angka Indonesia: Gini ratio dan penduduk miskin memakai angka nasional BPS, sedangkan indikator lain memakai rata-rata 38 provinsi yang diberi label "rata-rata provinsi". Judul grafik tidak menyebut bulan; bulan pengukuran disebut sekali di kaki halaman. Provinsi yang dipilih pada satu grafik tersorot di semua halaman, dan klik kedua membatalkan pilihan. Peta mempertahankan bentuk asli Indonesia dengan batas 38 provinsi dari Badan Informasi Geospasial.

Pengujian dilakukan dengan tiga skrip. Uji analisis memastikan angka dashboard sama dengan angka laporan (15 kelompok uji lulus). Uji server merender seluruh keluaran untuk setiap kombinasi masukan yang dapat dicapai pengguna, yaitu 2.798 keluaran tanpa galat. Pemeriksaan peramban memastikan isi grafik, stabilitas gulir, dan tidak adanya teks yang meluap pada lebar layar 1366, 1024, dan 375 piksel.

## 4.6 Pembahasan

Hasil penelitian menegaskan bahwa kemiskinan dan ketimpangan adalah dua dimensi yang berbeda (subbab 2.1.1). Korelasi Gini ratio dengan penduduk miskin hanya 0,17, provinsi dengan Gini tertinggi justru memiliki kemiskinan rendah, dan enam provinsi mencatat kemiskinan turun bersamaan dengan Gini naik. Kesenjangan antarprovinsi juga jauh lebih lebar pada kemiskinan (8,8 kali) daripada pada Gini (2,0 kali). Ketertinggalan antarprovinsi terutama terlihat di Papua dan Nusa Tenggara Timur, sedangkan ketimpangan di dalam provinsi paling tinggi di provinsi yang maju.

Ketimpangan tertinggi di Jawa dan di DKI Jakarta sejalan dengan temuan Adryawning dan Widiyanto (2025) bahwa ketimpangan wilayah berhubungan dengan tingkat perkembangan wilayah. Pola provinsi maju yang lebih timpang juga dapat ditafsirkan dengan kerangka Kuznets (1955): wilayah dengan sektor modern yang besar memiliki pengeluaran yang lebih beragam antara pekerja berupah tinggi dan rendah. Muryani dkk. (2021) menemukan dukungan bagi hipotesis Kuznets pada data provinsi Indonesia. Namun, dengan tiga tahun data, penelitian ini tidak menguji hipotesis tersebut; tafsiran ini perlu diuji dengan periode yang lebih panjang.

Hasil regresi sebagian sejalan dengan penelitian terdahulu. Hubungan positif kemiskinan dengan Gini sesuai dengan Ashari dkk. (2024), dan Yulianingdyah (2022) juga menemukan kemiskinan sebagai penjelas yang signifikan, dan pengangguran yang tidak signifikan sesuai dengan Ashari dkk. (2024). Lama sekolah yang tidak signifikan sejalan dengan Asykurunnizza dkk. (2025), tetapi berbeda dengan Ashari dkk. (2024) yang menemukan pengaruh negatif pendidikan. Perbedaan ini dapat berasal dari rancangan data: penelitian ini memakai data satu tahun, sedangkan Ashari dkk. (2024) memakai panel 2019-2023. Hal yang khas dari penelitian ini adalah penduduk miskin dan pengeluaran per kapita sama-sama positif, padahal keduanya berkorelasi negatif (r = -0,70). Artinya, pada tingkat pengeluaran yang sama, provinsi dengan lebih banyak penduduk miskin lebih timpang, dan pada tingkat kemiskinan yang sama, provinsi dengan pengeluaran rata-rata lebih tinggi juga lebih timpang. Hal ini konsisten dengan dugaan bahwa ketimpangan tinggi muncul ketika bagian bawah distribusi tertinggal atau bagian atas menjauh.

Perbandingan kota dan desa sejalan dengan pola nasional bahwa kota lebih timpang (BPS, 2026a) di lima pulau. Maluku-Papua menjadi pengecualian, dan seluruh enam provinsi Papua memiliki Gini perdesaan yang lebih tinggi daripada perkotaan. Temuan ini mendukung Juniati dkk. (2022) bahwa ketimpangan di kota dan di desa memiliki penjelas yang berbeda, dan menunjukkan bahwa kebijakan pemerataan di Papua tidak cukup berfokus pada kota.

Hasil pengelompokan konsisten dengan Dewati dkk. (2025), yang menempatkan Papua dan Nusa Tenggara Timur pada klaster termiskin, dan Sinaga dan Sipayung (2025), yang menempatkan klaster tertinggal mayoritas di Indonesia timur. Perbedaannya, penelitian ini memasukkan Gini ratio dan pengeluaran per kapita ke dalam pengelompokan, sehingga muncul kelompok kedua, Makmur tapi timpang, yang memisahkan provinsi dengan ketimpangan tinggi dari provinsi dengan kemiskinan tinggi. Pemisahan ini yang membuat arah kebijakan dapat dibedakan menurut tipe provinsi.
