# 06: Kecocokan data dan grafik, warna, rasio, dan tata letak

Lanjutan dari plan 01 sampai 05. Plan ini mengaudit tiap grafik: apakah jenis datanya cocok dengan bentuk grafiknya,
lalu menetapkan warna, rasio, ukuran, dan penempatan. Rujukan metode: skill `dataviz` (urutan bentuk dulu, warna
terakhir; palet divalidasi dengan skrip, bukan dikira-kira) dan aturan warna dan komposisi di CLAUDE.md. Bagian plan
lama yang digantikan disebut di tiap butir.

## 1. Audit kecocokan data dan grafik

Jenis data di project ini: 9 indikator kontinu berskala rasio (nol bermakna, kecuali IPM yang berupa indeks), 38
provinsi (nominal), 6 wilayah (nominal), 3 tahun (urut, hanya 3 titik), 2 daerah (kota, desa), dan hasil uji.

| Grafik | Data | Pertanyaan | Bentuk yang dipakai | Kenapa bukan bentuk lain |
|---|---|---|---|---|
| Statistik deskriptif | 9 indikator, satuan berbeda | Berapa nilai pusat dan sebarannya? | Tabel | Satuan berbeda tidak bisa satu sumbu; angka persis dibutuhkan |
| Sebaran satu indikator | 38 nilai kontinu | Bagaimana provinsi menyebar? | Dot plot (plan 05) | Histogram 38 titik bergantung pada lebar kelas |
| Ranking | 38 nilai, nominal | Provinsi mana tertinggi? | Batang horizontal terurut, sumbu mulai nol | Semua indikator berskala rasio, jadi panjang batang dari nol jujur; batang vertikal tidak muat 38 nama |
| Peta | Nilai per provinsi (rasio dan persen, bukan jumlah) | Di mana pola ruangnya? | Choropleth 5 kelas sama lebar | Choropleth cocok untuk angka rasio, bukan jumlah absolut; lihat bagian 1.1 |
| Sebaran per wilayah | Kontinu x 6 nominal, 3 sampai 10 provinsi per wilayah | Wilayah mana lebih timpang? | Strip plot horizontal | Boxplot dari 3 titik menyesatkan (plan 02) |
| Kota dan desa | 2 nilai per wilayah | Di mana kota lebih timpang dari desa, dan seberapa jauh? | **Dumbbell** per wilayah, diurutkan menurut selisih | **Menggantikan batang berdampingan** (plan 01, T01-006): dumbbell menunjukkan selisih dan arahnya langsung; pembalikan Maluku-Papua terlihat sebagai titik yang bertukar sisi |
| Tren | 3 tahun | Naik atau turun? | Garis dengan 3 titik, sumbu Y tidak harus dari nol | Garis boleh tidak dari nol karena yang dibaca adalah kemiringan; batang per tahun menyembunyikan arah |
| Kesenjangan antarprovinsi | Maks, min, rasio per indikator | Pada indikator apa provinsi paling berjauhan? | Tabel 6 baris | Lihat catatan 1.3 |
| Korelasi dengan Gini Ratio | 5 nilai r antara -1 dan 1 (penduduk miskin, TPT, IPM, lama sekolah, pengeluaran) | Indikator apa yang bergerak bersama Gini Ratio? | Batang horizontal dari garis nol, satu warna | Heatmap 6x6 mengulang separuh sel (plan 05). Gini Ratio kota dan desa tidak diikutkan karena keduanya komponen Gini Ratio itu sendiri, jadi korelasinya pasti tinggi dan tidak bermakna |
| Scatter | 2 kontinu, 38 titik | Apakah provinsi miskin juga timpang? | Scatter kuadran, rasio 1:1 | Hubungan dua variabel kontinu |
| ANOVA | Rata-rata 6 wilayah dan ketidakpastiannya | Wilayah mana berbeda? | Titik rata-rata dan interval kepercayaan 95%, titik provinsi di belakangnya | Batang rata-rata menyembunyikan sebaran dan jumlah provinsi |
| Regresi | 4 koefisien dengan ketidakpastian | Indikator apa yang berhubungan, dan seberapa kuat? | **Plot koefisien**: titik koefisien terstandar dan garis interval kepercayaan 95%, garis nol | **Menggantikan "batang pudar"** (plan 05 bagian 3.2): interval yang memotong nol langsung menunjukkan tidak signifikan, tanpa kode pudar |
| Profil klaster | 3 klaster x 5 z-score | Apa ciri tiap klaster? | Dot plot berkelompok: baris = indikator, titik berwarna = klaster | Satuan asli tidak bisa satu sumbu; z-score bisa |
| Elbow | WSS untuk k = 1 sampai 8 | Di mana penurunan melandai? | Garis dengan titik, k diskret | Bentuk baku elbow |
| Silhouette | 1 nilai per k | k mana paling terpisah? | Batang per k | Perbandingan besaran antarkategori urut |
| Posisi di profil provinsi | 1 nilai dalam rentang 38 | Di mana provinsi ini di antara yang lain? | Garis rentang, tanda median, titik | Bentuk ringkas untuk satu baris tabel |
| Tren di profil provinsi | Gini Ratio dan penduduk miskin, 3 tahun | Naik atau turun di provinsi ini? | **Dua grafik kecil terpisah** | **Menggantikan "grafik tren kecil Gini dan % miskin"** (T01-010 langkah 4): satu grafik untuk dua satuan berbeda memerlukan dua sumbu Y, yang menciptakan kesan hubungan palsu |
| Angka kunci Ringkasan | 4 angka | Apa jawabannya? | Angka besar dengan label, bukan grafik | Satu angka tidak perlu grafik |

Tidak ada pie, donut, grafik 3D, atau grafik dua sumbu Y di mana pun.

### 1.1 Skala peta

- 5 kelas sama lebar dengan batas bulat, misalnya Gini Ratio 0,20 / 0,25 / 0,30 / 0,35 / 0,40 / 0,45. Menggantikan
  "skala kontinu" di plan 02 bagian 1.1: dengan 38 provinsi, beda warna kontinu yang kecil tidak terbaca, sedangkan
  5 kelas masih bisa dibedakan dan dibaca dari legenda. Batas tetap sama lebar, jadi kritik terhadap kelas tidak rata
  di Our World in Data tetap terhindari.
- **Batas kelas sama untuk ketiga tahun** pada indikator yang sama, dihitung dari rentang 2024-2026. Jika batas
  dihitung per tahun, provinsi yang Gini Ratio-nya tetap bisa berganti warna hanya karena provinsi lain berubah.
- Aturan sumbu tetap juga berlaku untuk ranking, dot plot, strip plot, dan scatter: rentang sumbu dihitung dari ketiga
  tahun, sehingga mengganti tahun menggeser data, bukan sumbunya.

### 1.2 Dumbbell kota dan desa memakai provinsi yang sama

DKI Jakarta punya Gini Ratio kota tetapi tidak punya Gini Ratio desa. Jika rata-rata kota Jawa memakai 6 provinsi dan
rata-rata desa memakai 5, kedua titik dumbbell dihitung dari kumpulan provinsi yang berbeda (rata-rata kota Jawa 2026:
0,391 dengan DKI, 0,382 tanpa DKI). Dumbbell hanya memakai provinsi yang punya kedua angka, dengan keterangan "Jawa
tanpa DKI Jakarta, yang tidak memiliki daerah perdesaan."

### 1.3 Rasio kesenjangan

Rasio tertinggi/terendah hanya membandingkan dua provinsi ekstrem, dan untuk IPM (indeks gabungan) arti "1,6 kali"
lemah. Tabel tetap dipakai karena sudah ada di progress report dan mudah dibaca, dengan dua tambahan:
- Keterangan di bawah tabel: "Rasio hanya membandingkan dua provinsi ekstrem. Sebaran seluruh provinsi ada di
  koefisien variasi pada statistik deskriptif."
- Baris IPM diberi catatan "indeks gabungan; rasio dibaca sebagai perbandingan kasar".

## 2. Warna

Divalidasi dengan `scripts/validate_palette.js` dari skill `dataviz` pada 2 Desember 2026. Semua hex diambil dari palet
rujukan skill itu, tidak ada warna yang dikarang.

### 2.1 Bingkai dan tinta

| Peran | Hex | Catatan |
|---|---|---|
| Latar halaman | `#f9f9f7` | netral, saturasi mendekati 0 (aturan 60% netral di CLAUDE.md) |
| Latar grafik | `#fcfcfb` | |
| Tinta utama | `#0b0b0b` | judul, angka kunci, kontras 19,2:1 |
| Tinta kedua | `#52514e` | subjudul, keterangan, garis angka nasional; 7,7:1 |
| Tinta redup | `#898781` | label sumbu, garis median; 3,5:1 |
| Garis kisi | `#e1e0d9` | garis tipis penuh, tidak putus-putus |
| Sumbu | `#c3c2b7` | |

### 2.2 Warna data

| Peran | Hex | Dipakai untuk |
|---|---|---|
| Data tunggal | `#2a78d6` (biru) | batang ranking, titik scatter, titik strip plot, batang korelasi, titik koefisien; kontras 4,3:1 |
| Sorotan | `#eb6834` (oranye) | provinsi yang disorot, di semua grafik kecuali grafik klaster; kontras 3,1:1, selalu dengan label nama |
| Konteks | `#c3c2b7` | 38 garis tren abu-abu saat ada sorotan; hanya untuk konteks, nilainya terbaca lewat hover |
| Sekuensial (peta) | `#b7d3f6`, `#6da7ec`, `#2a78d6`, `#1c5cab`, `#0d366b` | 5 kelas, satu hue, terang ke gelap |
| Tidak ada data | `#e1e0d9` | Gini Ratio desa DKI Jakarta, dengan entri legenda "Tidak ada perdesaan" |
| Klaster | biru `#2a78d6`, oranye `#eb6834`, aqua `#1baf7a` | Lihat 2.3 |
| Divergen (heatmap korelasi di accordion) | biru sampai abu-abu `#f0efec` sampai merah | Hanya di heatmap; titik tengah abu-abu |

Hasil validasi:
- Biru dan oranye (data tunggal dan sorotan): beda buta warna ΔE 24,7, beda normal ΔE 33,6. Lolos.
- Tiga warna klaster, semua pasangan (dipakai di peta dan scatter, tempat dua klaster mana pun bisa bersebelahan):
  terburuk aqua-oranye ΔE 9,2 (deutan), lolos target 8. Aqua kontrasnya 2,74:1, di bawah 3:1, jadi wajib ada label
  langsung atau tabel anggota. Keduanya sudah ada.
- Alternatif klaster biru-aqua-ungu ditolak: biru dan ungu gagal (ΔE 4,5 buta warna, 10,5 normal).

### 2.3 Aturan pemakaian

1. **Satu warna aksen.** Oranye hanya untuk sorotan, jadi aksen di bawah 10% layar (aturan 60-30-10 di CLAUDE.md).
   Bingkai netral sekitar 60%, biru data sekitar 30%. Oranye yang hangat maju di atas biru yang dingin, sehingga
   provinsi sorotan langsung terlihat.
2. **Grafik klaster memakai oranye untuk klaster**, jadi di grafik klaster (peta mode klaster, profil klaster, scatter
   klaster) sorotan berpindah ke cincin tinta utama 2 px dan label nama.
3. **Warna klaster mengikuti klaster, bukan urutan.** Ketimpangan lebih rendah (24 provinsi) biru, karena kelompok
   terbesar memakai warna bawaan yang paling tenang. Pengeluaran dan ketimpangan tinggi (8) oranye, karena kelompok
   inilah yang paling dekat dengan topik ketimpangan. Kemiskinan tinggi dan pendidikan rendah (6) aqua.
4. **Batas tiga warna kategorikal.** Untuk k = 4 sampai 6 di slider klaster, warna kategorikal keempat dan seterusnya
   gagal validasi (kuning dan oranye tidak terbedakan). Maka untuk k > 3: peta dan scatter klaster tidak diwarnai,
   profil klaster digambar sebagai panel kecil per klaster dengan satu warna, dan keanggotaan dibaca dari tabel.
   Keterangan: "Warna hanya dipakai sampai 3 klaster supaya tetap bisa dibedakan. Untuk k di atas 3, lihat tabel
   anggota." Menggantikan T01-009 langkah 4 untuk k > 3.
5. **Peta sorotan**: garis tepi oranye 3 px di mode indikator (oranye hangat di atas biru dingin), garis tepi tinta
   utama 3 px di mode klaster.
6. **Garis acuan**: angka nasional garis putus-putus tinta kedua; median garis titik-titik tinta redup. Keduanya
   berlabel langsung. Garis putus-putus hanya untuk acuan, tidak untuk kisi.
7. **Teks tidak berwarna data.** Label, nilai, dan legenda memakai tinta; warna hanya pada tanda di sebelahnya.
8. **Tidak ada merah-hijau penilai** (plan 05 aturan 1.5). Merah hanya di satu kutub heatmap korelasi.

### 2.4 Nada

Topiknya kemiskinan dan ketimpangan, termasuk provinsi Papua yang di hampir semua indikator ada di posisi terbawah.
Nadanya tenang dan netral: biru sebagai warna data, tanpa merah peringatan untuk provinsi tertinggal, tanpa warna
mencolok untuk nilai buruk. Penekanan datang dari sorotan yang dipilih pengguna dan dari kalimat judul, bukan dari
warna yang menghakimi.

Hanya mode terang. Demo memakai proyektor, dan mode gelap di proyektor sering pudar. Mode gelap juga memerlukan palet
kedua yang divalidasi terpisah.

## 3. Rasio dan ukuran grafik

Tinggi grafik ditetapkan; lebar mengikuti kolom. Rasio di bawah adalah lebar banding tinggi pada layar 1366 px.

| Grafik | Tinggi | Rasio kira-kira | Alasan |
|---|---|---|---|
| Peta | 440 px | 2,7 : 1 | Bentangan Indonesia sekitar 46 derajat bujur dan 17 derajat lintang |
| Ranking | 38 x 20 px + sumbu, sekitar 420 px per kolom | dua kolom berdampingan, masing-masing 19 provinsi | Lihat bagian 4.2 |
| Dot plot deskriptif | 200 px | 5 : 1 | Satu sumbu, titik bertumpuk |
| Strip plot wilayah | 6 x 48 px + sumbu, sekitar 340 px | 2 : 1 | Enam baris, cukup jarak untuk titik bertumpuk |
| Dumbbell kota-desa | sekitar 300 px | 2 : 1 | Enam baris |
| Tren | 360 px | 1,5 : 1 | Kemiringan garis 3 titik terlihat jelas tanpa terlalu datar atau curam |
| Scatter | 440 px | 1 : 1 | Kesan kekuatan hubungan bergantung pada rasio; persegi tidak melebih-lebihkan |
| Batang korelasi | 5 x 36 px + sumbu, sekitar 240 px | 3 : 1 | Lima baris |
| ANOVA | sekitar 340 px | 2 : 1 | Enam baris |
| Plot koefisien | sekitar 240 px | 3 : 1 | Empat baris |
| Profil klaster | sekitar 300 px | 2 : 1 | Lima baris |
| Sparkline profil provinsi | 28 px | 4 : 1 | Di dalam baris tabel |

Ukuran tanda (dari skill `dataviz`): garis 2 px, titik minimal 8 px, ujung batang dibulatkan 4 px dan menempel pada
garis dasar, celah 2 px antartanda. Area hover minimal sekitar 24 px.

Ukuran huruf: angka kunci 48 px, judul halaman 28 px, judul grafik 18 px, isi 16 px, subjudul dan keterangan 14 px,
label sumbu 12 px. Angka kunci memakai angka proporsional; angka tabel dan sumbu memakai angka tabular.

## 4. Tata letak dan penempatan

### 4.1 Aturan umum

- Lebar isi maksimal 1200 px di tengah. Margin luar sama dengan jarak antarblok, 24 px (aturan ruang negatif di
  CLAUDE.md).
- **Satu pita kontrol per tab, di atas, tinggi paling banyak 48 px, tanpa wadah kartu atau pill.** Berisi pilihan tahun
  dan variabel untuk tab itu. Menggantikan "kontrol di sidebar" di T01-005 dan T01-006: sidebar mengambil sepertiga
  lebar dari grafik, dan skill `dataviz` menempatkan filter dalam satu baris di atas grafik yang dipengaruhinya.
  "Sorot provinsi" tetap di navbar karena berlaku di semua tab.
- Urutan baca tiap blok: judul temuan, subjudul, cara membaca (jika ada), grafik, keterangan sumber.
- Paling banyak dua titik fokus per layar, pada satu garis baca (aturan CLAUDE.md). Contoh: judul temuan dan grafik
  utama pada garis vertikal yang sama.
- Kartu hanya dipakai bila ada pengelompokan yang perlu, bukan untuk membungkus setiap grafik.
- Layar HP (lebar di bawah 768 px): semua kolom menjadi satu, urutan tetap sama.

### 4.2 Per tab

**Ringkasan.** Judul temuan di kiri atas, pada garis sepertiga atas layar. Di bawahnya satu baris empat angka kunci
(angka besar, label di bawah, tanpa kotak). Lalu empat jawaban rumusan masalah dalam kisi 2 x 2, masing-masing dengan
tautan ke tabnya. Saran kebijakan dan baris sumber di bawah. Judul dan angka kunci muat di layar pertama 1366 x 768.

**Peta.** Pita kontrol (tahun, variabel, tombol "Jawa dan Bali"), kalimat temuan, peta selebar isi. Di bawah peta,
ranking 38 provinsi dalam dua kolom (peringkat 1-19 dan 20-38) dengan skala sama. Menggantikan "ranking di samping
peta" (plan 02 pola 4): peta Indonesia lebar dan pendek (2,7 : 1), sedangkan ranking 38 baris tinggi dan sempit;
diletakkan berdampingan, salah satunya harus digulir di dalam kotak. Di HP, ranking menjadi satu kolom.

**Eksplorasi.** Satu halaman bergulir dengan subjudul bagian, urutan mengikuti pertanyaan: statistik deskriptif
(tabel kiri 7/12, dot plot kanan 5/12), ranking, strip plot wilayah dan dumbbell kota-desa berdampingan (keduanya
tentang wilayah), tren, kesenjangan, korelasi dan scatter berdampingan. Tanpa sub-tab, karena bagian-bagian ini
saling melanjutkan.

**Analisis.** Tiga sub-tab (ANOVA, regresi, klaster), karena ketiganya metode terpisah dengan rumusan masalah sendiri.
Di tiap sub-tab: kalimat hasil di atas, grafik utama, tabel, lalu accordion.

**Profil provinsi.** Baris judul provinsi, kalimat posisi, tabel indikator selebar isi. Di bawahnya dua grafik tren
kecil berdampingan (Gini Ratio, penduduk miskin).

**Data dan metode.** Teks satu kolom dengan lebar baca maksimal sekitar 70 karakter per baris; tabel data selebar isi.

## 5. Pemeriksaan

Masuk ke T01-013, diukur pada screenshot 1366 x 768, bukan dikira-kira (CLAUDE.md bagian Warna dan komposisi):
1. Persentase piksel oranye per tab dengan satu provinsi disorot: di bawah 10%.
2. Saturasi latar halaman dan latar grafik: di bawah 0,15.
3. Tidak ada label bertabrakan atau terpotong di grafik mana pun, desktop dan HP.
4. Peta dengan Gini Ratio desa: DKI Jakarta abu-abu dan tercantum di legenda.

Pengukuran ditulis dalam R (`png::readPNG`), sesuai batasan 100% R.

## 6. Dampak ke task

| Task | Perubahan | Waktu |
|---|---|---|
| T01-004 | Konstanta palet bagian 2; helper sumbu tetap lintas tahun; kisi 1200 px; helper pita kontrol | +20 menit |
| T01-005 | 5 kelas tetap lintas tahun; ranking dua kolom di bawah peta; pita kontrol menggantikan sidebar; garis tepi sorotan | +20 menit |
| T01-006 | Dumbbell menggantikan batang kota-desa; pita kontrol | +15 menit |
| T01-007 | Catatan rasio dan IPM | +5 menit |
| T01-008 | Plot koefisien dengan interval kepercayaan menggantikan batang pudar | 0 |
| T01-009 | Warna klaster tetap per nama; aturan k > 3 | +20 menit |
| T01-010 | Dua grafik tren kecil terpisah | 0 |
| T01-013 | Pengukuran bagian 5 dengan R | +20 menit |

Total tambahan sekitar 1,5 jam. Estimasi tahap 1 menjadi sekitar 24,5 jam.

## 7. Pertanyaan Terbuka

Tidak ada.

## Log Revisi

- 2 Desember 2026: dibuat.
