# T04-002: Chip indikator dan penggeser tahun

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-001 |
| Estimasi | 1,5 jam |

## Tujuan
Indikator dipilih lewat chip berpadding; tahun dipilih lewat satu penggeser dengan tombol putar bawaan, di semua
halaman.

## Konteks
Plan 11 bagian 3.3. Kritik user 4 dan 5. Fungsi `play_years()` dan tombol Putar dibuang.

## Langkah
1. `chip_input()` di `shell.R` (radio dengan gaya chip), ganti `seg_input()` untuk indikator.
2. `year_input()`: `sliderInput()` dengan `step = 1`, `sep = ""`, `ticks` per tahun, `animate = animationOptions(1100)`.
3. Ganti di Ikhtisar, Bandingkan, Pola; buang `play_years()` dan tombol Putar.
4. Gaya penggeser dari palet (rel, pegangan, label tahun); tombol putar bawaan diberi gaya chrome yellow.

## Verifikasi
- Putar menjalankan 2024 sampai 2026 di tiap halaman (diamati di browser).
- Chip di HP turun baris, tidak ada strip geser.

## Di luar scope
Isi grafik.

## Hasil
Selesai 4 Desember 2026.
- `chip_input()` dan `year_input()` di `shell.R`; `seg_input()` dan `play_years()` sudah tidak ada.
- Penggeser tahun di Ikhtisar, Bandingkan, Pola dengan tombol bawaan "Putar"/"Jeda" berwarna chrome yellow.
- Diamati di browser 4 Desember: Putar dari 2024 berjalan 2024, 2025, 2026 di ketiga halaman.
- Penyimpangan: interval 1200 ms, bukan 1100, supaya animasi peta 450 ms selesai sebelum tahun berikutnya. Indikator
  tren di Bandingkan tetap dropdown kecil karena pilihannya ada di dalam lembar tren, bukan di kepala halaman; enam chip
  di sana akan memakan setengah lebar lembar.
