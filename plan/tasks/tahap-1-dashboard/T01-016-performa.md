# T01-016: Performa dan uji semua kombinasi input

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | dikerjakan (sisa: render browser dengan jendela terlihat, uji tanpa internet) |
| Dependensi | T01-013 |
| Estimasi | 1,5 jam |

## Tujuan
Bukti terukur bahwa dashboard memenuhi target plan 07 bagian 2, dan bahwa tidak ada kombinasi input yang menghasilkan
error.

## Konteks
Plan 07. Pengukuran awal: memuat paket 1,3 detik, analisis 0,05 detik, plotly 4,4 MB, batas provinsi 875 KB. R pernah
crash sekali saat uji 2 Desember dan tidak terulang.

## Langkah
1. `dashboard/tests/test_server.R` dengan `shiny::testServer()`: semua kombinasi di plan 07 bagian 4.1. Setiap output
   dipanggil; error selain pesan `validate()` yang terdaftar di plan 07 bagian 3.4 membuat tes gagal dan mencetak
   kombinasi penyebabnya.
2. Ukur di browser pane: waktu muat pertama, waktu pergantian input untuk tahun, variabel peta, sorotan, dan k; ukuran
   data peta per gambar dari daftar request jaringan; memori proses R.
3. Bandingkan dengan target plan 07 bagian 2. Untuk yang belum memenuhi: periksa dulu `bindCache()`, ukuran geometri,
   dan jumlah grafik yang dirender, lalu ukur ulang.
4. Uji tampilan 1280 x 720 dan 1024 x 768 (plan 07 bagian 4.3), screenshot tiap tab.
5. Jalankan app lima kali berturut-turut dari sesi R baru, catat apakah crash terulang.

## Verifikasi
- `Rscript dashboard/tests/test_server.R` lulus; jumlah kombinasi yang diuji tercetak.
- `dashboard/tests/bukti/performa.md` berisi tabel target dan hasil ukur; semua target lokal terpenuhi.
- Screenshot 1280 x 720 dan 1024 x 768 tanpa navbar terpotong atau elemen bertumpuk.
- Lima kali start tanpa crash, atau jika crash, kondisinya tercatat.

## Di luar scope
Pengukuran online (T01-014).

## Hasil
Kemajuan 3 Desember: dashboard/tests/test_server.R ditulis; 1.719 output, 0 gagal. Pengukuran di dashboard/tests/bukti/performa.md: start 5,7 detik (target 4 detik tidak terpenuhi: memuat paket 1,6 detik dan kompilasi tema 1,0 detik; start hanya sekali sebelum demo), perubahan input di server 0,24-0,56 detik, memori 140 MB, batas provinsi 290 KB. Perbaikan dari pengukuran: renderUI di blok ranking dan grafik tren profil diganti UI statis, leaflet canvas, lapisan sorotan dipisah dari lapisan warna. Waktu render browser belum valid karena panel browser tersembunyi.
