# T01-015: Tab Eksplorasi: statistik deskriptif

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-003, T01-004 |
| Estimasi | 1 jam |

## Tujuan
Bagian pertama tab Eksplorasi menampilkan statistik deskriptif semua indikator untuk tahun terpilih, ditambah
histogram satu indikator.

## Konteks
Metode tujuan penelitian 1 di progress report menyebut statistik deskriptif, dan script kelompok mencetak tabel
deskriptif 2026 (mean, median, sd, min, max) untuk enam variabel. Ditambahkan atas review user 2 Desember. Grafik
padanan di laporan: `02_histogram_gini.png`.

## Langkah
1. Fungsi `describe(data, year)` di `R/analysis.R`: untuk sembilan indikator (Gini total, kota, desa, % miskin, TPT,
   IPM, rata-rata lama sekolah, pengeluaran per kapita, PDRB per kapita), hitung n, rata-rata, median, simpangan
   baku, minimum beserta provinsinya, maksimum beserta provinsinya. n ditulis karena Gini desa hanya 37 (DKI tidak
   punya perdesaan) dan PDRB 2026 belum terbit.
2. Tabel di bagian paling atas Eksplorasi, mengikuti kontrol tahun tab ini. Satuan di kolom indikator, angka format
   Indonesia, rata kanan.
3. Klik baris tabel memilih indikator untuk histogram di sebelahnya; bawaan Gini total. Histogram memakai garis nilai
   nasional jika ada (Gini dan % miskin dari `nasional.csv`) dan garis median 38 provinsi, dengan keterangan bedanya.
4. Provinsi sorotan ditandai di histogram (penanda di sumbu X).
5. Satu kalimat di bawah tabel, dihitung dari data: indikator dengan sebaran relatif terlebar (koefisien variasi
   terbesar). Kalimat ini selaras dengan tabel kesenjangan di T01-007.

Tambahan dari plan 05 bagian 2 (menggantikan histogram di langkah 3 dan 4): dot plot satu titik per provinsi dengan garis nasional dan median berlabel; cara membaca "Satu titik adalah satu provinsi."

## Verifikasi
- Tahun 2026: mean, median, sd, min, max enam variabel sama dengan output "STATISTIK DESKRIPTIF 2026" script kelompok
  (dicek di `tests/test_analysis.R`).
- Tahun 2026: PDRB tampil n = 0 dengan keterangan "belum terbit", tanpa error.
- Gini desa: n = 37 di semua tahun.

## Di luar scope
Statistik deskriptif per wilayah (tercakup di strip plot T01-006).

## Hasil
describe() di R/analysis.R; tabel DT di bagian atas Eksplorasi (klik baris memilih indikator) dan dot plot di bawahnya dengan garis nasional dan median. Verifikasi: tes describe() lulus (rata-rata, median, simpangan baku 2026 sama dengan perhitungan dasar R); Gini Ratio desa n = 37; PDRB 2026 n = 0 tampil 'belum terbit' tanpa error; kalimat koefisien variasi 'penduduk miskin (0,62)'. Penyimpangan: tabel dan dot plot ditumpuk selebar halaman, bukan berdampingan 7/5, karena kolom minimum dan maksimum (nilai dan nama provinsi) terlipat empat baris di lebar 7/12.
