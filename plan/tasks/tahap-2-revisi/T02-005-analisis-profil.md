# T02-005: Analisis dan Profil provinsi

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | T02-002 |
| Estimasi | 1,5 jam |

## Tujuan
Analisis dan Profil provinsi memakai ggiraph dan reactable, tanpa teks redundan.

## Konteks
Plan 08 bagian 4 dan 5.

## Langkah
1. Analisis: ANOVA, regresi, klaster dengan grafik ggiraph dan tabel reactable; accordion asumsi dan kekokohan tetap.
2. Profil: tabel reactable dengan nilai, posisi (garis rentang), peringkat, tren kecil; tanpa kolom kata median.

## Verifikasi
- test_server.R lulus untuk semua tahun, k, dan 39 pilihan provinsi.

## Di luar scope
Perubahan metode analisis.

## Hasil
Selesai 3 Des 2026.

- Analisis: ANOVA, regresi, dan klaster memakai grafik ggiraph dan tabel reactable sejak T02-002; accordion
  pemeriksaan asumsi dan kekokohan tetap. Koefisien regresi kini tanpa nol di belakang (0,00598, bukan 0,0059800),
  dan paragraf catatan regresi diberi jarak dari caption tabel.
- Profil: tabel reactable berisi nilai 2026, posisi di antara 38 provinsi (garis rentang, median, titik provinsi),
  peringkat, dan tren kecil 2024-2026, tanpa kolom kata median. Dua grafik tren besar tetap.
- Verifikasi: test_server.R 1642 output, 0 gagal (semua tahun, k 2-6, dan 39 pilihan sorotan); cek visual 1366x768
  pada Analisis (regresi) dan Profil (Papua Tengah).

Penyimpangan dari plan:
- Pilihan "Provinsi" di halaman Profil dihapus. Pilihan itu hanya menyalin "Cari provinsi" di rel dua arah, jadi
  ada dua kontrol untuk satu nilai. Provinsi sekarang hanya dipilih di rel (di layar sempit lewat tombol menu).
- Parameter `how_to_read` di `chart_block()` dan gaya `.block-read` dihapus karena tidak ada lagi baris cara membaca.
