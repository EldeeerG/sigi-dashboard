# T01-013: Uji seluruh kontrol

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | dikerjakan (sisa: layar 1280x720 dan 1024x768, uji keterbacaan, ukur piksel oranye) |
| Dependensi | T01-005 sampai T01-012, T01-015 |
| Estimasi | 1 jam |

## Tujuan
Bukti bahwa setiap kontrol di setiap tab berjalan tanpa error, sebelum deploy.

## Konteks
Syarat penilaian: "harus bisa dijalankan tanpa error". Pakai skill `agent-verify`: jalankan app sungguhan dan
simpan bukti di project.

## Langkah
1. Jalankan app lokal dan buka di browser pane.
2. Telusuri semua kombinasi: Peta 9 variabel x 3 tahun; Eksplorasi 3 tahun dan beberapa pasangan X/Y; Analisis 3 tahun
   dan k 2 sampai 6; Profil semua 38 provinsi (bisa lewat skrip yang mengganti input); Data filter dan unduh.
3. Pantau konsol R dan konsol browser selama pengujian.
4. Uji tampilan HP 375x812.
5. Pemeriksaan teks sesuai plan 03 bagian 7.
6. Catat daftar bug, perbaiki, ulangi.

Tambahan dari plan 04 bagian 3 dan 5: ulangi penelusuran dengan Wi-Fi mati, semua tab harus tampil lengkap; cetak daftar angka resmi dari `tests/test_analysis.R` ke `dashboard/tests/bukti/angka-resmi.txt` untuk dikirim ke grup.

Tambahan dari plan 05 bagian 4: uji keterbacaan lima detik untuk lima grafik, hasil di `dashboard/tests/bukti/uji-keterbacaan.md`.

Tambahan dari plan 06 bagian 5: ukur screenshot 1366 x 768 dengan R (`png::readPNG`): piksel oranye di bawah 10% per tab, saturasi latar di bawah 0,15; periksa label bertabrakan atau terpotong di desktop dan HP.

Catatan dari plan 07: pengukuran performa dan uji semua kombinasi input dipindah ke T01-016.

## Verifikasi
- Log konsol R tanpa error atau warning merah, disimpan di `dashboard/tests/bukti/`.
- Screenshot tiap tab di desktop dan HP di `dashboard/tests/bukti/`.
- `tests/test_analysis.R` masih lulus.

## Di luar scope
Uji di shinyapps.io (T01-014).

## Hasil
Kemajuan 3 Desember: semua tab dibuka di 1366x768 tanpa error konsol; screenshot di dashboard/tests/bukti/ (01-11); tampilan HP 375x812 diperiksa untuk kerangka. Bug yang ditemukan dan diperbaiki: legenda menutupi Jawa, select terpotong, label garis nasional bertabrakan, label tren bertumpuk, baris NA hilang dari ranking, notasi ilmiah di tabel koefisien, CSS lama tersaji dari cache saat autoreload (perlu restart setelah mengubah tema). Sisa: tampilan proyektor, uji keterbacaan dengan Anggota B/Anggota C, pengukuran piksel oranye dan saturasi latar dengan png::readPNG, pemeriksaan teks dengan humanizer.
