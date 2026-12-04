# T07-002: Kota lawan desa per pulau

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1 jam |

## Tujuan
Patterns menampilkan Gini kota lawan desa rata-rata tiap pulau dengan judul temuan yang dihitung dari data.

## Konteks
Plan 14 bagian 2 dan 3.2. Rata-rata per pulau dari `data_bersih.csv`; DKI Jakarta tanpa angka desa tidak ikut rata-rata desa Jawa.

## Langkah
1. Fungsi rata-rata kota dan desa per pulau di `analysis.R` dengan tes.
2. Dumbbell enam baris di lembar baru Patterns, diurutkan dari selisih terbesar; judul temuan dihitung (jumlah pulau kota lebih tinggi, pulau yang terbalik).
3. Klik pulau menyaring scatter seperti sebaran per pulau; jumlah seri tetap (plan 12).

## Verifikasi
- Angka 2026 sama dengan plan 14 bagian 2 (Maluku-Papua kota 0,274, desa 0,357); `test_analysis.R` dan `tools/series_check.R` lulus.

## Di luar scope
Kota-desa per provinsi (sudah ada di Compare).

## Hasil
Selesai 4 Desember 2026.
- `urban_rural_by_island()` di `analysis.R` dengan tes: Jawa 0,382 lawan 0,297; Maluku-Papua 0,274 lawan 0,357; lima
  pulau kota lebih tinggi.
- Lembar "Di 5 pulau Gini Ratio kota lebih tinggi dari desa; Maluku-Papua sebaliknya, 2026" di Patterns: dumbbell per
  pulau dengan warna pulau, label kota dan desa di kiri-kanan titik, klik pulau menyaring scatter.
- Penyimpangan: rata-rata hanya memakai provinsi yang punya angka kota dan desa. Versi pertama memasukkan DKI Jakarta ke
  rata-rata kota Jawa (0,391), sehingga kedua rata-rata tidak membandingkan provinsi yang sama.
