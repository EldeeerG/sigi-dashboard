# T07-011: Tren digambar bertahap sampai tahun terpilih

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Tampilan Tren di Overview mengikuti tahun terpilih: garis digambar dari tahun pertama sampai tahun itu, sehingga Putar
memanjangkan garis tahun demi tahun.

## Konteks
Plan 14 bagian 3.5. `trend_all_chart()` di `page_ikhtisar.R` sekarang hanya bergantung pada indikator dan provinsi pilihan.
Grafik digambar ulang dengan `dispose = FALSE`, jadi titik baru dianimasikan echarts; jumlah seri tetap 39 (plan 12).

## Langkah
1. `trend_all_chart()` menerima tahun: nilai sesudah tahun terpilih dikirim kosong, sumbu tahun tetap penuh.
2. Label ujung (Indonesia, provinsi pilihan) di titik terakhir yang tergambar; batas sumbu nilai tetap untuk semua tahun
   supaya garis tidak melompat saat sumbu berubah.
3. `bindCache` dan judul tampilan ("<indikator> 38 provinsi, 2024 sampai <tahun>") ikut tahun.
4. `test_server.R` sudah mencakup semua tahun; tambah cek di browser bahwa jumlah titik per garis sama dengan jumlah tahun
   sampai tahun terpilih.

## Verifikasi
- Diamati di browser: Putar dari 2024 memanjangkan garis 2024, 2025, 2026; screenshot tiap tahun.
- Ketiga tes lulus; deploy ulang dan cek online.

## Di luar scope
Sorotan Tren (T06-010).

## Hasil
Selesai 4 Desember 2026.
- `trend_all_chart()` menerima tahun: garis dan label ujung sampai tahun terpilih, sumbu tahun penuh, sumbu nilai tetap
  (rentang semua tahun). Judul "<indikator> 38 provinsi, 2024 sampai <tahun>", atau satu tahun saja di 2024.
- Diamati di browser: urutan 2024, 2025, 2026, 2025, 2024, 2026 memberi 1, 2, 3, 2, 1, 3 titik per garis tanpa galat;
  screenshot 2024 sampai 2026 di `dashboard/tests/bukti/tahap7/tren-*.png`.
- `test_server.R` (kini juga memeriksa judul tampilan) 2746 output, 0 gagal; `tools/series_check.R` 14 dari 14;
  overflow bersih di 1366 dan 375.
- Catatan: dua kali skrip screenshot chromote gagal pada langkah ketiga (elemen grafik tidak ditemukan); diulang, lulus
  semua, dan di panel browser enam pergantian berjalan benar. Log server memuat empat baris galat lama ("the condition
  has length > 1", "missing value where TRUE/FALSE needed") tanpa jejak, yang tidak bertambah selama dua putaran uji
  berikutnya; asalnya tidak bisa dipastikan dari log.
