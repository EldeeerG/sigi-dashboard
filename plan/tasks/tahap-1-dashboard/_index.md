# Tahap 1: dashboard sampai online

Sumber: plan induk `../../01-dashboard.md`, direvisi oleh `../../02-referensi-dashboard.md`. Semua teks, istilah, dan format angka mengikuti `../../03-naskah-teks.md`. Tambahan dari `../../04-tinjauan-risiko.md`, `../../05-interpretasi.md`, `../../06-warna-tata-letak.md`, dan `../../07-performa-keandalan.md` dicatat di tiap task. Estimasi total tahap: sekitar 27 jam. Target: online di shinyapps.io Jumat 4 Desember 2026.

| ID | Judul | Dependensi | Status |
|---|---|---|---|
| T01-001 | [Folder dashboard dan paket R](T01-001-folder-dan-paket.md) | tidak ada | selesai |
| T01-002 | [Batas provinsi dan angka nasional versi R](T01-002-tools-r.md) | T01-001 | selesai |
| T01-003 | [Fungsi analisis dan tes angka](T01-003-fungsi-analisis.md) | T01-001 | selesai |
| T01-004 | [Kerangka app dan tema](T01-004-kerangka-dan-tema.md) | T01-003 | selesai |
| T01-005 | [Tab Peta](T01-005-tab-peta.md) | T01-002, T01-004 | selesai |
| T01-006 | [Tab Eksplorasi: sebaran dan tren](T01-006-eksplorasi-sebaran-tren.md) | T01-004 | selesai |
| T01-007 | [Tab Eksplorasi: kesenjangan dan korelasi](T01-007-eksplorasi-kesenjangan-korelasi.md) | T01-006 | selesai |
| T01-008 | [Tab Analisis: ANOVA dan regresi](T01-008-analisis-anova-regresi.md) | T01-004 | selesai |
| T01-009 | [Tab Analisis: clustering](T01-009-analisis-klaster.md) | T01-004 | selesai |
| T01-010 | [Tab Profil Provinsi](T01-010-tab-profil.md) | T01-005, T01-009 | selesai |
| T01-011 | [Tab Ringkasan](T01-011-tab-ringkasan.md) | T01-007, T01-008, T01-009 | selesai |
| T01-012 | [Tab Data dan Metode](T01-012-tab-data-metode.md) | T01-004 | selesai |
| T01-013 | [Uji seluruh kontrol](T01-013-uji-kontrol.md) | T01-005 sampai T01-012, T01-015 | dikerjakan (sisa: layar 1280x720 dan 1024x768, uji keterbacaan, ukur piksel oranye) |
| T01-014 | [Deploy ke shinyapps.io](T01-014-deploy.md) | T01-013, T01-016 | belum |
| T01-015 | [Tab Eksplorasi: statistik deskriptif](T01-015-statistik-deskriptif.md) | T01-003, T01-004 | selesai |
| T01-016 | [Performa dan uji semua kombinasi input](T01-016-performa.md) | T01-013 | dikerjakan (sisa: render browser dengan jendela terlihat, uji tanpa internet) |
| T01-017 | [Persiapan demo dan pembekuan](T01-017-persiapan-demo.md) | T01-014, T01-016 | belum |

T01-015 ditambahkan atas review user 2 Desember; dikerjakan Kamis 3 sebelum T01-006. T01-016 dan T01-017 dari plan 07: T01-016 sebelum deploy Jumat, T01-017 saat pembekuan Minggu.
