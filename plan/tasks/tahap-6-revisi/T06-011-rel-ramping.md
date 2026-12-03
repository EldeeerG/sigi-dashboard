# T06-011: Rel lebih ramping

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | dikerjakan |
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
