# T01-014: Deploy ke shinyapps.io

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | belum |
| Dependensi | T01-013, T01-016 |
| Estimasi | 45 menit |

## Tujuan
Dashboard online dengan link tetap yang dikirim ke grup untuk QR poster, paling lambat Jumat 4 Desember.

## Konteks
Pembuatan akun shinyapps.io dan penyalinan token dikerjakan user sendiri; agen tidak memasukkan token. Risiko `sf`
di server (plan induk bagian 5). Paket gratis: 25 jam aktif per bulan.

## Langkah
1. User membuat akun dan menjalankan `rsconnect::setAccountInfo()` dengan token dari dasbor shinyapps.io.
2. `rsconnect::deployApp("dashboard", appName = "ketimpangan-provinsi")` di akun `kelompok1-sid205` (plan induk
   bagian 6 nomor 2). Folder `tools/` dan `tests/` tidak ikut.
3. Buka link dari HP dan laptop lain; telusuri tiap tab sekali.
4. Kirim link ke grup.

Tambahan dari plan 07 bagian 2: ukur waktu pergantian input di versi online (target di bawah 1,5 detik setelah aktif) dan catat di `dashboard/tests/bukti/performa.md`.

## Verifikasi
- Link terbuka dari jaringan seluler di HP, semua tab tampil, peta tergambar.
- Log aplikasi di dasbor shinyapps.io tanpa error.

## Di luar scope
QR code dan poster (tugas Anggota C).

## Hasil
