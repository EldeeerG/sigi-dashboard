# BAB III METODOLOGI

## 3.1 Sumber Data

Penelitian ini memakai data sekunder yang seluruhnya diterbitkan Badan Pusat Statistik (BPS), sehingga tidak ada kuesioner maupun penarikan sampel oleh peneliti. Populasi adalah seluruh 38 provinsi dan seluruhnya dipakai, sehingga populasi sama dengan sampel; penarikan sampel terjadi di pihak BPS melalui survei rumah tangga Susenas dan Sakernas. Dengan tiga titik waktu terdapat 114 observasi provinsi-tahun. Karena seluruh provinsi dipakai, uji statistik dibaca sebagai uji terhadap pola data pada tahun yang bersangkutan dan tidak diperluas ke unit di luar 38 provinsi. Variabel dan sumbernya disajikan pada Tabel 3.1.

Tabel 3.1 Variabel dan sumber data

| Variabel | Satuan | Sumber BPS | Peran |
|---|---|---|---|
| Gini ratio total (Y) | indeks 0-1 | Susenas Maret 2024-2026 | Variabel terikat |
| Persentase penduduk miskin (X1) | persen | Susenas Maret 2024-2026 | Variabel bebas |
| Tingkat pengangguran terbuka (X2) | persen | Sakernas Februari 2024-2026 | Variabel bebas |
| Rata-rata lama sekolah (X3) | tahun | Berita Resmi Statistik IPM 2024-2026 | Variabel bebas |
| Pengeluaran per kapita disesuaikan (X4) | ribu rupiah per tahun | Berita Resmi Statistik IPM 2024-2026 | Variabel bebas |
| Gini ratio perkotaan dan perdesaan | indeks 0-1 | Susenas Maret 2024-2026 | Eksplorasi kota dan desa |
| IPM, umur harapan hidup, harapan lama sekolah | indeks, tahun | Berita Resmi Statistik IPM 2024-2026 | Eksplorasi dan kesenjangan |
| PDRB per kapita atas dasar harga berlaku | ribu rupiah | Tabel PDRB per kapita 2024-2025 | Model pembanding 2025 |
| Gini ratio dan penduduk miskin nasional | indeks, persen | Berita Resmi Statistik Maret 2024-2026 | Pembanding nasional |
| Wilayah (enam kelompok pulau) | kategori | Dibentuk peneliti | Faktor ANOVA |

Periode dimulai pada 2024 karena sebelumnya data Papua dan Papua Barat masih disajikan menurut wilayah sebelum pemekaran. Bulan pengukuran sama setiap tahun, sehingga perbandingan antartahun membandingkan bulan yang sama. Batas wilayah untuk peta diambil dari Badan Informasi Geospasial (batas administrasi skala 1:50.000 edisi 2024, digabung ke tingkat provinsi). IPM tidak dimasukkan ke model regresi karena dihitung dari rata-rata lama sekolah dan pengeluaran per kapita.

## 3.2 Metode Data Pre-processing

Data mentah dari tabel BPS digabung menurut provinsi dan tahun menjadi satu tabel 114 baris, lalu dibersihkan dalam delapan tahap di R: (1) pemeriksaan struktur dan tipe data; (2) koreksi tipe data, termasuk penyeragaman tanda desimal dan pemindahan tanda angka sementara PDRB ke kolom tersendiri; (3) penelusuran missing value dan penyebabnya; (4) pemeriksaan duplikasi, dengan syarat setiap tahun berisi tepat 38 provinsi; (5) pemeriksaan nilai tidak logis, yaitu Gini antara 0 dan 1, persentase antara 0 dan 100, dan rata-rata lama sekolah tidak melebihi harapan lama sekolah; (6) deteksi outlier dengan boxplot berbatas 1,5 kali jangkauan antarkuartil dan observasi berpengaruh dengan Cook's distance berbatas 4/n; (7) standardisasi z-score khusus untuk pengelompokan; dan (8) pembentukan variabel baru, yaitu kelompok wilayah, Jawa dan luar Jawa, selisih Gini kota-desa, kategori Gini, dan kategori IPM. Observasi ekstrem tidak dihapus karena mencerminkan kondisi nyata; pengaruhnya diperiksa dengan uji ketahanan. Temuan setiap tahap disajikan pada subbab 4.2.

## 3.3 Metode Analisis Data

Analisis dijalankan dengan R (R Core Team, 2026) pada taraf nyata 5%. Setiap metode menjawab satu rumusan masalah.

1. **Analisis data eksploratif** (rumusan 1): statistik deskriptif, urutan provinsi, tren nasional dan rata-rata per pulau, perbandingan Gini kota dan desa per pulau (hanya provinsi yang memiliki kedua angka), rasio nilai tertinggi terhadap terendah untuk enam indikator, provinsi yang kemiskinannya turun tetapi Gini-nya naik, dan korelasi Pearson.
2. **ANOVA satu arah** (rumusan 2): faktor enam kelompok pulau dan respons Gini ratio 2026, dengan uji Shapiro-Wilk untuk normalitas residual, uji Bartlett untuk homogenitas varians, dan uji Tukey HSD bila H0 ditolak. ANOVA diulang untuk 2024 dan 2025, dan uji Kruskal-Wallis dipakai sebagai pembanding nonparametrik.
3. **Regresi linier berganda** (rumusan 3): model pada Persamaan (3.1) untuk data 2026, diuji dengan uji F dan uji t, dengan koefisien terstandar untuk membandingkan kekuatan hubungan. Uji asumsi klasik meliputi VIF (batas 5), Shapiro-Wilk, Breusch-Pagan versi studentized (n kali R² regresi kuadrat residual terhadap variabel bebas, berdistribusi khi-kuadrat dengan derajat bebas 4), dan Cook's distance (batas 4/n). Ketahanan diperiksa dengan model yang sama untuk 2024 dan 2025, model 2026 tanpa DKI Jakarta, dan model 2025 yang mengganti pengeluaran per kapita dengan logaritma PDRB per kapita.
4. **K-means** (rumusan 4): lima variabel 2026 (Gini ratio, penduduk miskin, TPT, rata-rata lama sekolah, pengeluaran per kapita) distandarkan dengan z-score; k dipilih dengan metode elbow untuk k = 1 sampai 8 dan diperiksa dengan rata-rata silhouette untuk k = 2 sampai 6; algoritme dijalankan dengan `set.seed(123)` dan 25 titik awal. Klaster dinamai dari rata-rata nilai asli kelima variabelnya.

$$ Gini = β0 + β1 Miskin + β2 TPT + β3 RLS + β4 Pengeluaran + ε || (3.1)

dengan Miskin persentase penduduk miskin, TPT tingkat pengangguran terbuka, RLS rata-rata lama sekolah, dan Pengeluaran pengeluaran per kapita disesuaikan.

## 3.4 Metode Visualisasi Data

Jenis grafik dipilih menurut pertanyaan yang dijawab (Tabel 3.2). Gambar statis untuk laporan dan poster dibuat dengan ggplot2 (Wickham, 2016).

Tabel 3.2 Jenis visualisasi menurut pertanyaan

| Pertanyaan | Visualisasi |
|---|---|
| Di mana ketimpangan tinggi | Peta choropleth, diagram batang urut |
| Bagaimana perubahannya | Grafik garis per provinsi, per pulau, dan nasional; bump chart |
| Seberapa lebar kesenjangan | Dot plot 38 provinsi per indikator dengan rasio tertinggi terhadap terendah |
| Kota dan desa | Dumbbell chart per pulau dan per provinsi |
| Perbedaan antarpulau | Titik per provinsi dengan rata-rata dan selang kepercayaan 95% |
| Hubungan antarindikator | Scatter plot dengan garis tren, matriks korelasi, koefisien terstandar |
| Tipe provinsi | Peta klaster dan profil klaster |

Dashboard interaktif bernama SIGI (Sebaran Indeks Gini Indonesia) dibangun dengan R Shiny (Chang dkk., 2026), memakai bslib untuk tata letak (Sievert dkk., 2026), echarts4r untuk grafik dan peta (Coene, 2026), dan reactable untuk tabel (Lin, 2025). Prinsip penyusunannya: empat halaman yang masing-masing menjawab satu rumusan masalah; dashboard menyajikan hasil, bukan metode, dengan statistik uji di tooltip; setiap grafik dapat diklik untuk memilih provinsi dan pilihan itu berlaku di semua halaman; satu warna khusus untuk provinsi pilihan; angka dalam format Indonesia; dan analisis dihitung sekali di awal dengan grafik disimpan di cache. Dashboard diuji dengan uji angka analisis, uji render seluruh kombinasi masukan, dan pemeriksaan tampilan pada lebar layar 1366, 1024, dan 375 piksel, lalu dipublikasikan di shinyapps.io.

## 3.5 Diagram Alir Penelitian

Urutan pelaksanaan penelitian digambarkan pada Gambar 3.1. Ketiga analisis inferensial berjalan sejajar setelah analisis eksploratif, dan hasilnya ditafsirkan bersama sebelum disajikan di dashboard.

![Gambar 3.1 Diagram alir penelitian](../figures/18_diagram_alir.png){w=9}
