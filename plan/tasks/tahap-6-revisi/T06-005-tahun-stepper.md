# T06-005: Pemilih tahun ketik dan tombol

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1 jam |

## Tujuan
Tahun bisa diketik dan dinaikkan atau diturunkan dengan tombol, di Overview, Compare, dan Patterns.

## Konteks
Plan 13 bagian 3.4; dua segitiga bertumpuk di dalam kotak tahun, di tempat ikon panah dropdown (jawaban user 4 Desember).

## Langkah
1. `year_input()`: kotak angka (`numericInput`) dengan dua tombol segitiga bertumpuk di sisi kanan dalam kotak (atas naik, bawah turun), lalu Putar. Spinner bawaan browser disembunyikan.
2. Server: tombol mengubah tahun satu langkah dan tidak aktif di ujung; ketikan di luar rentang kembali ke tahun terdekat.
3. `year_player()` tetap bekerja dengan input baru.
4. `test_server.R` menekan tombol naik-turun dan mengetik tahun di luar rentang.

## Verifikasi
- Diamati di browser: tombol, ketikan, dan Putar di ketiga halaman; kedua tes lulus.

## Di luar scope
Tata letak kontrol lain.

## Hasil
Selesai 4 Desember 2026.
- `year_input()`: `numericInput` bergaya kotak cari provinsi, spinner browser disembunyikan, dua segitiga CSS bertumpuk di
  sisi kanan dalam kotak, lalu tombol Putar.
- `year_control()` menggantikan `year_player()` dan mengembalikan tahun sebagai reactive. Segitiga melangkah satu tahun
  dan nonaktif di ujung (`updateActionButton(disabled = )`, Shiny 1.14). Ketikan di luar data menempel ke tahun
  terdekat; ketikan kurang dari empat angka atau kosong membuat halaman tetap di tahun terakhir. Panah keyboard di kotak
  angka juga melangkah satu tahun (bawaan browser).
- Diamati di browser: turun 2026 ke 2024 (segitiga bawah nonaktif), naik ke 2025, ketik 1999 menjadi 2024, ketik 2031
  menjadi 2026, ketik "20" tidak mengubah halaman, Putar dari 2025 berjalan 2025 lalu 2026.
- `test_server.R` menekan segitiga melewati kedua ujung dan mengetik 20, 1999, 2031, 2024,6, kosong; 2672 output, 0
  gagal.
- Catatan: ketikan setengah jadi tetap terlihat di kotak sampai diselesaikan, karena R tidak tahu kapan kotak ditinggalkan
  tanpa JavaScript tambahan; halaman tetap menampilkan tahun terakhir yang sah.
- Tambahan: tombol zoom diratakan dengan chip tampilan (margin bawah grup radio).
