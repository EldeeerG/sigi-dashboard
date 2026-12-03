# 03: Naskah teks dashboard

Lanjutan dari `01-dashboard.md` dan `02-referensi-dashboard.md`. Plan ini menetapkan bahasa, istilah, dan seluruh teks
dashboard sebelum kode ditulis, supaya teks tidak dikarang di tengah pengerjaan task. Plan 01 bagian 3.4 butir
"Teks antarmuka bahasa Indonesia" diperluas oleh plan ini; bagian lain tidak diganti.

Angka contoh di plan ini dihitung ulang dari `data_bersih.csv` pada 2 Desember 2026, tidak disalin dari progress
report. Di app, setiap angka diisi oleh fungsi di `R/analysis.R`; tidak ada angka yang diketik di teks.

## 1. Pembaca

Dua pembaca, dengan urutan prioritas:

1. **Dosen penguji** saat demo dan saat membuka link sendiri. Menilai ketepatan statistik dan istilah. Teks harus
   tahan diperiksa: istilah resmi BPS, periode data tepat, pelaporan uji lengkap, tidak ada klaim sebab-akibat.
2. **Pengunjung dari QR poster**, biasanya lewat HP, bukan statistikawan. Harus mendapat jawaban di layar pertama
   tanpa perlu tahu arti p-value.

Konsekuensinya: kalimat temuan ditulis dalam bahasa umum, angka uji ditaruh sesudahnya dalam kurung atau di tabel.
Pembaca umum bisa berhenti di kalimat; dosen bisa memeriksa angkanya.

## 2. Gaya bahasa

- Bahasa Indonesia baku (EYD V dan KBBI), ragam laporan statistik. Tidak memakai "kita", "kami", "Anda", atau sapaan.
  Tombol dan petunjuk memakai kata kerja perintah singkat ("Pilih provinsi", "Unduh CSV").
- Satu kalimat, satu klaim. Kalimat temuan diawali subjeknya (provinsi, wilayah, indikator), lalu angka.
- Judul grafik adalah temuan yang bisa dibuktikan dari grafik itu, ditulis sebagai kalimat tanpa titik.
  Subjudul menjelaskan apa yang digambar. Keterangan di bawah grafik: satuan, periode, sumber.
- Kata hubungan, bukan sebab: "berhubungan", "sejalan dengan", "lebih tinggi di". Tidak memakai "memengaruhi",
  "menyebabkan", "dampak", "mendorong" untuk hasil korelasi dan regresi.
- Kata "signifikan" hanya untuk hasil uji, selalu dengan tarafnya ("signifikan pada taraf 5%"). Tidak dipakai
  sebagai kata penguat biasa.
- Huruf kapital hanya untuk awal kalimat, nama diri, dan singkatan resmi. Judul dan label tab memakai kapital di
  awal saja ("Profil provinsi", bukan "Profil Provinsi"), kecuali nama diri.
- Tanpa tanda seru, emoji, tanda pisah panjang, dan tanda kutip lengkung.

Pola yang dilarang (padanan Indonesia dari skill `humanizer`):

| Pola | Contoh yang dilarang | Ganti dengan |
|---|---|---|
| Kontras buatan | "Ketimpangan bukan sekadar angka, melainkan cerminan..." | Klaimnya langsung |
| Penguat kosong | sangat penting, krusial, signifikan (tanpa uji), menarik untuk dicermati, perlu digarisbawahi | Hapus, atau ganti dengan angka |
| Pembuka berpanggung | "Mari kita lihat...", "Berikut adalah...", "Selamat datang di dashboard..." | Langsung isi |
| Kata menggelembung | memainkan peran penting, menjadi cerminan, menyoroti, komprehensif, holistik, lanskap | "adalah", "ada", "lebih tinggi" |
| Penutup ulangan | "Hal ini menunjukkan pentingnya..." setelah grafik yang sudah jelas | Hapus |
| Tiga serangkai paksa | "efektif, efisien, dan berkelanjutan" | Sebut yang memang ada |
| Bahasa promosi | "dashboard interaktif yang informatif dan mudah digunakan" | Tidak menyebut sifat app sendiri |
| Kata "paradoks" | "Paradoks kemiskinan dan ketimpangan" | Sebut faktanya: "kemiskinan turun, Gini Ratio naik" |

## 3. Istilah baku

Nama indikator mengikuti tabel BPS sumbernya. Label pendek dipakai di sumbu, legenda, dan pilihan; nama lengkap di
tabel statistik deskriptif, glosarium, dan hover.

| Kolom data | Nama lengkap | Label pendek | Satuan | Periode | Sumber | Arah |
|---|---|---|---|---|---|---|
| `gini_total` | Gini Ratio (perkotaan+perdesaan) | Gini Ratio | indeks 0-1 | Maret | BPS, Susenas | makin tinggi makin timpang |
| `gini_kota` | Gini Ratio daerah perkotaan | Gini Ratio kota | indeks 0-1 | Maret | BPS, Susenas | makin tinggi makin timpang |
| `gini_desa` | Gini Ratio daerah perdesaan | Gini Ratio desa | indeks 0-1 | Maret | BPS, Susenas | makin tinggi makin timpang |
| `persen_miskin` | Persentase penduduk miskin (P0) | Penduduk miskin | persen | Maret | BPS, Susenas | makin tinggi makin buruk |
| `tpt` | Tingkat pengangguran terbuka (TPT) | TPT | persen | Februari | BPS, Sakernas | makin tinggi makin buruk |
| `rata_lama_sekolah` | Rata-rata lama sekolah | Lama sekolah | tahun | tahunan | BPS, komponen IPM | makin tinggi makin baik |
| `pengeluaran_per_kapita` | Pengeluaran riil per kapita yang disesuaikan | Pengeluaran per kapita | ribu rupiah per orang per tahun | tahunan | BPS, komponen IPM | makin tinggi makin baik |
| `ipm` | Indeks Pembangunan Manusia (IPM) | IPM | indeks 0-100 | tahunan | BPS | makin tinggi makin baik |
| `pdrb_per_kapita` | PDRB per kapita atas dasar harga berlaku | PDRB per kapita | ribu rupiah | tahunan, 2026 belum terbit | BPS | makin tinggi makin baik |

Akibatnya untuk judul: periode data **bukan seluruhnya Maret**. Judul dan teks memakai "2024-2026"; kata "Maret"
hanya untuk Gini Ratio dan penduduk miskin.

Istilah lain:
- "Gini Ratio" (ejaan BPS), bukan "rasio gini", "indeks Gini", atau "koefisien Gini". Glosarium menyebut padanannya
  sekali.
- "Ketimpangan pengeluaran", bukan "ketimpangan pendapatan": Gini Ratio BPS dihitung dari data pengeluaran Susenas.
- "Wilayah" untuk enam kelompok pulau (Sumatera, Jawa, Bali-Nusa Tenggara, Kalimantan, Sulawesi, Maluku-Papua).
  "Daerah" hanya untuk perkotaan dan perdesaan, mengikuti BPS.
- "Kesenjangan antarprovinsi" untuk beda antarprovinsi; "ketimpangan" untuk Gini Ratio di dalam provinsi. Dua kata
  ini tidak dipertukarkan.
- "Klaster", bukan "cluster" atau "kluster".
- "Nasional" untuk angka Indonesia dari BPS. "Median 38 provinsi" untuk nilai tengah provinsi. Keduanya tidak
  dipertukarkan karena rata-rata provinsi tidak sama dengan angka nasional.

Nama provinsi di layar: huruf kapital di awal kata, singkatan resmi tetap kapital. Data memakai huruf kapital semua;
pemetaan dibuat sekali di `R/analysis.R`. Bentuk khusus: DKI Jakarta, DI Yogyakarta, Kepulauan Bangka Belitung,
Kepulauan Riau, Nusa Tenggara Barat, Nusa Tenggara Timur. Di grafik yang sempit boleh memakai singkatan BPS (Kep.
Bangka Belitung, NTB, NTT) dengan nama lengkap di hover.

## 4. Format angka dan pelaporan statistik

| Jenis | Format | Contoh |
|---|---|---|
| Gini Ratio | 3 desimal, koma | 0,435 |
| Persen | 2 desimal, tanda % menempel | 3,96% |
| Lama sekolah | 2 desimal + "tahun" | 11,76 tahun |
| Pengeluaran, PDRB | ribuan dengan titik + satuan | Rp21.431 ribu |
| IPM | 2 desimal | 85,88 |
| Rasio | 1 desimal + "kali" | 7,7 kali |
| Perubahan | tanda eksplisit | +0,012 / -0,40 poin persen |
| Selisih persen | "poin persen", bukan "%" | turun 0,40 poin persen |
| Uji F | F(df1; df2) = 2 desimal, p | F(5; 32) = 4,79; p = 0,002 |
| p kecil | di bawah 0,001 ditulis | p < 0,001 |
| Korelasi | r = 2 desimal | r = 0,17 |
| R² | 2 desimal | R² = 0,39 |

Pemisah argumen di dalam kurung uji memakai titik koma karena koma sudah dipakai untuk desimal.

Kata untuk besar korelasi (dipakai di kalimat otomatis): |r| < 0,30 lemah; 0,30 sampai < 0,50 sedang; ≥ 0,50 kuat.
Batas ini ditulis di glosarium supaya pembaca tahu dari mana kata "lemah" berasal.

## 5. Naskah per bagian

Kurung kurawal `{...}` diisi dari data. Contoh hasil di bawah tiap templat dihitung dari data Maret 2026.

### 5.1 Navbar dan identitas

- Judul app: **Ketimpangan Pengeluaran Antarprovinsi di Indonesia 2024-2026**
- Tab: Ringkasan · Peta · Eksplorasi · Analisis · Profil provinsi · Data dan metode
- Pilihan sorotan: label "Sorot provinsi", isian kosong bertuliskan "Semua provinsi".
- Kaki halaman (satu baris, semua tab): "Kelompok 1 SID205 · Eksplorasi dan Visualisasi Data · Teknologi Sains Data,
  Universitas Airlangga · Data: BPS dan BIG"

### 5.2 Ringkasan

Judul halaman (temuan utama):
> **Provinsi paling timpang bukan provinsi paling miskin**

Kalimat pendukung (templat):
> Pada Maret {tahun}, Gini Ratio tertinggi ada di {prov_gini_max} ({gini_max}), provinsi dengan penduduk miskin
> {miskin_di_prov_gini_max}. Penduduk miskin terbanyak ada di {prov_miskin_max} ({miskin_max}), dengan Gini Ratio
> {gini_di_prov_miskin_max}, di bawah angka nasional {gini_nasional}.

Contoh 2026: "Pada Maret 2026, Gini Ratio tertinggi ada di DKI Jakarta (0,435), provinsi dengan penduduk miskin
3,96%. Penduduk miskin terbanyak ada di Papua Tengah (30,41%), dengan Gini Ratio 0,315, di bawah angka nasional
0,368."

Empat angka kunci (teks besar, label kecil di bawah):

| Angka | Label |
|---|---|
| 0,368 | Gini Ratio nasional Maret 2026, turun 0,007 dari Maret 2025 |
| 8,8 kali | Penduduk miskin di provinsi tertinggi dibanding terendah (Papua Tengah 30,41%, Bali 3,44%) |
| 2,0 kali | Gini Ratio di provinsi tertinggi dibanding terendah (DKI Jakarta 0,435, Kepulauan Bangka Belitung 0,214) |
| r = 0,17 | Korelasi Gini Ratio dengan penduduk miskin antarprovinsi, tidak signifikan (p = 0,31) |

Jawaban empat rumusan masalah (judul pendek + dua kalimat + tautan "Lihat di tab {tab}"):

1. **Gambaran ketimpangan.** "{n_atas} dari 38 provinsi memiliki Gini Ratio di atas angka nasional pada Maret {tahun}.
   Kesenjangan antarprovinsi paling lebar ada pada penduduk miskin ({rasio_miskin} kali), bukan pada Gini Ratio
   ({rasio_gini} kali)." Contoh 2026: 7 provinsi; 8,8 kali; 2,0 kali.
2. **Perbedaan antarwilayah.** "Rata-rata Gini Ratio berbeda signifikan antarwilayah pada taraf 5%. Rata-rata
   provinsi di Jawa ({gini_jawa}) lebih tinggi dibanding Sumatera ({gini_sumatera}) dan Kalimantan
   ({gini_kalimantan})." Contoh
   2026: 0,382; 0,293; 0,291. Kalimat kedua disusun dari pasangan Tukey yang signifikan, bukan teks tetap.
3. **Faktor yang berhubungan.** "Dengan variabel lain tetap, provinsi dengan penduduk miskin lebih tinggi dan
   pengeluaran per kapita lebih tinggi cenderung memiliki Gini Ratio lebih tinggi. Pengangguran dan lama sekolah
   tidak berhubungan signifikan." Kalimat kedua disusun dari koefisien yang p ≥ 0,05.
4. **Pengelompokan provinsi.** "38 provinsi terbagi menjadi tiga kelompok: {n1} provinsi dengan kemiskinan tinggi
   dan pendidikan rendah, {n2} provinsi dengan pengeluaran tinggi dan ketimpangan tinggi, dan {n3} provinsi dengan
   ketimpangan lebih rendah." Contoh: 6, 8, 24. Nama mengikuti keputusan bagian 6.

Catatan butir 3: dua koefisien positif ini terlihat bertentangan karena penduduk miskin dan pengeluaran per kapita
berkorelasi negatif. Frasa "dengan variabel lain tetap" wajib ada; tanpa frasa itu kalimat terbaca salah. Glosarium
menjelaskan arti koefisien regresi berganda.

Saran kebijakan (per klaster, dua kalimat masing-masing, diambil dari progress report dan Bab 5 laporan setelah
ditulis Anggota B; isinya disamakan dengan laporan sebelum dibekukan).

Baris bawah: "Gini Ratio dan penduduk miskin: Maret. TPT: Februari. IPM, lama sekolah, pengeluaran: tahunan.
Sumber: BPS. Batas wilayah: BIG."

### 5.3 Peta

- Judul berubah sesuai variabel: "{Label pendek}, {periode} {tahun}". Contoh: "Gini Ratio, Maret 2026".
- Kalimat di atas peta: "Tertinggi {prov_max} ({nilai_max}), terendah {prov_min} ({nilai_min}). {n_atas} provinsi di
  atas angka nasional {nilai_nasional}." Bagian nasional hanya untuk Gini Ratio dan penduduk miskin, karena hanya
  dua indikator itu yang angka nasionalnya ada di data.
- Mode klaster: "Klaster provinsi, 2026. Dihitung dari lima indikator; lihat tab Analisis."
- Hover: "{Provinsi}" baris pertama, "{Label pendek}: {nilai}" baris kedua, "Peringkat {r} dari 38" baris ketiga.
  Untuk Gini Ratio desa DKI Jakarta: "Tidak ada daerah perdesaan".
- Judul ranking di samping peta: "Urutan 38 provinsi".
- Accordion "Cara membaca Gini Ratio": "Gini Ratio mengukur ketimpangan pengeluaran penduduk dalam satu provinsi,
  dari 0 (semua penduduk berpengeluaran sama) sampai 1 (seluruh pengeluaran pada satu orang). BPS menggolongkan di
  bawah 0,3 sebagai ketimpangan rendah, 0,3 sampai 0,5 sedang, dan di atas 0,5 tinggi. Gini Ratio tidak mengukur
  kemiskinan: provinsi yang hampir seluruh penduduknya sama-sama berpengeluaran rendah bisa memiliki Gini Ratio
  rendah."

### 5.4 Eksplorasi

Bagian dipisah dengan subjudul, urutan sesuai alur pertanyaan:

| Bagian | Judul grafik (templat) | Contoh 2026 |
|---|---|---|
| Statistik deskriptif | "Sebaran antarprovinsi paling lebar pada {indikator_cv_max}" | "...pada penduduk miskin" |
| Ranking | "{n_atas} provinsi memiliki Gini Ratio di atas angka nasional" | "7 provinsi..." |
| Wilayah | "Gini Ratio rata-rata tertinggi di {wilayah_max}" | "...di Jawa" |
| Kota dan desa | "Gini Ratio kota lebih tinggi daripada desa di {n} dari 6 wilayah" | Disusun dari data; Maluku-Papua menjadi pengecualian di 2026 (kota 0,274, desa 0,357) |
| Tren | "Gini Ratio nasional {naik/turun} dari {awal} ke {akhir}" | "...turun dari 0,379 ke 0,368" |
| Kesenjangan | "Kesenjangan antarprovinsi paling lebar pada {indikator_rasio_max}" | "...pada penduduk miskin" |
| Korelasi | "Gini Ratio berkorelasi {kata} dengan {indikator_r_max}" | Disusun dari matriks |
| Scatter | "{Y} dan {X}: korelasi {kata} {positif/negatif} (r = {r}; p = {p})", ditambah "tidak signifikan pada taraf 5%" bila p ≥ 0,05 | "Gini Ratio dan penduduk miskin: korelasi lemah positif, tidak signifikan pada taraf 5% (r = 0,17; p = 0,31)" |

Subjudul tetap di bawah tiap judul, contoh untuk ranking: "Gini Ratio 38 provinsi, Maret {tahun}. Garis putus-putus:
angka nasional."

Kalimat di bawah statistik deskriptif: "Koefisien variasi (simpangan baku dibagi rata-rata) terbesar ada pada
{indikator} ({cv}), artinya nilai antarprovinsi paling beragam pada indikator ini." Contoh 2026: penduduk miskin
(0,62).

Keterangan tren: "Tiga titik waktu. Perubahan dari 2024 ke 2026 belum cukup untuk disebut tren."

### 5.5 Analisis

**ANOVA** (judul bagian: "Perbedaan antarwilayah")
- Kalimat: "Rata-rata Gini Ratio berbeda signifikan antarwilayah pada taraf 5% (F({df1}; {df2}) = {F}; p = {p})."
  Jika tidak signifikan: "Rata-rata Gini Ratio tidak berbeda signifikan antarwilayah pada taraf 5% (...)."
  Contoh 2026: F(5; 32) = 4,79; p = 0,002.
- Kalimat Tukey: "Pasangan yang berbeda: {pasangan}." Contoh 2026: "Jawa lebih tinggi daripada Sumatera (selisih
  0,089; p = 0,002) dan Kalimantan (selisih 0,091; p = 0,010)."
- Asumsi: "Normalitas residual (Shapiro-Wilk): p = {p}, {terpenuhi/tidak terpenuhi}. Homogenitas varians
  (Bartlett): p = {p}, {terpenuhi/tidak terpenuhi}."
- Catatan tetap: "Uji memakai seluruh 38 provinsi, bukan sampel. Hasilnya dibaca sebagai pola data tahun {tahun}.
  Bali-Nusa Tenggara hanya berisi 3 provinsi."

**Regresi** (judul bagian: "Indikator yang berhubungan dengan Gini Ratio")
- Kalimat: "Empat indikator bersama-sama menjelaskan {R2_persen}% variasi Gini Ratio antarprovinsi (R² = {R2};
  R² terkoreksi = {adjR2})." Contoh 2026: 39%.
- Per indikator signifikan: "{Indikator}: koefisien {positif/negatif}, signifikan pada taraf 5% (p {p})."
- Catatan tetap: "Regresi menunjukkan hubungan, bukan sebab-akibat. IPM tidak dimasukkan karena dihitung dari lama
  sekolah dan pengeluaran per kapita, sehingga akan berkorelasi tinggi dengan keduanya. Model pembanding Maret 2025
  dengan log PDRB per kapita: PDRB tidak signifikan (p = 0,79)."
- Judul accordion diagnostik: "Pemeriksaan asumsi regresi".

**Klaster** (judul bagian: "Pengelompokan provinsi")
- Kalimat: "K-means dengan {k} klaster pada lima indikator yang distandarkan (z-score), Maret 2026."
- Pemilihan k: teks lengkap di plan 04 bagian 1.3 (elbow, silhouette, dan alasan memakai k = 3).
- Keterangan saat k ≠ 3: "Nama dan saran kebijakan hanya disusun untuk 3 klaster."

### 5.6 Profil provinsi

- Judul: "{Provinsi}" lalu baris kecil "{Wilayah} · Klaster: {nama_klaster}".
- Kalimat posisi (templat dari perbandingan dengan nasional dan median): "Gini Ratio {di atas/di bawah} angka
  nasional; penduduk miskin {di atas/di bawah} angka nasional." Contoh DKI Jakarta 2026: "Gini Ratio di atas angka
  nasional; penduduk miskin di bawah angka nasional."
- Kepala tabel: Indikator · Nilai 2026 · Posisi di antara 38 provinsi · Peringkat · 2024-2026.
- Keterangan peringkat: "Peringkat 1 = nilai tertinggi."
- Keadaan kosong (belum ada provinsi yang disorot): "Pilih provinsi di kolom Sorot provinsi, atau klik provinsi di
  peta."

### 5.7 Data dan metode

- Subjudul: Data · Tahap pengolahan · Metode · Istilah · Sumber · Penyusun.
- Teks tahap pengolahan, satu baris per tahap dengan angka nyata (diisi saat T01-012 dari output script kelompok).
- Sumber BIG: "Batas wilayah: Badan Informasi Geospasial, Batas Wilayah Administrasi Kabupaten/Kota skala 1:50.000
  edisi 2024, digabung ke tingkat provinsi."
- Batasan (tiga kalimat): unit analisis provinsi, bukan rumah tangga atau kabupaten/kota; tiga titik waktu; PDRB 2026
  belum terbit.

## 6. Nama klaster

Progress report memakai "Tertinggal", "Maju tapi timpang", dan "Relatif merata". Dua masalah:
- "Tertinggal" adalah status resmi pemerintah untuk kabupaten (daerah tertinggal), bukan untuk provinsi. Memakainya
  untuk enam provinsi Papua dan NTT bisa dibaca sebagai penilaian, dan dosen bisa menanyakan dasar penetapannya.
- "Relatif merata" untuk 24 provinsi bertentangan dengan penggolongan BPS: rata-rata Gini Ratio klaster ini 0,308,
  yang menurut BPS termasuk ketimpangan sedang (0,3 sampai 0,5). Klaster ini juga berisi Gorontalo, yang Gini
  Ratio-nya di atas angka nasional pada 2026.

Usulan nama deskriptif yang hanya menyebut isi profil (angka profil dari progress report, dicek ulang di T01-003):

| Klaster | Usulan | Isi profil 2026 |
|---|---|---|
| 6 provinsi | Kemiskinan tinggi, pendidikan rendah | penduduk miskin 21,3%, lama sekolah 7,5 tahun; tertinggi dan terendah di antara tiga klaster |
| 8 provinsi | Pengeluaran tinggi, ketimpangan tinggi | pengeluaran Rp15.074 ribu, Gini Ratio 0,372; keduanya tertinggi |
| 24 provinsi | Ketimpangan lebih rendah | Gini Ratio 0,308 dan TPT 4,0%; keduanya terendah |

Diputuskan 2 Desember (user menyerahkan pilihan nama): tiga nama usulan di atas dipakai. Nama ini perlu dikirim ke
Anggota B dan Anggota C supaya laporan dan poster memakai nama yang sama.

## 7. Pemeriksaan teks

Masuk ke T01-013:
1. Semua teks yang tampil di app dikumpulkan ke satu file `dashboard/tests/bukti/teks.txt` (diambil dari halaman yang
   berjalan, bukan dari kode), lalu diperiksa dengan skill `humanizer` dan daftar pola di bagian 2.
2. Setiap angka di teks dicocokkan dengan keluaran fungsi untuk tahun yang sama.
3. Istilah dicek terhadap tabel bagian 3: tidak ada "rasio gini", "cluster", "ketimpangan pendapatan", "Maret" pada
   TPT, atau "memengaruhi".

## 8. Pertanyaan Terbuka

1. Terjawab 2 Desember: nama klaster memakai usulan bagian 6. Tinggal dikirim ke Anggota B dan Anggota C.
2. Judul utama Ringkasan "Provinsi paling timpang bukan provinsi paling miskin" sebaiknya sama dengan kalimat temuan
   utama di poster. Perlu dikirim ke Anggota C.

## Log Revisi

- 2 Desember 2026: dibuat.
- 2 Desember 2026: nama klaster diputuskan (bagian 6). Dari tinjauan plan 04: angka kunci "6 provinsi" diganti
  "2,0 kali", korelasi selalu dengan p, kalimat wilayah memakai "rata-rata provinsi", teks elbow dirujuk ke plan 04.
