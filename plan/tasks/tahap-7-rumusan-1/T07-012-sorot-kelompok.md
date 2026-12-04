# T07-012: Tombol sorot kelompok bisa dibatalkan

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 15 menit |

## Tujuan
Pengunjung tahu cara menghapus sorotan kelompok di peta Clusters.

## Konteks
Plan 14 bagian 3.4. User bertanya cara kembali ke peta tanpa sorotan. Menekan "Sorot di peta" sekali lagi sudah
menghapus sorotan, tetapi labelnya tidak berubah.

## Langkah
1. Saat sebuah kelompok disorot, tombolnya bertuliskan "Hapus sorotan"; yang lain tetap "Sorot di peta".
2. Tombol kelompok aktif dan chip provinsi terpilih berwarna lain dari keadaan biasa (permintaan user berikutnya); chip
   provinsi terpilih bisa ditekan lagi untuk kembali ke Indonesia.

## Verifikasi
- Diamati di browser: tekan kelompok 2, labelnya "Hapus sorotan"; tekan lagi, semua kembali "Sorot di peta".

## Di luar scope
Klik provinsi di peta (sudah bisa dibatalkan dengan klik kedua, T07-009).

## Hasil
Selesai 4 Desember 2026.
- Tombol kelompok dan chip anggota dirender server (`uiOutput`) sehingga yang aktif mendapat kelas `is-on`: tombol
  kelompok berlatar tinta dengan teks terang dan label "Hapus sorotan"; chip provinsi terpilih berlatar tinta dengan tepi
  vermilion, warna penanda provinsi pilihan di seluruh situs. Chip terpilih memakai `toggle_province()`.
- Penyimpangan: versi pertama hanya mengganti label lewat `updateActionButton()`; diganti render server karena kelas
  tombol tidak bisa diubah dari R tanpa JavaScript.
- Diamati di browser (screenshot Clusters dengan kelompok pertama disorot dan Nusa Tenggara Timur terpilih); tes server
  dan cek browser dijalankan ulang sebelum deploy.
