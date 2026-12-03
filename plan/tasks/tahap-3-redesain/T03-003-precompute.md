# T03-003: Precompute analisis ke CSV

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1,5 jam |

## Tujuan
Semua hasil yang dibutuhkan empat halaman baru dihitung sekali oleh skrip dan disimpan sebagai CSV, sehingga app tidak
menghitung apa pun saat start.

## Konteks
Plan 09 bagian 3.1. Start sekarang 5,7 detik karena analisis, sebaran label peta, dan font dihitung saat start. File
yang dikumpulkan hanya `.R` dan `.csv`, jadi hasil disimpan sebagai CSV.

## Langkah
1. Ukur bagian mana dari start yang paling lama.
2. `tools/precompute.R`: tulis ke `dashboard/data/olahan/`:
   - `batas_sederhana.csv`: geometri 38 provinsi disederhanakan `rmapshaper::ms_simplify(keep = 0.1)`, WKT.
   - `klaster.csv`: anggota dan profil z-score tiga klaster 2026, dengan nama klaster.
   - `anova.csv`: rata-rata per wilayah, F, p, dan pasangan Tukey yang signifikan per tahun.
   - `regresi.csv`: koefisien, p, dan R² per tahun.
   - `korelasi.csv`: matriks korelasi indikator per tahun, dengan p.
3. Fungsi baca di `R/data.R`; nilai yang sama dipakai di semua halaman.
4. Tes di `tests/test_analysis.R`: isi tiap CSV sama dengan hitungan ulang dari `data_bersih.csv`.

## Verifikasi
- `Rscript tools/precompute.R` menulis lima file; tes kesamaan lulus.
- Angka kunci tetap: F = 4,79 (p = 0,002) 2026, R² = 0,39, klaster 6, 8, 24.

## Di luar scope
Menyambungkan CSV ke halaman (T03-005 sampai T03-009).

## Hasil
Selesai 3 Desember 2026.

- Waktu start lama per bagian: memuat paket 2,36 detik, batas wilayah dengan `sf` 0,75 detik, analisis sekitar
  0,6 detik. Pengukuran paket baru menemukan mapgl butuh 5,4 detik karena `terra`, sehingga peta pindah ke echarts
  (plan 10).
- `tools/precompute.R` menulis tujuh file ke `dashboard/data/olahan/`: `batas_sederhana.csv` (49 KB, GeoJSON per
  provinsi), `anova.csv`, `anova_pasangan.csv`, `regresi.csv`, `korelasi.csv`, `klaster.csv`, `klaster_profil.csv`.
- `R/data.R`: `load_olahan()` membaca semuanya, `map_geojson()` menyusun satu FeatureCollection tanpa `sf`. Baca dan
  susun: 0,07 detik, dibanding sekitar 1,4 detik untuk batas wilayah dan analisis sebelumnya.
- `test_analysis.R`: tes baru (44 pemeriksaan) membandingkan isi CSV dengan hitungan ulang untuk 2024 sampai 2026;
  semua tes lulus. F 2026 = 4,79, klaster 6, 8, 24.

Penyimpangan dari plan:
- Tujuh file, bukan lima: pasangan Tukey dan profil klaster dipisah supaya tiap CSV satu bentuk tabel.
- Geometri disimpan sebagai GeoJSON per provinsi, bukan WKT, supaya app tidak perlu `sf` (plan 10).
