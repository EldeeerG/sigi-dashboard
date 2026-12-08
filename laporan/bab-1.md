# BAB I PENDAHULUAN

## 1.1 Latar Belakang

Setiap Maret, Badan Pusat Statistik merilis dua angka yang sering dikutip bersama di ruang berita: persentase penduduk miskin dan Gini ratio. Keduanya dibaca sebagai kabar tentang kesejahteraan, padahal keduanya menjawab pertanyaan yang berbeda. Angka kemiskinan menghitung berapa banyak orang yang berada di bawah garis kemampuan memenuhi kebutuhan dasar. Gini ratio mengukur seberapa merata pengeluaran dibagi di antara seluruh rumah tangga, termasuk yang jauh di atas garis tersebut. Sebuah daerah bisa mencatat penurunan kemiskinan yang menggembirakan pada tahun yang sama ketika distribusi pengeluarannya justru makin timpang. Karena itu, membaca satu angka saja selalu berisiko menyimpulkan terlalu cepat.

Pada Maret 2026, BPS mencatat Gini ratio pengeluaran nasional sebesar 0,368, turun dari 0,375 pada Maret 2025 (Badan Pusat Statistik [BPS], 2026a). Angka ini memang sedikit lebih tinggi daripada September 2025 (0,363) (BPS, 2026b), tetapi penelitian ini selalu membandingkan Maret dengan Maret karena seluruh data provinsi yang dipakai berasal dari Susenas Maret. Selama bertahun-tahun narasi pembangunan Indonesia bertumpu pada penurunan kemiskinan sebagai ukuran keberhasilan. Gini ratio mengingatkan bahwa keberhasilan itu belum tentu sampai pada persoalan pembagian. Persoalan pembagian inilah yang menjadi inti Tujuan Pembangunan Berkelanjutan atau SDG 10, Berkurangnya Kesenjangan, yang menargetkan bukan hanya pengurangan kemiskinan absolut tetapi juga penyempitan jurang antarkelompok dan antarwilayah.

Jurang antarwilayah di Indonesia sulit diabaikan. Hidup di DKI Jakarta dan di Papua Pegunungan berarti berhadapan dengan harga barang, akses pendidikan, dan peluang kerja yang sangat berbeda, sedangkan angka nasional meratakan semua perbedaan itu menjadi satu nilai. Dengan 38 provinsi sebagai unit analisis, penelitian ini dapat memperlihatkan provinsi yang tertinggal pada banyak indikator sekaligus dan provinsi yang tampak maju tetapi menyimpan ketimpangan di dalamnya. Periode analisis dimulai Maret 2024, karena sebelumnya data Papua dan Papua Barat masih memakai batas wilayah sebelum pemekaran; tiga titik waktu menghasilkan 114 observasi, cukup untuk melihat pola dan arah perubahan tetapi belum untuk proyeksi jangka panjang.

Ketimpangan diukur dengan Gini ratio pengeluaran dari Survei Sosial Ekonomi Nasional (Susenas) Maret, karena angkanya tersedia resmi untuk seluruh provinsi setiap tahun dengan definisi yang konsisten, sesuatu yang tidak dimiliki data pendapatan atau kekayaan tingkat provinsi. Konsekuensinya, penelitian ini berbicara tentang ketimpangan pengeluaran, bukan pendapatan atau kekayaan.

Gambaran awal data 2026 menunjukkan bahwa provinsi dengan Gini tertinggi, DKI Jakarta (0,435), bukan provinsi termiskin. Kesenjangan antarprovinsi juga jauh lebih lebar pada persentase penduduk miskin daripada pada Gini ratio, sehingga ketertinggalan antarprovinsi dan ketimpangan di dalam provinsi perlu dibaca sebagai dua persoalan yang berbeda.

Karena itu, penelitian ini tidak hanya mendeskripsikan ketimpangan, tetapi juga menguji perbedaannya antarpulau, mencari variabel sosial-ekonomi yang berkaitan dengannya, dan mengelompokkan provinsi agar arah kebijakan dapat dibedakan menurut tipe provinsi. Hasilnya disajikan pula melalui dashboard interaktif berbasis R Shiny agar pembaca dapat menelusuri dan membandingkan provinsi sendiri.

## 1.2 Rumusan Masalah

Berdasarkan latar belakang di atas, rumusan masalah penelitian ini adalah sebagai berikut.

1. Gambaran ketimpangan pengeluaran antarprovinsi di Indonesia pada periode 2024-2026 belum diketahui secara utuh, mencakup provinsi yang paling timpang, arah tren tiga tahun, perbedaan ketimpangan kota dan desa, serta lebar kesenjangan antarprovinsi pada indikator kemiskinan, pendidikan, dan pengeluaran.
2. Perbedaan Gini ratio yang tampak antarkelompok pulau belum diuji, sehingga belum diketahui apakah ketimpangan berbeda nyata di antara enam kelompok pulau.
3. Keterkaitan Gini ratio provinsi dengan persentase penduduk miskin, tingkat pengangguran terbuka, rata-rata lama sekolah, dan pengeluaran per kapita belum diketahui arah dan kekuatannya.
4. Pengelompokan 38 provinsi menurut ketimpangan, kemiskinan, pengangguran, pendidikan, dan pengeluaran belum tersedia sebagai dasar pembedaan arah kebijakan.

## 1.3 Tujuan Penelitian

Tujuan penelitian ini berpasangan dengan rumusan masalah sebagai berikut.

1. Mendeskripsikan ketimpangan pengeluaran antarprovinsi pada periode 2024-2026, meliputi sebaran nilai, urutan provinsi, tren, perbandingan kota dan desa, serta kesenjangan antarprovinsi.
2. Menguji perbedaan rata-rata Gini ratio antarkelompok pulau dengan analisis varians satu arah dan uji lanjut Tukey.
3. Mengidentifikasi variabel yang berhubungan dengan Gini ratio melalui korelasi dan regresi linier berganda beserta pemeriksaan asumsinya.
4. Mengelompokkan provinsi dengan k-means setelah kelima variabel distandardisasi, lalu menafsirkan profil setiap klaster.

## 1.4 Batasan Penelitian

Agar kesimpulan tidak dibaca melebihi daya dukungnya, penelitian ini menetapkan batasan berikut.

1. Unit analisis adalah provinsi, sehingga hasil menggambarkan pola tingkat provinsi dan tidak dapat diperlakukan sebagai gambaran individu maupun kabupaten dan kota.
2. Periode analisis terbatas pada tiga titik waktu, yaitu Maret 2024, 2025, dan 2026, sehingga pembahasan tren bersifat awal dan bukan proyeksi.
3. Ketimpangan yang dimaksud adalah Gini ratio pengeluaran versi BPS, bukan ketimpangan pendapatan maupun kekayaan.
4. Regresi menunjukkan keterkaitan statistik antarvariabel pada 38 provinsi, bukan hubungan sebab-akibat.
5. Indeks Pembangunan Manusia tidak dimasukkan sebagai variabel bebas karena dihitung dari komponen yang tumpang tindih dengan rata-rata lama sekolah dan pengeluaran per kapita.
6. PDRB per kapita hanya tersedia sampai 2025 karena angka 2026 belum terbit, sehingga variabel ini masuk melalui model pembanding tahun 2025.
7. Observasi ekstrem, seperti DKI Jakarta dan beberapa provinsi di Papua, tidak dihapus karena mencerminkan kondisi nyata, bukan kesalahan pengukuran; pengaruhnya diperiksa dengan uji ketahanan.

## 1.5 Hipotesis Penelitian

Hipotesis diajukan untuk dua analisis inferensial dan diuji pada taraf nyata 5%.

1. Perbedaan Gini ratio antarkelompok pulau (ANOVA satu arah):
   - H0: rata-rata Gini ratio provinsi sama di keenam kelompok pulau;
   - H1: paling sedikit satu kelompok pulau memiliki rata-rata Gini ratio yang berbeda.
2. Hubungan variabel bebas dengan Gini ratio (regresi linier berganda):
   - secara simultan, H0: keempat koefisien regresi sama dengan nol, dan H1: paling sedikit satu koefisien tidak sama dengan nol;
   - secara parsial untuk setiap variabel bebas (penduduk miskin, pengangguran terbuka, rata-rata lama sekolah, pengeluaran per kapita), H0: koefisiennya sama dengan nol, dan H1: koefisiennya tidak sama dengan nol.

## 1.6 Manfaat Penelitian

Penelitian ini diharapkan bermanfaat bagi pihak-pihak berikut.

1. Bagi pemerintah daerah dan Bappeda, hasil analisis memberi gambaran posisi provinsi dibanding provinsi lain dan wilayahnya sendiri, sehingga perencanaan dapat berpijak pada perbandingan yang konkret.
2. Bagi pembuat kebijakan di tingkat nasional, pengelompokan provinsi membantu membedakan daerah yang membutuhkan prioritas pengentasan kemiskinan dari daerah yang membutuhkan prioritas pemerataan pengeluaran.
3. Bagi masyarakat dan peneliti, dashboard SIGI menyediakan cara menelusuri data ketimpangan per provinsi tanpa harus membaca tabel BPS satu per satu.
4. Bagi pengembangan ilmu, dataset dan kode R yang disertakan dapat dipakai sebagai titik tolak untuk menganalisis periode lain atau menambahkan variabel yang belum tersedia saat penelitian ini dilakukan.
