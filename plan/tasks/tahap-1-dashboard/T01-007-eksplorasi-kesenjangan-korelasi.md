# T01-007: Tab Eksplorasi: kesenjangan dan korelasi

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-006 |
| Estimasi | 1,5 jam |

## Tujuan
Bagian kedua tab Eksplorasi menampilkan tabel kesenjangan antarprovinsi dan hubungan antarvariabel, termasuk pesan
utama "Gini tinggi tidak sama dengan miskin".

## Konteks
Tabel kesenjangan 2026 ada di progress report (rasio kemiskinan 8,8 kali). Grafik padanan di laporan:
`06_scatter_miskin_gini.png`, `07_heatmap_korelasi.png`. Fungsi `gap_table()` dari T01-003.

## Langkah
1. Tabel kesenjangan antarprovinsi untuk tahun terpilih: indikator, provinsi tertinggi dan nilainya, provinsi terendah
   dan nilainya, rasio. Diurutkan dari rasio terbesar. Tabel biasa (bukan DT), karena hanya enam baris.
2. Heatmap korelasi enam variabel dengan palet divergen, angka di dalam sel.
3. Scatter dengan pilihan variabel X dan Y (default % miskin dan Gini), titik diberi warna wilayah, hover nama
   provinsi, dan nilai r Pearson ditulis di judul.
4. Provinsi sorotan di scatter memakai warna aksen dan label nama (plan 02 pola 1).
5. Kalimat di bawah scatter dihitung dari r: kuat, sedang, atau lemah, positif atau negatif.

Tambahan dari plan 04 bagian 1.1: kalimat scatter menyertakan p dan "tidak signifikan pada taraf 5%" bila p ≥ 0,05. Verifikasi: Gini Ratio dan penduduk miskin 2026, p = 0,31.

Tambahan dari plan 05 bagian 2 dan 3.1 (menggantikan langkah 2 dan 3): heatmap diganti batang korelasi tiap indikator dengan Gini Ratio, heatmap lengkap pindah ke accordion; scatter memakai garis nasional di kedua sumbu dan empat kuadran berlabel, titik abu-abu tanpa warna wilayah. Verifikasi kuadran 2026: 5, 2, 15, 16.

Tambahan dari plan 06 bagian 1 dan 1.3: batang korelasi hanya 5 indikator (tanpa Gini Ratio kota dan desa); keterangan rasio dan catatan IPM di bawah tabel kesenjangan; scatter rasio 1:1, tinggi 440 px.

## Verifikasi
- Tabel 2026 cocok dengan progress report (enam baris, provinsi dan angka sama).
- r Gini dengan % miskin 2026 = 0,17.
- Memilih X sama dengan Y tidak menimbulkan error (tampil pesan, bukan grafik kosong).

## Di luar scope
Regresi (T01-008).

## Hasil
Tabel kesenjangan (cocok dengan progress report: 8,8; 4,4; 3,6; 2,7; 2,0; 1,6 kali) dengan catatan rasio dan IPM; batang korelasi 5 indikator dengan Gini Ratio (pudar bila tidak signifikan); scatter kuadran dengan pilihan X/Y, garis nasional bila kedua sumbu punya angka nasional, median bila tidak; jumlah kuadran 2026: 5, 2, 15, 16; heatmap lengkap di accordion. Verifikasi: judul scatter 'Gini Ratio dan penduduk miskin: korelasi lemah positif, tidak signifikan pada taraf 5% (r = 0,17; p = 0,31)'; X sama dengan Y menampilkan 'Pilih dua indikator yang berbeda.'. Temuan baru: tidak ada indikator yang berkorelasi signifikan sendiri-sendiri dengan Gini Ratio di ketiga tahun (2026 terbesar pengeluaran r = 0,30, p = 0,07), jadi judul grafik korelasi menyebutkannya; signifikansi di regresi muncul karena penduduk miskin dan pengeluaran saling menutupi (r = -0,70).
