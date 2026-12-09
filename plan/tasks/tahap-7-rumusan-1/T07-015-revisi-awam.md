# T07-015: Revisi untuk pembaca awam

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 2 jam |

## Tujuan
Dashboard bisa dibaca pengunjung awam tanpa penjelasan lisan, sesuai tanggapan kelompok 9 Desember 2026.

## Konteks
Tanggapan kelompok berisi 11 butir; dicek ke kode dan keputusan pada 9 Desember. Butir 4 (legenda Compare) sudah ada
di `page_bandingkan.R:109`, jadi tidak dikerjakan. Butir 3 dan 6 membalik keputusan T07-008 dan plan 12 (3.5) atas
persetujuan user. Kode .R ikut dikumpulkan 9 Desember pukul 21.00, jadi task ini selesai sebelum itu.

## Langkah
1. Koefisien regresi di tooltip dan daftar Patterns ditulis per Rp1 juta untuk pengeluaran, bukan "+0,0000" (butir 8).
2. Kartu "Makmur tapi timpang": "pemerataan pengeluaran", bukan "pendapatan" (butir 9).
3. Peta Overview dan peta klaster: legenda diberi tulisan "lebih merata" dan "lebih timpang", keterangan skala
   2024-2026, dan satu kalimat "Gini Ratio: 0 merata, 1 timpang" (butir 1 dan 2).
4. Tren Overview: 38 garis abu-abu tipis, Indonesia tetap tegas, provinsi pilihan vermilion, garis menyala saat
   disorot, petunjuk "Klik garis untuk melihat satu provinsi" (butir 3). Bump chart sepuluh provinsi tetap berwarna.
5. "Bila faktor lain sama" menjadi "Faktor yang berkaitan dengan ketimpangan"; tombol "Kelompok" menjadi "Tipe
   provinsi" (butir 5).
6. Menu: Ringkasan, Bandingkan, Pola, Tipe Provinsi (butir 6).
7. Tombol "Unduh data (CSV)" di Ringkasan, berisi `data_bersih.csv` (butir 7).
8. Profil klaster: nilai mendekati rata-rata diberi label "≈ rata-rata" (butir 10).
9. Grafik per pulau di Pola: selang kepercayaan 95% rata-rata tiap pulau (butir 11).
10. Tes (`test_analysis.R`, `test_server.R`, `series_check.R`, `overflow_check.R` tiga ukuran), deploy ulang, cek
    online.
11. Laporan: nama menu di Bab 3, Bab 4, Lampiran 1; screenshot dashboard diambil ulang; Word dibangun ulang dan
    diunggah ulang ke Drive.

## Verifikasi
- Ketiga tes lulus, tanpa luapan di 1366, 1024, 375 px; screenshot tiap halaman sesudah perubahan.
- Tooltip pengeluaran menampilkan +0,015 per Rp1 juta; legenda peta menampilkan kedua kata; berkas unduhan berisi 114
  baris.

## Di luar scope
Penjelasan metode di dashboard; perubahan analisis.

## Hasil
Selesai 9 Desember 2026.
- Koefisien per langkah yang bisa dibayangkan (`coef_text()`): pengeluaran +0,015 per Rp1 juta, penduduk miskin +0,006
  per 1 poin persen. Kartu klaster: "pemerataan pengeluaran". Judul "Faktor yang berkaitan dengan ketimpangan", tombol
  "Tipe provinsi", menu Ringkasan, Bandingkan, Pola, Tipe Provinsi; judul halaman klaster "Tiga tipe provinsi".
- Kalimat di bawah peta: arti 0 dan 1, makin gelap makin timpang (atau makin tinggi untuk indikator lain), skala sama
  2024-2026. Tren Ringkasan: garis abu-abu yang berwarna saat disorot, petunjuk klik di bawahnya.
- Tombol "Unduh data (CSV)" di tampilan Tabel: 115 baris (header dan 114 data), dicek lokal dan online.
- Profil klaster: label "≈ rata-rata" bila |z| < 0,15 (dua sifat klaster Lebih merata). Grafik per pulau: garis
  selang kepercayaan 95% tiap rata-rata, angkanya di tooltip.
- Penyimpangan: tombol unduh semula tidak berfungsi (menyajikan halaman, bukan CSV) karena tampilan Tabel tersembunyi
  saat halaman dibuka; diperbaiki dengan `suspendWhenHidden = FALSE`.
- `test_analysis.R` 15 dari 15, `test_server.R` 2854 keluaran tanpa gagal, `series_check.R` 14 dari 14, tanpa luapan di
  1366, 1024, 375 px. Deploy: log putus menunggu status (timeout jaringan), tetapi versi baru terbukti tayang online
  tanpa error output.
- Laporan: nama menu di Tabel 4.8 dan Gambar 4.12-4.15, screenshot baru, logo UNAIR di halaman judul (atas permintaan
  user, 6,5 cm); Word baru diunggah ke Drive, berkas lama diberi nama "(lama, 8 Des)".
