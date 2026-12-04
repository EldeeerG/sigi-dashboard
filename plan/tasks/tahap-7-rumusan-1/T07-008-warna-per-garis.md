# T07-008: Satu warna per garis

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Tiap provinsi di Tren (38 garis) dan bump chart (10 garis) punya warna sendiri.

## Konteks
Plan 14 bagian 3.4. User: "Masa tidak ada 10 warna atau 38 warna yang berbeda di dunia?" Menggantikan warna per pulau dari T07-005.

## Langkah
1. Fungsi palet di `theme.R`: n warna HCL dengan hue dibagi rata, tanpa rentang merah-oranye vermilion, urutan diselang supaya warna tetangga berjauhan.
2. Tren: 38 warna, lembut (dicampur leaf) supaya garis Indonesia dan provinsi pilihan tetap menonjol; bump: 10 warna penuh.
3. Buang legenda pulau dari kedua grafik.

## Verifikasi
- Screenshot Tren dan bump: tidak ada dua garis berdekatan yang sewarna; garis Indonesia dan provinsi pilihan tetap paling menonjol.

## Di luar scope
Warna grafik lain.

## Hasil
Selesai 4 Desember 2026. `line_colors()` di `theme.R`: hue HCL 50 sampai 340 derajat (di luar rentang vermilion),
dibagikan dengan langkah koprima supaya garis bertetangga berbeda jauh. Tren: 38 warna lembut menurut urutan nilai tahun
terakhir; bump: 10 warna penuh. Legenda pulau dibuang. Galat prioritas operator (`%%` sebelum `*`) sempat menghasilkan
warna putih dan diperbaiki sebelum dipakai.
