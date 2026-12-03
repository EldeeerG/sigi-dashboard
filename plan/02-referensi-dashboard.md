# 02: Revisi plan dashboard dari referensi dashboard terkenal

Lanjutan dari `01-dashboard.md`. Bagian 01 yang digantikan disebut di tiap keputusan; bagian lain tetap berlaku.

## 1. Dashboard yang diamati (2 Desember 2026)

Dipilih yang isinya dekat dengan project ini: indikator ketimpangan atau indikator per wilayah, untuk publik.

| Dashboard | Kenapa relevan | Yang diamati |
|---|---|---|
| Our World in Data, grapher Gini coefficient (ourworldindata.org/grapher/gini-coefficient-wb) | Indikator yang sama (Gini), standar visualisasi data publik | Satu indikator per halaman; judul lalu satu kalimat definisi di bawahnya; tombol Table, Map, Line, Bar untuk indikator yang sama; peta satu palet oranye sekuensial dengan "No data" diarsir; daftar negara di samping peta, terurut menurut nilai, nilai tertulis; slider tahun di bawah peta; sumber dan catatan tepat di bawah grafik; bagian "What you should know about this indicator" |
| World Bank, Atlas of SDGs 2023, Goal 10 (datatopics.worldbank.org/sdgatlas) | SDG 10 dan Gini, topik yang sama | Narasi bergulir: kalimat temuan lalu grafiknya; judul grafik berupa kalimat ("Inequalities around the world vary greatly"); sebaran Gini per wilayah sebagai titik per negara (beeswarm), bukan boxplot; pilihan "highlight country" di header yang menyorot negara itu di semua grafik |
| ScotPHO Profiles Tool, Public Health Scotland (scotland.shinyapps.io/ScotPHO_profiles_tool) | Aplikasi R Shiny pemerintah untuk indikator per wilayah, kode terbuka | Tab Summary berupa tabel: indikator, satuan dan periode, nilai, sparkline tren; tab Trends, Rank, Deprivation; tab "About this profile" untuk metadata; Download data di navbar; tampilan Bootstrap biasa tanpa hiasan |
| Dashboard SDGs Indonesia 4.0, Bappenas (sdgs.bappenas.go.id/dashboard/capaian-provinsi) | Data BPS, unit provinsi dan kabupaten di Indonesia | Pilih provinsi, lalu tren semua wilayah sebagai garis abu-abu dengan wilayah terpilih berwarna dan diberi label langsung, ditambah label wilayah tertinggi dan terendah; ranking batang abu-abu dengan wilayah terpilih berwarna dan nilai tertulis di ujung batang; baris metadata indikator: satuan, arah perbaikan ("Menurun"), sumber |

Yang tidak diambil: kartu angka berwarna dan logo berjajar di Bappenas, banner foto di beranda ScotPHO, animasi gulir World Bank. Ketiganya hiasan dan bertentangan dengan batasan 2 di plan 01.

### 1.1 Kekurangan yang terlihat dan cara menghindarinya

Keempat dashboard punya kekurangan, jadi yang diambil hanya pola yang lolos saat dicocokkan dengan data project ini
(38 provinsi, 3 tahun, 9 indikator). Kekurangan di bawah ini dilihat langsung saat pengamatan, bukan dugaan.

| Dashboard | Kekurangan | Akibat untuk project ini |
|---|---|---|
| ScotPHO | Membuka app pertama kali butuh sekitar 30 detik (cold start shinyapps.io). Tab Rank kosong dan memunculkan popup "Select areas to rank" sampai pengguna mengganti jenis wilayah; grafik tidak tampil dengan pilihan bawaan | Semua tab harus langsung berisi dengan pilihan bawaan, tanpa langkah persiapan. Analisis dihitung sekali saat start, bukan per klik. Saat demo, link dibuka beberapa menit sebelum giliran supaya cold start tidak terjadi di depan dosen |
| Bappenas | Popup "Dukung Integritas Kami" menutup halaman saat dibuka. Di grafik tren, garis abu-abu di tengah bertumpuk dan tidak bisa dibedakan satu per satu. Sidebar 17 ikon SDG dan deretan logo memakan ruang | Tanpa popup apa pun. Tren 38 garis hanya bermakna untuk sorotan dan dua ekstrem; garis lain cukup lewat hover. Jika sorotan kosong, grafik tren menampilkan rata-rata per wilayah sebagai bawaan, bukan 38 garis tanpa fokus |
| World Bank Atlas | Format cerita bergulir: angka tertentu sulit dicari ulang, konten muncul memudar sehingga halaman tampak kosong beberapa detik. Beeswarm diwarnai per wilayah dengan legenda terpisah | Tidak memakai format bergulir; tiap grafik berdiri sendiri di tab yang jelas. Strip plot wilayah memakai sumbu kategori (nama wilayah di sumbu), bukan warna dan legenda |
| Our World in Data | Peta memakai kelas warna dengan batas yang tidak sama lebar; satu halaman hanya satu indikator, hubungan antarindikator tidak terlihat; daftar negara panjang sehingga perlu digulir | Peta memakai skala kontinu dengan batas legenda di nilai min dan maks data, bukan kelas tidak rata. Hubungan antarindikator tetap dijawab di tab Eksplorasi (korelasi, scatter). Daftar 38 provinsi masih muat di samping peta |

Catatan untuk data yang hanya 3 tahun: sparkline dan garis tren dari 3 titik mudah dibaca berlebihan. Label tren
menyebut "3 titik waktu, 2024-2026", dan kalimat otomatis tidak memakai kata "tren meningkat" atau "tren
menurun", cukup "naik/turun dari 2024 ke 2026".

## 2. Pola yang dipakai

1. **Satu provinsi sorotan di semua grafik** (World Bank, Bappenas). Pilihan "Sorot provinsi" di navbar. Provinsi itu
   tampil dengan warna aksen di ranking, sebaran wilayah, scatter, tren, dan peta; provinsi lain abu-abu. Ini
   menggantikan kebutuhan legenda warna di banyak grafik dan menjawab pertanyaan pengunjung yang paling umum
   ("provinsi saya di mana?"). Satu warna aksen per layar (plan 01 bagian 3.4) dipakai untuk sorotan ini.
2. **Judul kalimat temuan, lalu satu baris metadata** (OWID, World Bank, Bappenas). Di bawah judul tiap grafik: satuan,
   arah ("makin tinggi makin timpang"), periode, sumber. Sumber tidak hanya di tab Data dan Metode.
3. **Label langsung, bukan legenda** (Bappenas). Garis tren diberi nama di ujungnya; batang ranking diberi nilai di
   ujungnya. Legenda hanya untuk peta dan klaster.
4. **Peta berdampingan dengan daftar terurut** (OWID). Di tab Peta, di samping peta ada ranking 38 provinsi untuk
   variabel dan tahun yang sama. Pengguna HP yang sulit mengetuk provinsi kecil tetap bisa membaca nilainya.
5. **Sebaran wilayah sebagai titik per provinsi** (World Bank). Strip plot atau beeswarm per wilayah dengan titik
   rata-rata, karena tiap wilayah hanya berisi 3 sampai 10 provinsi; boxplot dari 3 titik (Bali-Nusa Tenggara)
   menyesatkan.
6. **Tren: semua provinsi abu-abu, sorotan berwarna, tertinggi dan terendah berlabel** (Bappenas), dipakai saat ada
   provinsi sorotan. Tanpa sorotan, bawaannya garis rata-rata per wilayah (lihat 1.1).
7. **Profil sebagai tabel indikator dengan sparkline** (ScotPHO). Kolom: indikator, satuan, nilai 2026, posisi di
   antara 38 provinsi (titik pada garis min-maks, dengan median), peringkat, tren 2024-2026 kecil.
8. **Penjelasan indikator dekat grafiknya** (OWID "What you should know"). Penjelasan singkat Gini dan cara membacanya
   diletakkan di tab Peta dan Ringkasan, dalam accordion; glosarium lengkap tetap di Data dan Metode.

## 3. Bagian plan 01 yang digantikan

| Plan 01 | Diganti oleh |
|---|---|
| 3.1, tab Peta: "Choropleth 38 provinsi" | Choropleth ditambah daftar ranking terurut di sampingnya (pola 4) |
| 3.1, tab Eksplorasi: boxplot sebaran per wilayah | Strip plot titik per provinsi (pola 5) |
| 3.1, tab Eksplorasi: tren garis rata-rata per wilayah | Tetap bawaan saat tidak ada sorotan; dengan sorotan menjadi semua provinsi abu-abu dan sorotan berwarna (pola 6) |
| 3.1, tab Profil Provinsi: "tabel indikator 2026 ... Satu tabel" | Tabel dengan kolom posisi min-maks dan sparkline (pola 7) |
| 3.4, "Satu warna aksen per layar, dipakai untuk satu hal: menandai provinsi terpilih atau garis nasional" | Aksen khusus untuk provinsi sorotan; garis nasional memakai abu-abu gelap putus-putus |

Tambahan baru: pilihan "Sorot provinsi" global (pola 1) dan baris metadata di bawah judul grafik (pola 2).

## 4. Dampak ke task

- T01-004: tambah input "Sorot provinsi" di navbar dan helper `chart_caption()` untuk baris metadata. Estimasi
  menjadi 2 jam.
- T01-005: tambah ranking di samping peta. Sorotan dari navbar ikut diberi garis tepi tebal di peta.
- T01-006: ganti boxplot menjadi strip plot; ganti tren menjadi pola 6.
- T01-007: sorotan di scatter.
- T01-010: tabel pola 7. Pilihan provinsi di tab ini sama dengan "Sorot provinsi" di navbar, bukan input terpisah.
- Total estimasi naik sekitar 1 jam.

## 5. Pertanyaan Terbuka

Tidak ada tambahan; pertanyaan di plan 01 bagian 6 tetap berlaku.

## Log Revisi

- 2 Desember 2026: dibuat.
- 2 Desember 2026 (hasil review user): tambah bagian 1.1 kekurangan tiap dashboard rujukan; pola 6 dan tabel bagian 3
  disesuaikan supaya tren tanpa sorotan tetap rata-rata per wilayah.
- 2 Desember 2026: "Maret 2024-2026" di bagian 1.1 menjadi "2024-2026" (TPT diukur Februari, IPM tahunan).
