# T07-001: Kesenjangan antarprovinsi

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1 jam |

## Tujuan
Situs menampilkan provinsi tertinggi, terendah, dan rasionya untuk enam indikator, untuk tahun terpilih.

## Konteks
Plan 14 bagian 2 dan 3.1. Bentuknya: grafik posisi di Compare (jawaban user 4 Desember). Rasio dihitung dari data, sama dengan `gap_table()` di `analysis.R`.

## Langkah
1. Label nama dan nilai di ujung terendah dan tertinggi tiap baris grafik posisi (`position_chart()`), dan rasio di kanan.
2. Nama provinsi singkat (`short_name()`), angka berformat Indonesia, rasio satu desimal ("8,8 kali").
3. Klik provinsi di ujung memilih provinsi.

## Verifikasi
- Angka 2026 sama dengan tabel plan 14 bagian 2; screenshot 1366 dan 375; label tidak bertumpuk dengan titik provinsi pilihan.

## Di luar scope
Rasio untuk Gini kota dan desa.

## Hasil
Selesai 4 Desember 2026.
- Grafik posisi Compare mendapat sumbu kanan berisi rasio tertinggi dibanding terendah untuk tahun terpilih (2026: Gini
  2,0; kota 2,2; desa 2,5; penduduk miskin 8,8; pengeluaran 3,6; IPM 1,6; pengangguran 4,4; lama sekolah 2,7).
- Penyimpangan: rasio dihitung untuk kedelapan baris, termasuk Gini kota dan desa yang ditulis di luar scope, supaya
  tidak ada baris kosong. Nama dan nilai ujung sempat tampil di bawah titik, lalu dihapus atas permintaan user (T07-010);
  keduanya ada di tooltip titik ujung.
