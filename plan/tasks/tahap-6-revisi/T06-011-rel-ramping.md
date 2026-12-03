# T06-011: Rel lebih ramping

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 30 menit |

## Tujuan
Rel 216 px, sehingga tab tidak menyisakan ruang kosong besar di kanan teksnya.

## Konteks
Plan 13 bagian 2 (P10) dan 3.9. User meminta perbaikan langsung ("Perbaiki ini") dan memilih rel yang lebih ramping.
Lebar diatur di `rail()` (`shell.R`), jarak tab di `theme.R`.

## Langkah
1. `rail()`: `width = 216`.
2. Periksa merek, tab, blok Indonesia, blok provinsi pilihan, dan tombol kembali; lipat teks yang tidak muat dengan rapi.
3. Perbarui DESIGN.md dan surface brief (lebar rel).

## Verifikasi
- Screenshot rel di 1366 dan 1024 untuk Indonesia dan dengan provinsi terpilih (nama panjang); `tools/overflow_check.R`
  bersih di tiga ukuran.

## Di luar scope
Isi rel.

## Hasil
Selesai 4 Desember 2026.
- `rail()` 216 px; jarak kiri-kanan tetap 24 px.
- Blok Indonesia: angka, label, dan perubahan bertumpuk, karena "penduduk miskin" terpotong di samping angka pada rel yang
  lebih sempit. Blok provinsi pilihan memakai `short_name()` ("Kep. Bangka Belitung" satu baris). Tombol kembali tetap
  dua baris, rata tengah.
- DESIGN.md dan surface brief menyebut 216 px. Overflow bersih di tiga ukuran; `test_server.R` 2672 output, 0 gagal;
  `tools/series_check.R` 14 dari 14.
