# T01-003: Fungsi analisis dan tes angka

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-001 |
| Estimasi | 1,5 jam |

## Tujuan
`dashboard/R/analysis.R` berisi fungsi murni yang menghasilkan semua angka dashboard, dan
`dashboard/tests/test_analysis.R` membuktikan angkanya sama dengan progress report.

## Konteks
Plan induk bagian 3.3: semua analisis dihitung ulang dari `data_bersih.csv`, dengan cara yang sama persis dengan
script kelompok `preprocessing data SDGs 10.R`. Fungsi tidak menyentuh UI atau file, supaya bisa dites tanpa
menjalankan app.

## Langkah
1. `load_data(path)`: baca CSV, ubah `tahun`, `wilayah` (urutan level seperti script kelompok), `jawa` ke factor.
2. `describe(data, year)`: statistik deskriptif per indikator (rincian di T01-015).
3. `gap_table(data, year)`: tertinggi, terendah, dan rasio untuk Gini, % miskin, pengeluaran per kapita, lama sekolah,
   IPM, TPT.
4. `anova_region(data, year)`: F, p, Shapiro p residual, Bartlett p, tabel Tukey yang p < 0,05.
5. `regression(data, year)`: koefisien, p, R², adjusted R², VIF, Shapiro p residual. Variabel: % miskin, TPT, lama
   sekolah, pengeluaran per kapita.
6. `cluster(data, year, k)`: z-score lima variabel, `set.seed(123)`, `kmeans(nstart = 25)`, kembalikan anggota,
   profil rata-rata asli, dan WSS untuk k = 1 sampai 8.
7. `label_clusters(profile)`: untuk k = 3, beri nama dari profil: % miskin tertinggi = klaster pertama; dari dua sisanya,
   pengeluaran tertinggi = klaster kedua; sisanya = klaster ketiga. Teks nama mengikuti plan 03 bagian 6.
8. `paradox(data)`: provinsi dengan % miskin turun tetapi Gini naik dari 2025 ke 2026.
9. `interpret_*()`: satu kalimat bahasa Indonesia dari hasil ANOVA dan regresi, dengan angka yang dibulatkan.
10. Tes dengan `testthat`, atau `stopifnot` jika `testthat` belum terpasang.

Tambahan dari plan 04 bagian 1 dan 6: `cor_test()` (r dan p), `silhouette_by_k()`, `robustness()` (ANOVA tiga tahun, Kruskal-Wallis, regresi tiga tahun dan tanpa DKI Jakarta, Cook's distance). Tes menambah: r = 0,17 dengan p = 0,31; silhouette k = 2 0,359 dan k = 3 0,288; regresi tanpa DKI R² 0,30. Estimasi naik 45 menit.

## Verifikasi
`Rscript dashboard/tests/test_analysis.R` lulus dengan cek berikut (tahun 2026):
- Rasio % miskin 8,8; Gini 2,0; pengeluaran 3,6.
- ANOVA F = 4,79 dan p = 0,002 (dibulatkan); Shapiro 0,53; Bartlett 0,61.
- Regresi R² 0,39, adjusted 0,31; % miskin dan pengeluaran p < 0,001.
- k = 3 menghasilkan ukuran 6, 8, 24 dengan nama sesuai anggota di progress report (NTT dan lima provinsi Papua
  = klaster pertama).
- Paradoks: enam provinsi yang sama dengan progress report.
- Statistik deskriptif 2026 sama dengan output script kelompok (lihat T01-015).

## Di luar scope
Tampilan hasil (T01-008, T01-009).

## Hasil
dashboard/R/format.R (format angka Indonesia, metadata indikator, nama provinsi), dashboard/R/data.R (baca file, pemetaan nama BIG), dashboard/R/analysis.R (fungsi murni dan kalimat), dashboard/tests/test_analysis.R. Verifikasi: 83 cek testthat lulus; semua angka plan 03-05 cocok (rasio 8,8/2,0/3,6; F(5; 32) = 4,79 p = 0,002; Shapiro 0,53; Bartlett 0,61; R² 0,39/0,31; efek 0,006 dan 0,015; beta 0,75/0,77/0,14/0,03; tanpa DKI R² 0,30; klaster 6/8/24 dengan anggota sama; silhouette 0,359/0,288; r = 0,17 p = 0,31; enam provinsi paradoks). Daftar angka resmi tercetak di akhir tes. Penyimpangan: fungsi dibagi ke tiga file (format, data, analysis) supaya I/O terpisah dari logika; label_clusters digabung ke cluster() supaya nomor klaster tidak bergantung pada urutan acak kmeans; paradox diberi nama poverty_down_gini_up; pasangan Tukey dicocokkan dengan daftar wilayah karena Bali-Nusa Tenggara dan Maluku-Papua mengandung tanda hubung.
