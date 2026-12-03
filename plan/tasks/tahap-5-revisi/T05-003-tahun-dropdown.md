# T05-003: Pemilih tahun dropdown

| Item | Nilai |
|---|---|
| Tahap | 5: revisi setelah preview 4 Desember |
| Status | selesai |
| Dependensi | T05-001 |
| Estimasi | 45 menit |

## Tujuan
Tahun dipilih lewat dropdown bergaya sama dengan "Cari provinsi" di Ikhtisar, Bandingkan, dan Pola.

## Konteks
Plan 12 bagian 3.3. Tombol Putar tetap ada di samping dropdown (jawaban user 4 Desember).

## Langkah
1. `year_input()` di `shell.R` diganti `selectInput()` (selectize) dengan tahun terbaru di atas.
2. Tombol Putar kuning di samping dropdown, dibuat dengan `actionButton` dan `invalidateLater` di R; tekan lagi untuk berhenti.
3. Gaya dropdown sama dengan kotak cari provinsi.
4. `test_server.R` menyesuaikan nilai input tahun.

## Verifikasi
- Ganti tahun di ketiga halaman mengubah semua grafik; kedua tes lulus.
- Putar berjalan 2024, 2025, 2026 di tiap halaman (diamati di browser).

## Di luar scope
Tata letak Ikhtisar (T05-002).

## Hasil
Selesai 4 Desember 2026.
- `year_input()`: `selectizeInput` tahun terbaru di atas, bergaya sama dengan kotak cari provinsi, ditambah tombol
  "Putar" kuning. `year_player()` di `shell.R` memutar tahun dari R dengan `invalidateLater(1200)`; label menjadi "Jeda"
  saat berjalan dan menekannya menghentikan putaran.
- Diamati di browser: Putar di Ikhtisar, Bandingkan, Pola berjalan 2024, 2025, 2026 lalu berhenti dan label kembali
  "Putar".
- `test_server.R` menekan Putar, menunggu putaran selesai (`session$elapse`), memulai lagi dan menjeda, di ketiga
  halaman.
