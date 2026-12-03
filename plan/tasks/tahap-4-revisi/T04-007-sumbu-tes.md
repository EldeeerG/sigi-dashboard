# T04-007: Angka sumbu, tanda sibuk, tes input baru

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-004 sampai T04-006 |
| Estimasi | 1 jam |

## Tujuan
Grafik punya skala yang terbaca sesuai keputusan pertanyaan terbuka 3; tanda sibuk saat grafik dihitung; tes server
mencakup semua input baru.

## Konteks
Plan 11 bagian 3.7, temuan A5 dan A10.

## Langkah
1. Angka sumbu sesuai keputusan (formatter atau garis acuan).
2. `useBusyIndicators()` di halaman.
3. `test_server.R`: tampilan Ikhtisar, X/Y/warna Pola, penggeser tahun, tombol kembali ke Indonesia, chip anggota.

## Verifikasi
- Kedua tes lulus.

## Di luar scope
Fitur baru.

## Hasil
Selesai 4 Desember 2026.
- `AXIS_NUMBER` di `reference.R`: satu formatter JavaScript untuk angka sumbu berformat Indonesia, sesuai izin user.
- `useBusyIndicators()` di `app.R`.
- `test_server.R` ditulis ulang: semua indikator, tahun, tampilan, langkah zoom, setiap jalan masuk provinsi (cari,
  peta, urutan, tren, tabel, posisi, scatter, pulau, bump, peta kelompok, chip anggota) dan tombol kembali, semua
  pasangan X dan Y dengan dua pewarnaan dan garis tren nyala/mati, filter pulau dua kali klik, sorot kelompok.
- Hasil: `test_analysis.R` lulus; `test_server.R` 2649 output, 0 gagal.
