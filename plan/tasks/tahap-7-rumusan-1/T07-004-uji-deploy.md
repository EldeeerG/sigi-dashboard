# T07-004: Uji, sisir, tinjauan, deploy ulang

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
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
Selesai 4 Desember 2026.
- `test_analysis.R` 14 blok lulus; `test_server.R` 2690 output, 0 gagal; `tools/series_check.R` 14 dari 14 di 1366x700
  dan 375x812; `tools/overflow_check.R` bersih di 1366, 1024, 375. Screenshot di `dashboard/tests/bukti/tahap7/` dan
  `dashboard/tests/bukti/online/`.
- Tes browser menemukan bug panel Overview di HP (dicatat dan diperbaiki di T07-009).
- `docs/decisions.md`, README, dan AGENTS.md diperbarui.
- Deploy ulang ke https://sigi-id.shinyapps.io/indonesia/ berhasil; halaman online tanpa galat output.
