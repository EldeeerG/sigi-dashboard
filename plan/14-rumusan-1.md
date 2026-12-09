# 14: Menutup celah rumusan masalah 1

Lanjutan dari plan 13. Pada 4 Desember 2026 SIGI dicocokkan dengan tugas awal (panduan tim, progress report). Rumusan 2
sampai 4 sudah terjawab, tetapi tiga bagian rumusan 1 di progress report belum tampil di situs. Plan ini menambahkannya
sebelum dashboard dibekukan Minggu 6 Desember siang.

## 1. Yang dijanjikan progress report dan keadaan sekarang

Rumusan 1: "Bagaimana gambaran ketimpangan pengeluaran antarprovinsi di Indonesia tahun 2024-2026?", termasuk provinsi
paling timpang, tren 3 tahun, kota lawan desa, dan lebar kesenjangan antarprovinsi pada kemiskinan, pendidikan, dan
pengeluaran.

| Bagian | Progress report | SIGI sekarang |
|---|---|---|
| Provinsi paling timpang, tren | Ranking, tren 3 tahun | Ada (Overview: Peta, Urutan, Tren) |
| Kesenjangan antarprovinsi | Tabel tertinggi, terendah, rasio untuk enam indikator | Hanya dua rasio di angka kunci (kemiskinan, Gini) |
| Kota lawan desa | Hampir semua pulau kota lebih timpang, Maluku-Papua terbalik | Hanya untuk 1 sampai 3 provinsi di Compare |
| Kemiskinan turun, Gini naik | Enam provinsi, Maret 2025 ke Maret 2026 | Tidak ada |

## 2. Angka yang dicek ulang dari data (2026)

| Indikator | Tertinggi | Terendah | Rasio |
|---|---|---|---|
| Penduduk miskin | Papua Tengah 30,41% | Bali 3,44% | 8,8 |
| Pengangguran | Papua 7,02% | Bali 1,59% | 4,4 |
| Pengeluaran per kapita | DKI Jakarta Rp21.431 ribu | Papua Pegunungan Rp6.002 ribu | 3,6 |
| Lama sekolah | DKI Jakarta 11,76 tahun | Papua Pegunungan 4,31 tahun | 2,7 |
| Gini Ratio | DKI Jakarta 0,435 | Kep. Bangka Belitung 0,214 | 2,0 |
| IPM | DKI Jakarta 85,88 | Papua Pegunungan 55,25 | 1,6 |

Gini kota lawan desa, rata-rata per pulau: kota lebih tinggi di Jawa (selisih 0,085), Sumatera (0,081), Sulawesi
(0,049), Kalimantan (0,034), Bali-Nusa Tenggara (0,029); Maluku-Papua terbalik (kota 0,274, desa 0,357). DKI Jakarta
tidak punya angka desa.

Kemiskinan turun tetapi Gini naik, Maret 2025 ke Maret 2026: Jambi, Kalimantan Selatan, Nusa Tenggara Timur, Papua
Barat, Sulawesi Utara, Sumatera Barat (enam, sama dengan progress report). Dari 2024 ke 2026 juga enam provinsi.

## 3. Keputusan

Prinsip yang tetap: dashboard, bukan laporan; satu grafik menjawab satu pertanyaan; tiap tampilan baru bisa diklik untuk
memilih provinsi; angka dihitung dari data, tidak ditulis tangan.

### 3.1 Kesenjangan antarprovinsi
Grafik posisi di Compare ("Di mana posisinya di antara 38 provinsi") sudah menggambar sebaran tiap indikator dari
terendah ke tertinggi. Usulan: ujung-ujungnya diberi nama provinsi dan nilai, dan tiap baris diberi rasio di kanan
("8,8 kali"). Tidak ada grafik baru, dan tahunnya mengikuti pilihan tahun (jawaban nomor 1).

### 3.2 Kota lawan desa per pulau
Lembar baru di Patterns: enam baris pulau, tiap baris titik kota dan titik desa dihubungkan garis (dumbbell), diurutkan
dari selisih terbesar. Maluku-Papua yang terbalik terlihat dari arah garisnya; judulnya berupa temuan ("Di lima pulau
kota lebih timpang dari desa; Maluku-Papua sebaliknya"), dihitung dari data tahun terpilih. Klik pulau menyaring scatter,
sama seperti sebaran per pulau.

### 3.3 Kemiskinan turun, ketimpangan naik
Lembar baru: scatter perubahan antara dua tahun, sumbu mendatar perubahan penduduk miskin (poin persen), sumbu tegak
perubahan Gini Ratio. Kuadran kiri atas ("kemiskinan turun, Gini naik") diberi latar tipis dan judul temuan ("6 provinsi
kemiskinannya turun tetapi Gini Ratio-nya naik, 2025 ke 2026"); nama provinsi di kuadran itu tampil. Tahun awal dan akhir
bisa dipilih, bawaan tahun terakhir dan sebelumnya. Klik titik memilih provinsi. Letaknya di Patterns (jawaban nomor 2).

Tampilan ini menjawab kebutuhan yang sama dengan usulan "Perubahan" di plan 13 bagian 3.11 (siapa membaik, siapa
memburuk), jadi T06-006 dibatalkan dan diganti T07-003.

### 3.4 Permintaan tambahan selama tahap 7 (4 Desember)
- Tren di Overview dan bump chart tidak satu warna (T07-005, lalu diperjelas di T07-008): tiap garis berwarna sendiri,
  38 warna di Tren dan 10 di bump chart, hue dibagi rata dan tidak memakai rentang merah-oranye vermilion yang khusus
  untuk provinsi pilihan. Warna tetangga dibuat berjauhan supaya garis yang berdekatan tidak tertukar.
- Kaki halaman rata tengah (T07-005).
- Blok "Provinsi pilihan" di rel dihapus karena mengulang panel provinsi di Overview; tombol "Kembali ke Indonesia" pindah
  ke panel itu, di samping "Bandingkan" (T07-006).
- Scatter perubahan memakai dua kotak tahun ("dari" dan "ke") dengan segitiga naik-turun, bukan chip pasangan tahun,
  supaya tetap bisa dipakai bila datanya puluhan tahun (T07-007).

### 3.5 Tren mengikuti tahun (4 Desember)
Tampilan Tren di Overview menggambar semua tahun sekaligus dan tidak bergerak saat Putar. Pilihan user (dari dua usulan):
garis tiap provinsi dan Indonesia digambar dari tahun pertama sampai tahun terpilih, sehingga saat Putar berjalan garis
memanjang tahun demi tahun. Sumbu tahun tetap penuh supaya garis tumbuh ke kanan. Akibat yang diterima: pada tahun
pertama hanya tampak titik, dan sebelum Putar garis terpotong bila tahun terpilih bukan tahun terakhir.

## 4. Task tahap 7

| ID | Judul | Isi | Estimasi |
|---|---|---|---|
| T07-001 | Kesenjangan antarprovinsi | 3.1 | 1 jam |
| T07-002 | Kota lawan desa per pulau | 3.2 | 1 jam |
| T07-003 | Kemiskinan turun, ketimpangan naik | 3.3 | 1,5 jam |
| T07-004 | Uji, sisir, tinjauan, deploy ulang | Ketiga tes, cek browser, sapuan tiga ukuran, dokumen, deploy | 1 jam |
| T07-005 | Warna Tren dan bump, kaki halaman | 3.4 | 30 menit |
| T07-006 | Rel tanpa blok provinsi pilihan | 3.4 | 30 menit |
| T07-007 | Tahun awal dan akhir sebagai kotak tahun | 3.4 | 45 menit |
| T07-008 | Satu warna per garis | 3.4 | 45 menit |
| T07-009 | Panel ponsel, batal pilih, label scatter | 3.4 | 45 menit |
| T07-010 | Tanpa label ujung di grafik posisi | 3.4 | 15 menit |
| T07-011 | Tren digambar bertahap sampai tahun terpilih | 3.5 | 45 menit |
| T07-012 | Tombol sorot kelompok bisa dibatalkan | 3.4 | 15 menit |
| T07-013 | Tabel Overview rapi | 3.4 | 45 menit |
| T07-014 | Tren Gini Ratio per pulau | Log Revisi 7 Desember | 1 jam |
| T07-015 | Revisi untuk pembaca awam | Log Revisi 9 Desember | 2 jam |

Rincian di `tasks/tahap-7-rumusan-1/`. Target selesai Sabtu 5 Desember, sebelum dashboard dibekukan Minggu siang.

## 5. Bagian plan lama yang digantikan

| Plan lama | Bagian | Diganti oleh |
|---|---|---|
| 13 | 3.11, visualisasi tambahan yang ditunda (T06-006) | 3.3 di sini (T07-003) |

## 6. Pertanyaan Terbuka

Terjawab 4 Desember 2026; jawaban di bawah tiap pertanyaan.

1. Kesenjangan antarprovinsi: (a) menambah nama ujung dan rasio pada grafik posisi di Compare (usulan), atau (b) tabel
   kecil tersendiri di Overview (indikator, tertinggi, terendah, rasio) seperti di progress report?
   Jawaban: (a), grafik posisi di Compare.
2. Scatter perubahan kemiskinan lawan Gini: di Patterns (bersama hubungan antarindikator, usulan), atau sebagai tampilan
   kelima "Perubahan" di Overview?
   Jawaban: Patterns.

## Log Revisi

- 4 Desember 2026: dibuat.
- 4 Desember 2026: jawaban Pertanyaan Terbuka dimasukkan ke 3.1 dan 3.3.
- 4 Desember 2026: permintaan tambahan user selama tahap 7 dicatat sebagai 3.4 dan T07-005 sampai T07-008.
- 4 Desember 2026: catatan user berikutnya dicatat sebagai T07-009 (cara membatalkan pilihan provinsi; bug panel Overview di
  HP yang ditemukan saat tes; label scatter terpotong) dan T07-010 (nama di titik ujung grafik posisi dihapus karena
  warna dan letak sudah cukup; ini mengubah 3.1: rasio tetap, nama ujung pindah ke tooltip).
- 4 Desember 2026: Tren mengikuti tahun (3.5, T07-011) ditambahkan atas pilihan user.
- 4 Desember 2026: T07-012 (label "Hapus sorotan" pada tombol kelompok yang aktif) atas pertanyaan user.
- 4 Desember 2026: T07-013 (tabel Overview: kolom terpotong, lingkaran pilih, kotak cari kedua, header tertutup scrollbar) atas laporan user.
- 7 Desember 2026: T07-014 (tren Gini Ratio per pulau) atas tanggapan kelompok; dikerjakan setelah dashboard dibekukan atas
  permintaan user.
- 9 Desember 2026: T07-015 atas tanggapan kelompok kedua; membalik keputusan warna 38 garis Tren (T07-008) dan menu
  berbahasa Inggris (plan 12, 3.5) atas persetujuan user.
