# T04-009: Deploy

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-008, T05-007, T06-007 |
| Estimasi | 45 menit |

## Tujuan
App online di shinyapps.io dengan nama baru, menggantikan T03-012.

## Konteks
Akun shinyapps.io baru bernama `sigi` (dibuat user), link `sigi.shinyapps.io/indonesia`; token dimasukkan user sendiri
lewat `rsconnect::setAccountInfo()`.

## Langkah
1. Jalankan `test_server.R` untuk mengisi cache; buang folder cache versi lama.
2. `rsconnect::deployApp(appName = "indonesia")` ke akun `sigi` (atau varian terdekat yang tersedia).
3. Buka link di HP dan laptop; kirim link ke grup untuk QR poster.

## Verifikasi
- Link terbuka dari jaringan lain.

## Di luar scope
Persiapan demo (T01-017).

## Hasil
Selesai 4 Desember 2026. Link publik: https://sigi-id.shinyapps.io/indonesia/
- Penyimpangan: nama akun `sigi` sudah dipakai orang lain di shinyapps.io, jadi akunnya `sigi-id` (cadangan yang sudah
  disebut di plan 11). Link di README, AGENTS.md, PRODUCT.md, brief desain, dan memori project diperbarui; plan lama
  tidak diubah.
- Token dimasukkan user sendiri lewat `rsconnect::setAccountInfo()`.
- Sebelum deploy: `test_server.R` mengisi cache kode terbaru, 124 folder cache versi lama dihapus, dan
  `dashboard/.rscignore` mengeluarkan folder tes (sekitar 15 MB screenshot) dari paket deploy.
- Deploy pertama berhenti setelah "Creating content on server" tanpa mengunggah paket (app berstatus pending, link 404).
  Deploy kedua dengan log lengkap berhasil: paket dipasang, instance dijalankan, "Successfully deployed".
- Verifikasi online: link membalas 200 (7,4 detik saat server dibangunkan, 2,3 detik berikutnya); screenshot keempat
  halaman dan Overview dengan Bali terpilih di `dashboard/tests/bukti/online/`; tidak ada galat output.
- Belum: tes di laptop demo tanpa internet, dan rekaman layar cadangan 2 sampai 3 menit (tugas Orang A di panduan tim).
