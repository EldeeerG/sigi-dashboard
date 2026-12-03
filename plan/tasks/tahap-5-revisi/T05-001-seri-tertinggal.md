# T05-001: Seri tertinggal di grafik

| Item | Nilai |
|---|---|
| Tahap | 5: revisi setelah preview 4 Desember |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1,5 jam |

## Tujuan
Grafik hanya menampilkan seri dari pilihan terakhir: tidak ada titik pulau di mode Kelompok, tidak ada garis tren saat dimatikan, tidak ada provinsi lama di Bandingkan.

## Konteks
Plan 12 bagian 2 (P2, P3) dan 3.1. echarts4r memanggil `setOption(opts)` tanpa `notMerge` ketika `dispose = FALSE`, jadi seri yang hilang dari opsi baru tetap tergambar. `test_server.R` tidak bisa menangkapnya karena hanya melihat opsi di R.

## Langkah
1. Daftar semua grafik `dispose = FALSE` dan tandai yang jumlah atau nama serinya berubah menurut input (scatter Pola, tren Bandingkan, posisi Bandingkan, kota-desa Bandingkan, bump chart, dan lainnya).
2. Grafik yang tidak dianimasikan antartahun: `dispose = TRUE`.
3. Scatter Pola: enam slot titik dan satu slot garis tetap; slot kosong bernama kosong dan tidak masuk `legend.data`.
4. `tools/series_check.R` (chromote): buka app, lakukan pergantian yang mengubah seri, baca `getOption().series` tiap grafik, gagal jika jumlah titik tidak sama dengan yang diharapkan.

## Verifikasi
- `tools/series_check.R` lulus: 38 titik di scatter untuk kedua pewarnaan, garis tren 0 titik saat mati, tren Bandingkan berisi tepat provinsi yang dipilih ditambah Indonesia.
- Animasi tahun di scatter dan peta masih berjalan (diamati di browser).

## Di luar scope
Palet pulau (T05-006).

## Hasil
Selesai 4 Desember 2026.
- Grafik `dispose = FALSE` yang serinya berubah menurut input: scatter Pola (pewarnaan, garis tren), posisi Bandingkan,
  kota-desa Bandingkan, tren Bandingkan, bump chart. Peta, urutan, tren Ikhtisar, sebaran pulau, dan regresi serinya
  tetap.
- `pad_series()` di `map.R`: posisi Bandingkan selalu 5 seri, kota-desa 3, scatter 6 titik ditambah 1 garis (kosong
  saat garis tren mati). Legenda posisi diberi daftar eksplisit supaya slot kosong tidak tampil.
- Tren Bandingkan dan bump chart digambar ulang penuh (`dispose = TRUE`); keduanya tidak berubah oleh tahun.
- `tools/series_check.R` (chromote) membandingkan nama dan jumlah titik seri yang berisi setelah ganti pewarnaan,
  mematikan garis tren, memilih lalu melepas provinsi di luar sepuluh besar, dan mengurangi pembanding menjadi satu.
  Semua lulus.
