# T06-009: Bawaan Compare

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | T06-002 |
| Estimasi | 20 menit |

## Tujuan
Compare dibuka dengan provinsi Gini Ratio tertinggi dan terendah tahun terakhir, dihitung dari data.

## Konteks
Plan 13 bagian 2 (P8) dan 3.7. Sekarang `COMPARE_DEFAULT` di `page_bandingkan.R` berisi DKI Jakarta, Papua Tengah, Bali
yang ditulis tetap. Bergantung pada T06-002 karena dua provinsi harus tampil benar di grafik kota-desa.

## Langkah
1. `COMPARE_DEFAULT` dihitung di `zz_globals.R` dari data tahun terakhir: Gini tertinggi lalu terendah.
2. Perilaku yang ada tetap: provinsi pilihan pengunjung masuk lebih dulu, batas tiga, pilihan kosong kembali ke bawaan.
3. `test_server.R` memakai bawaan baru.

## Verifikasi
- Compare dibuka dengan DKI Jakarta dan Kep. Bangka Belitung (data 2026); kedua tes lulus; screenshot ketiga grafik
  Compare.

## Di luar scope
Batas jumlah provinsi.

## Hasil
Selesai 4 Desember 2026.
- `COMPARE_DEFAULT` dihitung di `zz_globals.R` dari data tahun terakhir: DKI Jakarta (Gini tertinggi) dan Kepulauan
  Bangka Belitung (terendah). Definisi lama di `page_bandingkan.R` dihapus.
- Perilaku pilihan pengunjung dan batas tiga tidak berubah; `test_server.R` memakai bawaan baru lewat nama yang sama.
- `tools/series_check.R` memeriksa nilai awal pilihan Compare; lulus. `test_server.R` 2649 output, 0 gagal.
