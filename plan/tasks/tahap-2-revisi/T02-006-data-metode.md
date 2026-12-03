# T02-006: Data dan metode

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | T02-001 |
| Estimasi | 45 menit |

## Tujuan
Halaman rujukan memakai reactable dan tidak memuat identitas kelompok.

## Konteks
Plan 08 bagian 4.

## Langkah
1. Tabel data reactable dengan filter tahun dan wilayah, format angka Indonesia, unduh CSV.
2. Hapus bagian Penyusun.
3. Tahap pengolahan, metode, istilah, sumber, batasan tetap.

## Verifikasi
- Unduh CSV sesuai filter; tidak ada nama atau NIM di halaman.

## Di luar scope
Isi laporan.

## Hasil
Selesai 3 Des 2026.

- Tabel data reactable dengan filter tahun dan wilayah, format angka Indonesia, halaman 15 baris, dan unduh CSV;
  semuanya dikerjakan bersama T02-002. Bagian Penyusun sudah tidak ada. Tahap pengolahan, metode, istilah, serta sumber
  dan batasan tetap.
- Verifikasi: unduhan dengan filter 2025 dan Jawa berisi 6 baris (enam provinsi Jawa) dengan nama kolom yang mudah
  dibaca; grep "NIM|Kelompok 1|SID205|Penyusun|mata kuliah" di dashboard/R dan app.R kosong.

Penyimpangan dari plan: tidak ada. CSV unduhan memakai titik desimal (bukan koma seperti di layar) supaya bisa langsung
dibaca Excel dan R.
