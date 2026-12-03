# T02-003: Lempeng peta atlas

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | T02-001 |
| Estimasi | 2 jam |

## Tujuan
Peta tampil sebagai lempeng atlas: laut, daratan bertingkat coklat bergaris tinta, grid A-J dan 1-5 di tepi, sisipan Jawa-Bali, legenda berkotak, dan indeks provinsi berkode grid.

## Konteks
Kontrak arah OWN-WORLD dan FIRST VIEWPORT. Leaflet tetap dipakai (canvas, proxy). Merah sorotan tidak boleh di atas daratan.

## Langkah
1. Hitung kode grid tiap provinsi dari titik representatif (A-J x 1-5 di bentang 94,8-141,2 BT dan 6,2 LU-11,2 LS); simpan di analysis.R sebagai fungsi murni dengan tes.
2. Leaflet tanpa zoom dan geser, latar laut, garis tinta per provinsi, garis grid tipis; huruf dan angka grid sebagai bingkai HTML di tepi.
3. Sisipan Jawa-Bali: leaflet kedua yang kecil di sudut lempeng.
4. Legenda berkotak tanpa kalimat arah.
5. Sorotan: garis tinta tebal di provinsi dan label merah di laut.
6. Indeks provinsi (reactable ringkas): nama, nilai, kode grid; klik baris = sorot.

## Verifikasi
- Semua 38 provinsi tampil, termasuk DKI Jakarta jelas di sisipan.
- Kode grid DKI Jakarta dan Papua Tengah sesuai letaknya (tes).
- Ganti indikator dan tahun tanpa error di test_server.R.

## Di luar scope
Peta kabupaten/kota.

## Hasil
Selesai 3 Des 2026.

- Peta tampil sebagai lempeng tetap: zoom dan geser dimatikan. Bingkainya bergaris tinta, huruf A-J di atas, angka
  1-5 di kiri, dan garis grid tipis di pane sendiri di atas isi. Rasio kotak dihitung dari proyeksi Mercator di R,
  dan peta dipas ulang setiap lebar output berubah (`session$clientData`), jadi grid tetap sejajar saat jendela
  diubah ukurannya.
- Sisipan Jawa dan Bali berupa leaflet kedua di sudut kiri bawah. Isinya hanya provinsi sekitar Jawa-Bali dan bisa
  diklik ke profil seperti peta utama.
- Legenda berkotak di sudut kanan bawah berupa batang bertingkat dengan nilai batas kelas dan tanda angka nasional,
  tanpa kalimat arah. Pada Gini desa ada kotak "Tidak ada perdesaan", dan pada mode klaster ada tiga warna dengan
  namanya. Di layar di bawah 768 px legenda turun ke bawah peta.
- Sorotan berupa garis tinta tebal di peta utama dan sisipan, plus nama provinsi berwarna merah di laut dengan garis
  penunjuk tinta ke provinsinya. `province_places()` (data.R) mencari titik label di 12 arah × 3 jarak di luar kotak
  batas provinsi dan memilih kotak label yang paling sedikit menyentuh darat. Kotak itu juga tidak boleh keluar
  bingkai atau menutupi sisipan dan legenda. Pencarian ini makan 7 detik, jadi `tools/build_places.R` menjalankannya
  sekali dan menulis `dashboard/data/letak_provinsi.csv`; app hanya membaca CSV itu.
- `grid_code()` dan `PLATE` ada di analysis.R; tesnya di test_analysis.R (DKI Jakarta C3, Papua Tengah J3, Aceh A1).
- Tautan zoom lama, `legend_direction()` ("Lebih gelap: ...") dan accordion "Cara membaca Gini Ratio" dihapus.
- Ikut diperbaiki: kotak "Cari provinsi" di rel tidak terbaca setelah provinsi dipilih (selectize `.full` menimpa
  warna rel).
- Verifikasi: test_server.R 1637 output, 0 gagal (peta dan sisipan untuk semua indikator, tahun, dan sorotan);
  test_analysis.R 0 gagal. Cek visual 1366x768 untuk Gini Ratio, pengeluaran per kapita, Gini desa, dan klaster.

Penyimpangan dari plan:
- Bentang grid diperpanjang ke 14,8 LS (plan: 11,2 LS) supaya sisipan dan legenda berada di laut terbuka, bukan
  menutupi pulau. Tiap baris jadi 4,2 derajat.
- Indeks provinsi tidak dibuat sebagai tabel terpisah. Kode grid dipasang di sumbu kanan ranking 38 provinsi tepat di
  bawah peta, dan klik bar = sorot. Tabel kedua yang berisi 38 nama yang sama hanya akan mengulang ranking itu.
- Data turunan baru `letak_provinsi.csv` (kode grid, titik dalam, titik label), dibuat ulang dengan
  `tools/build_places.R` bila batas wilayah atau bentang lempeng berubah.
- Label provinsi pedalaman (contoh Papua Pegunungan) bisa berjarak 2-3 derajat dari provinsinya karena laut terdekat
  jauh; garis penunjuk yang menghubungkannya.
