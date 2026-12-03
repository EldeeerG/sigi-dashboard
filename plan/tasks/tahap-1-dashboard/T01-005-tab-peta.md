# T01-005: Tab Peta

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-002, T01-004 |
| Estimasi | 2 jam |

## Tujuan
Choropleth 38 provinsi yang bisa diganti tahun dan variabelnya, dengan klik provinsi membuka Profil Provinsi.

## Konteks
Plan induk bagian 3.1 dan 3.3. Batas provinsi (CSV WKT) dari T01-002. Klaster hanya ada untuk 2026 (k = 3, nama dari
`label_clusters()`).

## Langkah
1. Kontrol di sidebar: tahun (2024, 2025, 2026) dan variabel (Gini total, Gini kota, Gini desa, % miskin, TPT, rata-rata
   lama sekolah, pengeluaran per kapita, IPM, klaster 2026). Saat klaster dipilih, kontrol tahun dikunci ke 2026
   dan diberi keterangan.
2. `leaflet()` dengan basemap polos tanpa label jalan (misalnya CartoDB Positron tanpa label), batas tampilan
   Indonesia, zoom dibatasi supaya peta tidak keluar dari Indonesia.
3. Warna: palet sekuensial dari T01-004 untuk variabel kontinu, tiga warna klaster untuk klaster. Legenda dengan
   satuan.
4. Hover: nama provinsi, nilai berformat Indonesia, peringkat dari 38. Gini desa DKI Jakarta kosong: tampil abu-abu
   dengan keterangan "tidak ada perdesaan".
5. Pembaruan warna memakai `leafletProxy()` supaya peta tidak digambar ulang dan posisi zoom tidak hilang.
6. Klik provinsi: pindah ke tab Profil Provinsi dengan provinsi itu terpilih.
7. Di samping peta: ranking 38 provinsi untuk variabel dan tahun yang sama, nilai tertulis (plan 02 pola 4). Di HP
   ranking turun ke bawah peta.
8. Provinsi dari "Sorot provinsi" diberi garis tepi tebal di peta dan warna aksen di ranking.
9. Accordion tertutup "Cara membaca Gini Ratio" (plan 02 pola 8, teks dari plan 03 bagian 5.3).
10. Satu kalimat di atas peta yang berubah sesuai variabel, misalnya provinsi tertinggi dan terendah tahun itu.

Tambahan dari plan 04 bagian 2: tanpa basemap (menggantikan langkah 2: latar polos, hanya poligon provinsi); tombol zoom cepat "Jawa dan Bali"; ranking di samping peta wajib.

Tambahan dari plan 05 bagian 1.6 dan 3.3: lebih gelap = nilai lebih tinggi untuk semua indikator; legenda menulis arah dan memberi tanda angka nasional atau median.

Tambahan dari plan 06 (menggantikan sidebar dan ranking di samping peta): pita kontrol di atas; 5 kelas sama lebar dengan batas bulat, tetap untuk ketiga tahun; peta tinggi 440 px; ranking dua kolom (1-19, 20-38) di bawah peta; sorotan garis tepi oranye 3 px, di mode klaster tinta utama 3 px; DKI Gini Ratio desa abu-abu `#e1e0d9` dengan entri legenda.

## Verifikasi
- Semua 9 variabel x 3 tahun tampil tanpa error dan tanpa provinsi kosong selain Gini desa DKI.
- Nilai hover DKI Jakarta Gini 2026 = 0,435 dan Bangka Belitung = 0,214.
- Klik Papua Pegunungan membuka Profil Provinsi dengan Papua Pegunungan terpilih.
- Screenshot desktop dan HP di `dashboard/tests/bukti/`.

## Di luar scope
Peta tingkat kabupaten/kota.

## Hasil
dashboard/R/tab_peta.R. Peta leaflet tanpa basemap, kelas warna tetap lintas tahun, pembaruan lewat leafletProxy (zoom tidak hilang), sorotan garis tepi oranye 3 px (mode klaster: tinta utama), DKI Gini Ratio desa abu-abu dengan entri legenda, tautan Perbesar Jawa dan Bali / Seluruh Indonesia, ranking dua kolom (1-19, 20-38) di bawah peta dengan garis nasional, mode klaster dengan daftar anggota, accordion Cara membaca Gini Ratio. Verifikasi di browser: kalimat 2026 'Tertinggi DKI Jakarta (0,435), terendah Kepulauan Bangka Belitung (0,214). 7 provinsi di atas angka nasional 0,368.'; mode Gini Ratio desa dan klaster tampil tanpa error konsol; klik Papua Pegunungan membuka Profil provinsi dengan sorotan Papua Pegunungan. Penyimpangan: (1) jumlah kelas 4 sampai 7, bukan selalu 5: lima kelas sama lebar dengan batas bulat membuat sebagian indikator hanya mengisi tiga kelas (Gini Ratio kota 0,1-0,6), jadi dipakai langkah bulat terkecil yang muat paling banyak 7 kelas, warna diambil merata dari tangga biru 150-700 palet terdokumentasi; (2) legenda di bawah peta sebagai HTML karena legenda di dalam peta menutupi Jawa dan Sumatera; (3) zoom roda tetikus dimatikan karena menggulir halaman ikut memperbesar peta; (4) pilihan tahun disembunyikan (bukan dikunci) di mode klaster; (5) label garis nasional di ranking diletakkan di bawah karena di atas bertabrakan dengan nilai DKI. Screenshot bukti dikumpulkan di T01-013.
