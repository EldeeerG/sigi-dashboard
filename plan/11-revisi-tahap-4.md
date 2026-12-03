# 11: Revisi tahap 4: nama Indonesia, kontrol yang tumbuh, dan eksplorasi bebas

Lanjutan dari plan 09 dan 10. Pada 3 Desember 2026 malam user mencoba app hasil tahap 3 dan meminta perubahan nama,
rel, kontrol, tampilan awal, isi halaman Pola, dan interaksi. User juga meminta saya mencari sendiri masalah lain.
Plan ini mengganti beberapa keputusan plan 09 dan kontrak arah Lorenz; bagian 5 menyebut mana saja.

## 1. Kritik user (3 Desember malam)

1. Nama "Lorenz" terasa asing, seperti milik orang luar. Ganti nama berbahasa Indonesia.
2. Rel di bawah tab terlalu kosong; halaman lain juga ada yang kosong. Keterangan "BPS, Maret 2024-2026" di rel terasa
   tidak nyambung.
3. Tidak suka konsep tab aktif yang menyambung ke garis tepi halaman.
4. Pilihan indikator (Gini dan lainnya) cuma dipisah garis; perlu padding dan sorotan.
5. Tahun ditampilkan semua sebagai tombol. Jelek, dan tidak bisa dipakai kalau datanya bertahun-tahun.
6. Tampilan awal sebaiknya Indonesia, bukan provinsi tertinggi.
7. Bagian variabel terlalu sedikit. Hasil regresi dan operasi lain bisa ditampilkan dengan bahasa sederhana, misalnya
   korelasi indikator ini dengan itu.
8. Interaksi masih kurang: pengunjung bisa memilih variabel sendiri atau memilih jenis grafik sendiri.

## 2. Temuan audit sendiri

| No | Halaman | Masalah |
|---|---|---|
| A1 | Ikhtisar | Ruang kosong di bawah peta, karena lembar provinsi lebih tinggi dari lembar peta |
| A2 | Ikhtisar | Urutan 38 batang memanjang dua layar; empat angka kunci menyisakan ruang kosong di bawahnya |
| A3 | Ikhtisar | Provinsi kecil (DKI Jakarta, DI Yogyakarta, Bali) sulit diklik; peta tidak bisa diperbesar |
| A4 | Pola | Peta panas korelasi setengahnya kosong (segitiga) dan sel bergaris merah tidak dijelaskan |
| A5 | Pola | Grafik tanpa angka sumbu, karena angka sumbu echarts memakai titik desimal; skala hanya dari garis median |
| A6 | Pola | Bump chart: 28 garis abu-abu menjadi kebisingan |
| A7 | Pola | Sebaran per pulau menyisakan ruang kosong di bawah lembar |
| A8 | Bandingkan | Provinsi di kotak pilih terurut abjad, jadi warna vermilion jatuh ke provinsi yang kebetulan pertama |
| A9 | Kelompok | Anggota kelompok berupa teks mati; tidak bisa diklik untuk memilih provinsi |
| A10 | Semua | Tidak ada tanda saat grafik sedang dimuat atau dihitung |
| A11 | Semua | Sumber data tidak ada di dekat isi halaman |
| A12 | HP | Pilihan indikator tersembunyi di strip yang harus digeser, tanpa tanda bisa digeser |

## 3. Keputusan

### 3.1 Nama dan logo

Nama baru berbahasa Indonesia, dipilih user dari daftar di bagian 6. Logo tetap gambar kurva Lorenz di dalam persegi,
karena kurva itu memang gambar dasar Gini Ratio; namanya saja yang diganti. Slug shinyapps.io mengikuti nama baru.

### 3.2 Rel dan halaman

- Tab aktif tidak lagi menyambung ke tepi halaman, dan garis warna 6 px di tepi halaman dibuang. Tab aktif ditandai
  isi penuh warnanya, tab lain berupa warna muda dengan teks berwarna; semua tab berjarak dari tepi rel.
- Warna halaman tetap dipakai di tab, judul halaman (garis bawah tebal), data, dan kontrol terpilih.
- Rel diisi dua hal yang berguna dan selalu terlihat:
  1. **Indonesia sekarang**: Gini Ratio dan penduduk miskin nasional tahun terakhir, masing-masing dengan arah
     perubahan dari tahun pertama.
  2. **Provinsi pilihan**: nama dan Gini Ratio provinsi yang sedang dipilih, dengan tombol kembali ke Indonesia.
     Kosong (tidak ditampilkan) bila belum ada provinsi dipilih.
- Keterangan sumber pindah dari rel ke kaki setiap halaman, lengkap: BPS (Susenas Maret, Sakernas Februari,
  komponen IPM) dan batas wilayah BIG.

### 3.3 Kontrol

- Indikator: chip berpadding dengan jarak antarchip, latar warna muda untuk yang tidak dipilih dan warna halaman untuk
  yang dipilih. Di HP chip boleh turun ke baris berikutnya, tidak disembunyikan dalam strip geser.
- Tahun: satu penggeser (`sliderInput()` dengan `animate = TRUE`) yang membawa tombol putar bawaannya. Satu kontrol
  ini tetap muat walau datanya 20 tahun. Tombol "Putar 2024-2026" terpisah dibuang.

### 3.4 Tampilan awal Indonesia

- Panel provinsi di Ikhtisar tampil sebagai **Indonesia** sampai pengunjung memilih provinsi: Gini Ratio dan penduduk
  miskin nasional resmi BPS, serta posisi Indonesia di peta dan urutan (garis nasional).
- Indikator lain tidak punya angka nasional di data. Pilihannya di bagian 6.
- Bandingkan: Indonesia selalu tersedia sebagai pembanding (garis putus-putus), dan provinsi awal adalah provinsi
  pilihan atau, bila belum ada, tiga provinsi yang mewakili ujung data.

### 3.5 Pilih tampilan sendiri (Ikhtisar)

Lembar utama Ikhtisar punya pilihan tampilan, pola dari Our World in Data: **Peta**, **Urutan** (batang 38 provinsi),
**Tren** (garis 2024 sampai 2026 semua provinsi, provinsi pilihan dan Indonesia ditebalkan), **Tabel** (bisa diurutkan
dan dicari). Indikator dan tahun berlaku untuk keempatnya. Ini menggantikan lembar urutan terpisah yang memanjang (A2)
dan mengisi ruang kosong (A1).

### 3.6 Pola menjadi tempat eksplorasi bebas

- **Pilih sendiri**: sumbu X, sumbu Y (semua sembilan indikator), warna titik menurut pulau atau kelompok, dan tahun.
- **Kalimat otomatis** di bawah grafik, dari hasil yang dihitung: "Provinsi dengan penduduk miskin lebih tinggi
  cenderung punya Gini Ratio sedikit lebih tinggi, tetapi hubungannya lemah dan tidak nyata (r = 0,17)." Angka uji di
  tooltip.
- **Garis tren** pada scatter bisa dinyalakan, dengan kalimat yang dihitung dari kemiringannya, berbentuk "tiap 1 poin
  persen penduduk miskin lebih tinggi, Gini Ratio rata-rata {naik/turun} {angka}".
- **Faktor yang bergerak bersama Gini** (regresi berganda) ditulis per faktor dalam bahasa sederhana: "Bila faktor lain
  sama, provinsi dengan pengeluaran per kapita Rp1 juta lebih tinggi punya Gini Ratio 0,0xx lebih tinggi."
- Peta panas korelasi diganti **daftar pasangan terkuat** (lima pasangan dengan korelasi terbesar, dalam kalimat, bisa
  diklik untuk dibuka di scatter), karena segitiga sel angka sulit dibaca orang awam (A4).
- Bump chart hanya menampilkan sepuluh teratas dan provinsi pilihan, tanpa garis abu-abu (A6).

### 3.7 Lain-lain dari audit

- Peta bisa diperbesar dengan tombol (+/-) dan geser; provinsi kecil tetap bisa dipilih dari kotak cari (A3).
- Bandingkan: provinsi pilihan selalu vermilion, urutan mengikuti urutan dipilih (A8).
- Kelompok: anggota menjadi chip yang bisa diklik untuk memilih provinsi (A9).
- Tanda sibuk bawaan bslib (`useBusyIndicators()`) supaya grafik yang sedang dihitung terlihat sedang bekerja (A10).
- Semua lembar dalam satu baris diberi tinggi yang sama, dan isi grafik mengisi tingginya (A1, A7).

## 4. Task tahap 4

File task di `tasks/tahap-4-revisi/`. Urutan menurut ketergantungan.

| ID | Judul | Dependensi |
|---|---|---|
| T04-001 | Nama, logo, rel baru (tanpa tab menyambung), ringkasan Indonesia dan provinsi pilihan di rel, sumber di kaki halaman | keputusan nama |
| T04-002 | Chip indikator dan penggeser tahun dengan putar bawaan di semua halaman | T04-001 |
| T04-003 | Tampilan awal Indonesia | T04-001 |
| T04-004 | Ikhtisar: pilihan tampilan Peta, Urutan, Tren, Tabel; peta bisa diperbesar; tinggi lembar seimbang | T04-002, T04-003 |
| T04-005 | Pola: eksplorasi X dan Y bebas, kalimat korelasi dan garis tren, faktor regresi dalam kalimat, pasangan terkuat, bump chart sepuluh teratas | T04-002 |
| T04-006 | Bandingkan dan Kelompok: urutan pilihan, Indonesia sebagai pembanding, chip anggota yang bisa diklik, nama kelompok | T04-003 |
| T04-007 | Angka sumbu, tanda sibuk, tes server untuk input baru | T04-004 sampai T04-006 |
| T04-008 | Uji, sisir tumpang tindih tiga ukuran, tinjauan, DESIGN.md | T04-007 |
| T04-009 | Deploy (menggantikan T03-012) | T04-008 |

Jadwal: T04-001 sampai T04-006 Jumat 4 Desember, T04-007 dan T04-008 Sabtu pagi, deploy Sabtu sore, pembekuan Minggu
siang tetap.

## 5. Bagian plan dan kontrak lama yang digantikan

| Lama | Diganti |
|---|---|
| 09 bagian 3.4 dan PRODUCT.md "Brand Commitments" (nama Lorenz) | Bagian 3.1 |
| Kontrak arah (`.impeccable/surfaces/dashboard-app-r.md`): tab aktif menyambung ke tepi halaman, garis 6 px | Bagian 3.2 |
| 09 bagian 3.2 Ikhtisar (peta plus urutan terpisah) | Bagian 3.5 |
| 09 bagian 3.2 Pola (scatter tetap, peta panas) | Bagian 3.6 |
| Tombol "Putar 2024-2026" dan tahun sebagai tombol segmen | Bagian 3.3 |
| T03-012 deploy | T04-009 |

## 6. Pertanyaan Terbuka

1. **Nama baru.** Calon:
   - **Sama Rata**: dari ungkapan "sama rata sama rasa"; garis diagonal di logo adalah garis sama rata.
   - **Neraca**: timbangan sekaligus catatan keseimbangan.
   - **Celah**: jarak antara yang punya dan yang tidak.
   - **Timbang**: menimbang provinsi satu dengan yang lain.

   Atau nama dari user.
2. **Nama kelompok.** Usulan sebelumnya: A (Banyak warga miskin, Makmur tapi timpang, Lebih merata), B (kosakata
   indikator), atau C (nama sekarang dengan "lama sekolah"). Nama yang sama dipakai di laporan dan poster.
3. **Angka sumbu grafik.** Echarts menulis angka sumbu dengan titik desimal. Pilihan: (a) izinkan satu fungsi format
   JavaScript pendek di dalam kode R (`htmlwidgets::JS`) supaya sumbu memakai koma, atau (b) tetap tanpa angka sumbu
   dan memakai garis acuan berlabel seperti sekarang.
4. **Indikator selain Gini dan penduduk miskin untuk "Indonesia".** Data kelompok tidak punya angka nasionalnya.
   Pilihan: (a) tampilkan rata-rata 38 provinsi dengan label jelas "rata-rata provinsi", (b) tambahkan angka nasional
   resmi BPS untuk IPM, TPT, pengeluaran, dan lama sekolah 2024 sampai 2026 (perlu diambil dari situs BPS dan dicek),
   atau (c) panel Indonesia hanya menampilkan Gini dan penduduk miskin.

Jawaban user 3 Desember malam:
- Nomor 1: **SIGI** (Sebaran Indeks Gini Indonesia; "menyigi" berarti memeriksa dengan saksama), dipilih user dari
  calon berbentuk akronim setelah menolak Sama Rata, Neraca, Celah, Timbang, Imbang, Selaras, Sebanding, dan Bentang.
  Link harus bersih untuk publik: akun shinyapps.io dibuat dengan nama `sigi` (atau varian terdekat bila sudah
  dipakai, misalnya `sigi-id`), app bernama `indonesia`, sehingga link `sigi.shinyapps.io/indonesia`. Akun
  `kelompok1-sid205` tidak dipakai.
- Nomor 2: A (Banyak warga miskin, Makmur tapi timpang, Lebih merata).
- Nomor 3: (a), satu fungsi format JavaScript pendek di dalam kode R untuk angka sumbu dengan koma. Ini pengecualian
  tertulis atas batasan 100% R (plan 01 bagian 2), terbatas pada format angka.
- Nomor 4: (a), rata-rata 38 provinsi dengan label "rata-rata provinsi".

## Log Revisi

- 3 Desember 2026: dibuat.
- 3 Desember 2026 malam: jawaban user untuk pertanyaan terbuka 1 sampai 4 (nama SIGI).
