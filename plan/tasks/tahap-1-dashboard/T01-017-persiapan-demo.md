# T01-017: Persiapan demo dan pembekuan

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | belum |
| Dependensi | T01-014, T01-016 |
| Estimasi | 45 menit |

## Tujuan
Demo bisa dijalankan dengan satu skrip, punya dua cadangan, dan versi yang dibekukan tercatat.

## Konteks
Plan 07 bagian 5 dan 6. Pembekuan Minggu 6 Desember siang (Panduan Tim). Rekaman layar dibuat user sendiri pada
Senin 7.

## Langkah
1. `dashboard/jalankan.R`: periksa semua paket terpasang (berhenti dengan nama paket yang kurang), lalu
   `shiny::runApp(port = 8765, launch.browser = TRUE)`.
2. `dashboard/tests/bukti/checklist-demo.md`: daftar periksa plan 07 bagian 5, siap dicetak.
3. Saat pembekuan: jalankan `tests/test_analysis.R` dan `tests/test_server.R`, tulis `sessionInfo()` ke
   `dashboard/tests/bukti/versi.txt`, deploy terakhir dari folder yang dibekukan.
4. Tambahkan bagian cara menjalankan ke `README.md` di folder `dashboard/` (paket yang perlu dipasang, perintah
   menjalankan), untuk dosen yang menjalankan dari file yang dikumpulkan.

## Verifikasi
- `Rscript dashboard/jalankan.R` dari sesi baru membuka app di browser.
- Mengganti nama satu paket di daftar pemeriksaan membuat skrip berhenti dengan pesan yang menyebut paket itu
  (dikembalikan setelah dicoba).
- `versi.txt` ada dan tanggalnya sama dengan pembekuan.

## Di luar scope
Rekaman layar dan latihan demo (dikerjakan user).

## Hasil
