# T06-004: Label periode dan judul grafik

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Label tanpa bulan dengan periode disebut sekali di kaki halaman, dan lembar utama Overview serta peta Clusters berjudul.

## Konteks
Plan 13 bagian 3.3 dan 3.5.

## Langkah
1. Hapus bulan dari judul halaman (`output$ik_title`), judul blok rel dan pembandingnya (`national_block()`); cari
   "Maret" dan "Februari" lain di `R/` yang tampil di situs.
2. Kaki halaman (`page_frame()`): "© 2026 SIGI. Data: BPS; Gini Ratio dan kemiskinan per Maret, TPT per Februari."
3. Judul lembar utama Overview yang berganti mengikuti tampilan, indikator, dan tahun.
4. Judul peta Clusters.

## Verifikasi
- Tidak ada "Maret" atau "Februari" yang tampil di situs selain di kaki halaman (dicek di teks halaman keempat halaman).
- Screenshot rel, kaki halaman, dan keempat tampilan Overview; overflow bersih.

## Di luar scope
Data periode lain.

## Hasil
Selesai 4 Desember 2026.
- Judul halaman "<indikator> <tahun>", judul blok rel "Indonesia 2026", pembanding "turun dari 0,375 (2025)".
- Kaki halaman: "© 2026 SIGI. Data: BPS; Gini Ratio dan kemiskinan per Maret, TPT per Februari."
- Judul lembar utama Overview mengikuti tampilan: "Sebaran Gini Ratio di 38 provinsi", "38 provinsi, dari nilai
  tertinggi", "Gini Ratio 38 provinsi, 2024-2026", "Semua indikator, 2026". Peta Clusters: "Peta tiga kelompok
  provinsi".
- Teks keempat halaman dan rel dibaca di browser: "Maret" dan "Februari" hanya muncul di kaki halaman.
