# T07-003: Kemiskinan turun, ketimpangan naik

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1,5 jam |

## Tujuan
Situs menampilkan perubahan kemiskinan lawan perubahan Gini antara dua tahun, dengan provinsi yang kemiskinannya turun tetapi Gini-nya naik disorot.

## Konteks
Plan 14 bagian 2 dan 3.3; letaknya lembar baru di Patterns (jawaban user 4 Desember). Menggantikan T06-006.

## Langkah
1. Fungsi perubahan antara dua tahun di `analysis.R` dengan tes (enam provinsi untuk 2025 ke 2026).
2. Scatter perubahan: sumbu mendatar penduduk miskin (poin persen), tegak Gini Ratio; garis nol kedua sumbu; latar tipis di kuadran kiri atas; nama provinsi di kuadran itu; judul temuan dihitung.
3. Pilihan tahun awal dan akhir (bawaan tahun terakhir dan sebelumnya); klik titik memilih provinsi.
4. Tandai T06-006 dibatalkan (diganti T07-003).

## Verifikasi
- Enam provinsi 2025 ke 2026 sesuai plan 14; screenshot 1366 dan 375; `test_server.R` mencakup semua pasangan tahun.

## Di luar scope
Perubahan untuk indikator lain.

## Hasil
Selesai 4 Desember 2026.
- `change_between()` di `analysis.R` dengan tes (enam provinsi 2025 ke 2026).
- Lembar di Patterns: judul temuan, nama keenam provinsi dalam satu kalimat, scatter perubahan dengan kuadran kiri atas
  disorot, garis nol, Indonesia sebagai belah ketupat, klik titik memilih provinsi.
- Penyimpangan: nama provinsi di titik diganti satu kalimat di bawah judul, karena label di dekat titik nol saling tindih.
  Pilihan tahun menjadi dua kotak tahun (T07-007). Input sempat bernama `pl_change`, sama dengan output grafik, sehingga
  echarts menggambar di atas chip; diganti `pl_span`, lalu kotak tahun `pl_from` dan `pl_to`.
- T06-006 dibatalkan, diganti tugas ini.
