# T07-004: Uji, sisir, tinjauan, deploy ulang

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | belum |
| Dependensi | T07-001 sampai T07-003 |
| Estimasi | 1 jam |

## Tujuan
Tahap 7 terbukti jalan dan online sebelum dashboard dibekukan.

## Konteks
Plan 14. Sama dengan T06-007, ditambah deploy ulang ke `sigi-id.shinyapps.io/indonesia`.

## Langkah
1. `test_analysis.R`, `test_server.R`, `tools/series_check.R` (dengan langkah untuk tampilan baru), `tools/overflow_check.R` tiga ukuran.
2. Screenshot ke `dashboard/tests/bukti/tahap7/`.
3. Perbarui `docs/decisions.md`, README, AGENTS.md, DESIGN.md.
4. Deploy ulang, cek keempat halaman online, commit dan push.

## Verifikasi
- Semua tes lulus; app online memperlihatkan ketiga tampilan baru tanpa galat.

## Di luar scope
Rekaman layar demo dan tes laptop demo.

## Hasil
