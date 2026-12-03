# T06-012: Label dan angka kunci

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | T06-011 |
| Estimasi | 30 menit |

## Tujuan
Nama indikator di judul sama dengan chipnya, teks tab di tengah, dan angka kunci rapat dengan keterangan yang benar.

## Konteks
Plan 13 bagian 2 (P11) dan 3.10. User meminta perbaikan langsung di tengah pekerjaan T06-011.

## Langkah
1. `format.R`: nama pendek TPT menjadi "Pengangguran"; kaki halaman "pengangguran per Februari".
2. `theme.R`: teks tab rel `justify-content: center`; kolom angka kunci `max-content` dengan subgrid, angka rata tengah.
3. `key_figures()`: "<indikator> <provinsi> (tertinggi) dibanding <provinsi> (terendah)".

## Verifikasi
- Screenshot Overview 1366 dan 1024; ketiga tes lulus; overflow bersih.

## Di luar scope
Label chip lain ("Pengeluaran" tetap singkat di chip, lengkap di judul).

## Hasil
Selesai 4 Desember 2026.
- Judul "Pengangguran 2026", kalimat regresi dan baris Compare ikut berubah; kaki halaman "pengangguran per Februari".
- Tab rel rata tengah. Angka kunci: kolom angka selebar "7 dari 38", angka rata tengah, keterangan menyebut tertinggi
  dan terendah. Di bawah 1200 px tetap 2 x 2.
- `test_analysis.R`: ekspektasi kalimat regresi disesuaikan dari "TPT dan lama sekolah ..." menjadi "Pengangguran dan
  lama sekolah ...". Fungsinya hanya dipakai tes; isi kalimat tetap sama dengan laporan.
- Ketiga tes lulus; overflow bersih di tiga ukuran. Gambar laporan tidak diekspor ulang, jadi label TPT di gambar laporan
  tetap.
