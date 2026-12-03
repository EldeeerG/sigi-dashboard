# T04-009: Deploy

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | dikerjakan (menunggu akun sigi) |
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
