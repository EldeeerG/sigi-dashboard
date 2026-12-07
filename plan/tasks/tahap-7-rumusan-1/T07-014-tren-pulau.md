# T07-014: Tren Gini Ratio per pulau

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1 jam |

## Tujuan
Patterns menampilkan tren rata-rata Gini Ratio tiap pulau 2024 sampai 2026, dengan judul temuan yang dihitung dari data.

## Konteks
Tanggapan kelompok 7 Desember 2026: progress report menyebut tren per wilayah ("Gini turun di semua 6 wilayah"), tetapi
SIGI belum menampilkannya. Dicek dari `data_bersih.csv`: rata-rata provinsi turun dari 2024 ke 2026 di keenam pulau,
tetapi tidak tiap tahun (Maluku-Papua 0,352, 0,354, 0,342; Bali-Nusa Tenggara 0,346, 0,346, 0,340). Dashboard sudah
dibekukan Minggu 6 Desember; task ini pengecualian atas permintaan user.

## Langkah
1. Fungsi rata-rata Gini Ratio per pulau per tahun di `analysis.R`, dengan tes di `test_analysis.R`.
2. Lembar baru di Patterns, di samping "Sepuluh provinsi paling timpang": satu garis per pulau dengan warna pulau
   (`island_colors()`), garis Indonesia (BPS) memakai gaya garis acuan, label pulau di ujung kanan. Judul dihitung,
   misalnya "Rata-rata Gini Ratio turun di 6 pulau, 2024 ke 2026". Tooltip menyebut "rata-rata provinsi".
3. Klik garis pulau menyaring scatter, sama seperti lembar sebaran per pulau dan kota-desa. Grafik digambar ulang utuh
   (`dispose = TRUE`) karena tidak bergerak antartahun.
4. Output baru masuk `test_server.R` dan daftar `suspendWhenHidden = FALSE` di `app.R`.

## Verifikasi
- Angka di tes sama dengan Konteks (Jawa 0,395 ke 0,382; Maluku-Papua naik di 2025).
- `test_analysis.R`, `test_server.R`, `tools/series_check.R` lulus; `tools/overflow_check.R` bersih di 1366, 1024, 375 px;
  screenshot lembar baru di `dashboard/tests/bukti/`.
- Deploy ulang ke sigi-id, dicek online, commit dan push.

## Di luar scope
Tren per pulau untuk indikator selain Gini Ratio; pilihan tahun pada lembar ini.

## Hasil
Selesai 7 Desember 2026.
- `gini_by_island()` di `analysis.R` dengan tes (Jawa 0,395 ke 0,382; Maluku-Papua 0,352, 0,354, 0,342; keenam pulau
  turun 2024 ke 2026). `test_analysis.R` 15 dari 15 lulus.
- Lembar "Rata-rata Gini Ratio provinsi turun di keenam pulau, 2024 ke 2026" di Patterns: enam garis warna pulau, garis
  Indonesia (BPS) bergaya garis acuan, nama pulau di ujung kanan, tooltip menyebut "rata-rata provinsi". Klik garis
  pulau menyaring scatter dan memudarkan pulau lain di grafik ini dan di kota-desa; klik kedua membatalkan. Dicek
  dengan klik mouse di browser.
- Penyimpangan: "Sepuluh provinsi paling timpang" tidak lagi selebar halaman, tetapi berbagi baris dengan lembar baru
  (3:2) di layar lebar, supaya tidak ada lembar yang berdiri sendiri dengan ruang kosong di sampingnya. Di bawah 1200 px
  keduanya bertumpuk seperti sebelumnya.
- `test_server.R` 2798 output, 0 gagal; `tools/series_check.R` 14 dari 14; `tools/overflow_check.R` bersih di 1366,
  1024, 375 px. Bukti: `dashboard/tests/bukti/tahap7/T07-014-1366-pola.png` dan `T07-014-375-pola.png`.
- Deploy ulang ke sigi-id; dicek online: judul dan tujuh seri tampil, tanpa error output.
- `docs/decisions.md` ditambah satu entri.
- Pekerja: semua langkah oleh Direktur, tanpa subagen.
