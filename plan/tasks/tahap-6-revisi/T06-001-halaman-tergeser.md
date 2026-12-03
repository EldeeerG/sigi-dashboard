# T06-001: Halaman tergeser saat klik

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 30 menit |

## Tujuan
Klik pasangan, chip, atau menu tidak lagi menggeser seluruh halaman.

## Konteks
Plan 13 bagian 2 (P1) dan 3.1. Input radio tersembunyi pada `.pair-list`, `.chips`, dan `#page` memakai `position: absolute` tanpa induk berposisi.

## Langkah
1. `position: relative` pada label yang membungkus input tersembunyi di `theme.R`.
2. `tools/series_check.R`: setelah klik setiap pasangan, setiap chip indikator, dan setiap menu, `document.documentElement.scrollTop` harus 0 dan tinggi dokumen tidak melebihi layar.

## Verifikasi
- Tes gulir lulus di 1366 dan 375.
- Klik pasangan penduduk miskin dan pengeluaran di browser: tampilan tetap utuh tanpa muat ulang.

## Di luar scope
Bug grafik (T06-002).

## Hasil
Selesai 4 Desember 2026.
- `theme.R`: `position: relative` pada `#page .radio label`, `.chips .radio-inline`, `.pair-list .radio label`.
- Bukti sebelum dan sesudah, diukur di browser tanpa kepala dengan perbaikan dimatikan lewat style yang disuntikkan:
  di Patterns, dokumen 107 px lebih tinggi dari jendela 1366x700 dan 49 px di 1536x760 karena input pasangan menonjol
  keluar; dengan perbaikan 0 di kedua ukuran. Di 1366x900 input masih muat, jadi bug tidak terlihat di ukuran itu.
- `tools/series_check.R` sekarang memakai jendela 1366x700 secara bawaan dan mengklik semua pasangan, chip, dan menu;
  ketiganya lulus. Di bawah 768 px dokumen memang digulir (rel di atas halaman), jadi pemeriksaan gulir dilewati di
  sana; dicoba di 375x812.
- Penyimpangan: plan 13 P1 menyebut dokumen 3396 px dalam layar 557 px. Angka itu diukur di panel preview yang sempit
  (tata letak HP), tempat dokumen memang digulir; bukti desktop yang benar adalah angka di atas.
