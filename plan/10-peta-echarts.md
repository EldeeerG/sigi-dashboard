# 10: Peta dengan echarts, bukan mapgl

Mengubah satu keputusan plan 09 bagian 3.1 (alat peta). Bagian lain plan 09 tetap berlaku.

## 1. Temuan saat T03-003 (3 Desember)

Waktu start app lama diukur per bagian: memuat paket 2,36 detik, membaca batas wilayah dengan `sf` 0,75 detik,
semua analisis sekitar 0,6 detik.

Lalu paket baru diukur:

| Paket | Waktu muat |
|---|---|
| shiny | 0,94 detik |
| bslib | 0,27 detik |
| echarts4r | 0,56 detik |
| mapgl | 5,4 detik, karena mapgl wajib memuat `terra` (4,6 detik) dan `sf` (0,6 detik) |

Dengan mapgl, target start di bawah 2 detik tidak mungkin tercapai.

## 2. Keputusan

Peta digambar dengan **echarts** (seri `map` di echarts4r), sama dengan grafik lain:
- Geometri 38 provinsi disederhanakan sekali oleh `tools/precompute.R` (`rmapshaper`, `keep = 0.1`) dan disimpan
  sebagai GeoJSON per provinsi di `data/olahan/batas_sederhana.csv`.
- Saat start, app menyusun satu file GeoJSON (50 KB) di folder sementara dan menyajikannya lewat `addResourcePath()`.
  Halaman mendaftarkannya sekali dengan `e_map_register_ui()`. Browser mengunduhnya satu kali.
- Ganti indikator atau tahun hanya mengirim nilai. Grafik memakai `e_charts(dispose = FALSE)`, sehingga instance
  echarts dipertahankan dan perubahan warna dianimasikan, bukan digambar ulang dari nol.
- App tidak memuat `sf` sama sekali.

Diuji di prototipe 3 Desember: peta tampil, ganti indikator mengirim 1,9 KB dan selesai dalam 157 ms, instance
grafik sama sebelum dan sesudah ganti.

Keuntungan tambahan: satu library untuk peta dan grafik, jadi tooltip, huruf, warna, dan animasi seragam;
`visualMap` echarts memberi legenda yang bisa digeser untuk menyaring provinsi menurut rentang nilai.

Yang hilang dibanding mapgl: zoom yang halus dan peta dasar. Keduanya tidak dibutuhkan untuk 38 provinsi.

## 3. Bagian yang digantikan

| Plan atau task | Diganti |
|---|---|
| 09 bagian 3.1 baris Peta (mapgl, `maplibre_proxy`, `set_paint_property`) | Bagian 2 |
| T03-005 "Peta mapgl sekali kirim" | Judul dan langkah disesuaikan ke echarts |

## 4. Pertanyaan Terbuka

Tidak ada.

## Log Revisi

- 3 Desember 2026: dibuat.
