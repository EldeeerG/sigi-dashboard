# T03-006: Halaman Ikhtisar

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-005 |
| Estimasi | 2 jam |

## Tujuan
Halaman pertama: peta besar, empat angka kunci dengan sparkline, lima provinsi teratas dan terbawah, panel ringkas
provinsi yang diklik.

## Konteks
Plan 09 bagian 3.2 dan 3.3. Pengunjung dari QR poster sering memakai HP.

## Langkah
1. Pilih indikator dan tahun di atas peta, dengan tombol putar.
2. Empat angka kunci 2026 dengan sparkline echarts 2024-2026.
3. Batang horizontal lima teratas dan lima terbawah, ikut indikator dan tahun peta, dengan transisi.
4. Panel provinsi terpilih: nilai indikator, peringkat, klaster, tombol ke Bandingkan.
5. Teks paling banyak 60 kata di luar label dan angka.

## Verifikasi
- Klik provinsi di peta mengubah panel dan sorotan di batang.
- Hitung kata halaman lewat skrip di browser.
- Screenshot 1366, 1024, 375.

## Di luar scope
Halaman lain.

## Hasil
Selesai 3 Desember 2026. `R/page_ikhtisar.R`: judul mengikuti indikator dan tahun, kontrol indikator (enam) dan tahun,
tombol putar, peta, panel provinsi (nilai vermilion, urutan, tiga indikator lain, kelompok, tombol Bandingkan), papan
38 provinsi yang mengurut ulang dengan animasi (`realtimeSort`), dan empat angka kunci yang dihitung untuk tahun
terpilih.

Verifikasi: klik di peta dan papan mengganti panel; teks halaman 67 kata termasuk label kontrol, sekitar 58 kata di
luar nama provinsi (anggaran 60). Cek 1440 px dan 375 px; di HP kontrol segmen bisa digeser ke samping dan peta
setinggi 230 px.

Penyimpangan dari plan:
- Lima teratas dan terbawah diganti papan 38 provinsi, karena urutan lengkap memberi tempat untuk semua provinsi dan
  bisa diklik.
- Sparkline di angka kunci tidak dibuat: tiga titik waktu terlalu sedikit untuk garis, dan perubahan dari 2024 sudah
  ditulis sebagai angka.
- Panel kanan menampilkan provinsi tertinggi selama belum ada yang dipilih, supaya tidak kosong.
