# T01-008: Tab Analisis: ANOVA dan regresi

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-004 |
| Estimasi | 1,5 jam |

## Tujuan
Tab Analisis menampilkan hasil ANOVA wilayah dan regresi linier dengan kalimat artinya, untuk tahun yang dipilih.

## Konteks
Fungsi `anova_region()`, `regression()`, dan `interpret_*()` dari T01-003. Tab Analisis memakai `navset_card_tab`
dengan tiga bagian: Perbedaan antarwilayah (ANOVA), Faktor yang berhubungan (regresi), Pengelompokan (T01-009).
Catatan interpretasi dari Panduan Tim: regresi menunjukkan hubungan, bukan sebab-akibat; IPM tidak masuk karena
multikolinearitas.

## Langkah
1. ANOVA: kalimat hasil di atas (contoh: "Gini berbeda nyata antarwilayah (F = 4,79; p = 0,002). Jawa lebih timpang
   dari Sumatera dan Kalimantan."), lalu tabel ringkas F dan p, uji asumsi (Shapiro, Bartlett) dengan keterangan
   terpenuhi atau tidak, dan tabel Tukey yang signifikan saja.
2. Regresi: kalimat hasil, tabel koefisien (estimasi, p, VIF) dengan baris signifikan ditebalkan, R² dan adjusted R².
   Plot koefisien terstandar (batang dengan arah tanda) supaya besar pengaruh bisa dibandingkan antarvariabel.
3. Diagnostik regresi (residual vs fitted, QQ) di dalam accordion tertutup.
4. Catatan di bawah regresi: hubungan bukan sebab-akibat; alasan IPM tidak dimasukkan; model 2025 dengan PDRB tidak
   signifikan (p = 0,79).

Tambahan dari plan 04 bagian 1.4: accordion "Pemeriksaan kekokohan" (ANOVA tiga tahun, Kruskal-Wallis, regresi tiga tahun dan tanpa DKI Jakarta, observasi berpengaruh), dihitung dari `robustness()`.

Tambahan dari plan 05 bagian 3.2: grafik rata-rata wilayah dengan interval kepercayaan 95%; kalimat regresi dalam satuan nyata (0,006 per poin persen penduduk miskin, 0,015 per Rp1 juta pengeluaran); batang koefisien terstandar (0,75; 0,77; 0,14; 0,03); kalimat korelasi negatif penduduk miskin dan pengeluaran (r = -0,70). Tabel koefisien turun ke bawah.

Tambahan dari plan 06 bagian 1 (menggantikan batang koefisien terstandar di plan 05): plot koefisien terstandar dengan interval kepercayaan 95% dan garis nol.

## Verifikasi
- Tahun 2026: angka sama dengan progress report (F 4,79; p 0,002; R² 0,39).
- Tahun 2024 dan 2025: jalan tanpa error, kalimat ikut berubah.

## Di luar scope
Clustering (T01-009).

## Hasil
R/tab_analisis.R sub-tab Perbedaan antarwilayah dan Indikator yang berhubungan. ANOVA: kalimat dari interpret_anova(), grafik rata-rata wilayah dengan rentang kepercayaan 95% dan titik provinsi, tabel uji dan asumsi, tabel Tukey. Regresi: kalimat satuan nyata, plot koefisien terstandar dengan rentang 95% (sumbu tetap lintas tahun), kalimat korelasi negatif penduduk miskin-pengeluaran (r = -0,70) yang menjelaskan beda dengan korelasi sendiri-sendiri, tabel koefisien (baris signifikan tebal), catatan sebab-akibat dan IPM, accordion asumsi (residual vs dugaan, Q-Q) dan kekokohan (ANOVA tiga tahun + Kruskal-Wallis, regresi tiga tahun + tanpa DKI, Cook's distance). Verifikasi di browser 2026: F(5; 32) = 4,79; p = 0,002; Jawa lebih tinggi dari Sumatera (0,089; p = 0,002) dan Kalimantan (0,091; p = 0,010); R² 0,39; judul 'Penduduk miskin dan pengeluaran per kapita sama kuat hubungannya dengan Gini Ratio'. Penyimpangan: koefisien ditulis desimal biasa (bukan notasi ilmiah 1,45e-05); p di tabel tanpa awalan 'p ='; spasi tak terputus dalam 'p = 0,002'.
