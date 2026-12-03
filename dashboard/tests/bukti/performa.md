# Pengukuran performa dan keandalan

Laptop Anggota A, R 4.6.1, 3 Desember 2026, versi Senjang dengan ggiraph dan leaflet (plotly sudah tidak dipakai).
Target dari plan 07 bagian 2. Versi sebelumnya dari file ini mengukur versi plotly.

## Uji semua kombinasi input

- `Rscript dashboard/tests/test_server.R` merender 1.642 output untuk semua kombinasi: 9 tampilan peta x 3 tahun x 3
  sorotan, 39 pilihan sorotan, 3 tahun x 36 pasangan sumbu scatter, 3 tahun x 2 variabel tren, 3 tahun ANOVA dan
  regresi, k = 2 sampai 6, dan 28 kombinasi filter data. Hasilnya 0 gagal.
- `Rscript dashboard/tests/test_analysis.R`: semua kelompok tes lulus.

## Waktu start

| Ukuran | Hasil | Target | Status |
|---|---|---|---|
| `runApp` sampai halaman pertama tersaji (3 kali) | 5,7 / 5,7 / 5,7 detik | di bawah 4 detik | tidak terpenuhi |
| Kunjungan berikutnya, server sudah jalan: respons pertama | 0,78 detik | | |
| Kunjungan berikutnya: judul tampil (first contentful paint) | 0,86 detik | | |

Rincian start:
- Server baru siap menerima permintaan setelah 2,9 detik. Isinya: memuat shiny 0,34 detik, bslib 0,16 detik,
  ggplot2 0,51 detik, ggiraph 0,10 detik, sf 0,40 detik, lalu app.R dengan data dan semua analisis 0,80 detik. Sisanya
  start R.
- Permintaan halaman pertama butuh 2,8 detik, dan 1,2 detik di antaranya kompilasi tema bslib. Permintaan berikutnya
  0,5 sampai 0,7 detik.

Start tidak dipangkas. Di laptop, start hanya terjadi sekali, 15 menit sebelum giliran demo (plan 07 bagian 5). Di
shinyapps.io, buka app sekali sebelum demo supaya instance sudah hangat.

## Waktu perubahan input

Diukur di browser (1366 x 768, panel terlihat, server lokal): waktu dari mengganti input sampai pesan terakhir dari
server selesai digambar. Tiga kali per baris.

| Perubahan | Waktu |
|---|---|
| Peta: ganti indikator | 561 / 863 / 1.027 ms |
| Peta: ganti tahun | 650 / 941 / 1.101 ms |
| Peta: kembali ke kombinasi yang sudah pernah tampil (cache) | 356 / 407 / 463 ms |
| Sorotan provinsi di halaman Peta | 49 sampai 296 ms |

Pembagian waktu server untuk ganti indikator di Peta (sekitar 790 ms per perubahan, diukur dengan `testServer()`):
- Dua grafik ranking ggiraph makan sekitar separuh.
- `addPolygons` makan sekitar sepertiga. Separuhnya adalah konversi sf ke format leaflet.
- Sisanya untuk mengirim JSON.

Setiap ganti indikator atau tahun, kedua peta (lempeng dan inset) mengirim ulang seluruh geometri provinsi, 357 sampai
430 KB. leaflet untuk R tidak punya fungsi untuk mengganti warna saja tanpa JavaScript.

Catatan cara ukur: Rprof di Windows mengambil sampel sekitar tiap 15 ms walau interval diminta 2 ms. Akibatnya waktu
total dari Rprof terlalu kecil sekitar 6 kali, dan yang dipakai hanya persentasenya. Angka "375 ms kerja CPU" di versi
lama file ini salah karena hal yang sama.

Memori proses R setelah semua tab: sekitar 154 MB (target di bawah 300 MB, terpenuhi).

## Ukuran data

| Ukuran | Hasil | Target |
|---|---|---|
| File batas provinsi | 290 KB | di bawah 400 KB |
| Halaman HTML pertama | 52 KB | |
| Kiriman per ganti indikator di Peta | 357 sampai 430 KB | |

Penyederhanaan geometri sudah dicoba di R. Toleransi 0,04 derajat ditambah membuang pulau di bawah satu piksel hanya
memangkas sekitar 35%, karena sisa titiknya ada di garis pantai pulau besar. Perubahan ini belum diterapkan.

## Belum terukur

- Waktu di shinyapps.io dari jaringan kampus: kiriman 400 KB per ganti peta akan lebih terasa di sana.
- Uji tanpa internet (Wi-Fi mati): perlu dilakukan user di laptop demo.
- Lima kali start berturut-turut untuk crash: belasan kali start selama pengukuran ini tidak crash.
