# T04-006: Bandingkan dan Kelompok

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-003 |
| Estimasi | 1,5 jam |

## Tujuan
Provinsi pilihan selalu vermilion dan urutan pilihan dipertahankan; Indonesia tersedia sebagai pembanding; anggota
kelompok bisa diklik; nama kelompok mengikuti keputusan user.

## Konteks
Plan 11 bagian 3.4 dan 3.7; temuan A8, A9; pertanyaan terbuka 2.

## Langkah
1. Bandingkan: urutan provinsi mengikuti urutan dipilih; vermilion untuk provinsi pilihan global.
2. Indonesia sebagai garis pembanding di tren dan penanda di grafik posisi.
3. Kelompok: anggota sebagai chip (actionLink) yang memilih provinsi.
4. Nama kelompok baru di `analysis.R` (`CLUSTER_NAMES`), precompute ulang, tes, gambar laporan.

## Verifikasi
- Tes server dan analisis lulus; klik chip anggota memilih provinsi.

## Di luar scope
Metode klaster.

## Hasil
Selesai 4 Desember 2026.
- Warna pembanding mengikuti urutan pilihan; vermilion hanya untuk provinsi pilihan global.
- Indonesia sebagai garis di tren dan belah ketupat di grafik posisi.
- Kelompok: lembar per kelompok dengan tombol "Sorot di peta" dan anggota sebagai chip yang memilih provinsi (38
  observer, diuji di `test_server.R`).
- Nama kelompok baru di `CLUSTER_NAMES`, precompute ulang, gambar laporan diekspor ulang ke `figures/`.
- Tambahan dari tinjauan: teks tombol di atas ungu memakai warna leaf (kontras sebelumnya 2,6:1).
