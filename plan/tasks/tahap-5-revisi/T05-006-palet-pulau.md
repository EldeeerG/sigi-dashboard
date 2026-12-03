# T05-006: Palet pulau

| Item | Nilai |
|---|---|
| Tahap | 5: revisi setelah preview 4 Desember |
| Status | selesai |
| Dependensi | T05-001 |
| Estimasi | 45 menit |

## Tujuan
Warna pulau tidak lagi memakai warna kelompok dan vermilion, jadi kedua pewarnaan scatter tidak tertukar artinya.

## Konteks
Plan 12 bagian 2 (P4) dan 3.6.

## Langkah
1. `island_colors()` dengan palet usulan plan 12 bagian 3.6; warna mawar ditambahkan ke `SG`.
2. Palet yang sama di `tools/figure_plots.R`; ekspor ulang gambar laporan yang memakai warna pulau.
3. DESIGN.md bagian warna diperbarui.

## Verifikasi
- Screenshot scatter dan sebaran per pulau; kontras tiap warna titik terhadap leaf minimal 3:1.

## Di luar scope
Warna kelompok, tetap sama.

## Hasil
Selesai 4 Desember 2026.
- `island_colors()`: Sumatera ultramarine, Jawa oranye, Bali-Nusa Tenggara hijau, Kalimantan sienna, Sulawesi ink-soft,
  Maluku-Papua mawar `#c4477a` (baru di `SG`). Tidak ada warna kelompok atau vermilion.
- Kontras terhadap leaf: terendah oranye sekitar 3,1:1, mawar sekitar 4,2:1.
- Penyimpangan: gambar laporan tidak diekspor ulang, karena `tools/figure_plots.R` tidak memakai warna pulau (satu warna
  data untuk semua pulau).
- DESIGN.md bagian warna diperbarui.
