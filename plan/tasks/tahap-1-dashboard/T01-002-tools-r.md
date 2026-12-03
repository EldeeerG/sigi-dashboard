# T01-002: Batas provinsi dan angka nasional versi R

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-001 |
| Estimasi | 1 jam |

## Tujuan
`batas_provinsi_big_2024.csv` (geometri WKT, plan 04 bagian 4) dan `nasional.csv` dibuat oleh script R di `tools/`, dan file Python
`buat_batas_provinsi.py` dihapus.

## Konteks
GeoJSON yang ada sekarang dibuat 2 Desember dengan Python (shapely), melanggar batasan "100% R". Langkah yang
sudah terbukti jalan di versi Python: query layer 12 layanan
`geoservices.big.go.id/rbi/rest/services/BATASWILAYAH/BATAS_WILAYAH/MapServer` dengan `f=geojson`,
`maxAllowableOffset=0.002`, `geometryPrecision=5`; gabung per `kdppum`; tutup celah antarkabupaten dengan buffer
keluar-masuk 0,002 derajat; buang lubang di bawah 0,005 derajat persegi; sederhanakan dengan toleransi 0,005.
Hasilnya 38 provinsi valid, 875 KB.

Angka nasional ada di baris INDONESIA CSV BPS, kolom Perkotaan+Perdesaan Semester 1 (Maret).

## Langkah
1. `tools/build_province_boundaries.R`: unduh dengan `sf::st_read()` langsung dari URL query, lalu
   `group_by(kdppum)` dan `summarise()` (union), `st_buffer()` keluar-masuk, buang lubang kecil, `st_simplify()`,
   `st_make_valid()`, tulis ke `dashboard/data/batas_provinsi_big_2024.csv` (`st_write(layer_options = "GEOMETRY=AS_WKT")`) dengan kolom `kode_prov` dan
   `provinsi`. Jalankan dengan `sf_use_s2(FALSE)` supaya buffer dalam derajat seperti versi Python.
2. `tools/build_national.R`: baca enam CSV BPS di `tools/bps/`, ambil baris INDONESIA, tulis
   `dashboard/data/nasional.csv` dengan kolom `tahun`, `gini_total`, `persen_miskin`.
3. Hapus `buat_batas_provinsi.py` dan `batas_provinsi_big_2024.geojson` lama di root Final Project.

Tambahan dari plan 07 bagian 3.2: geometri untuk tampilan disederhanakan sampai file batas provinsi di bawah 400 KB; cek visual bahwa pulau kecil (Kepulauan Riau, Maluku) masih tampil.

## Verifikasi
- CSV batas provinsi: dibaca ulang dengan `st_read()` menghasilkan 38 fitur, semua `st_is_valid()` TRUE, kode 11 sampai 96 lengkap, ukuran di bawah 1,5 MB.
- Luas tiap provinsi berbeda kurang dari 3% dari jumlah luas kabupaten/kotanya.
- Join dengan `data_bersih.csv` tahun 2026 menghasilkan 38 baris tanpa NA setelah tiga pemetaan nama.
- `nasional.csv` berisi 0,379 / 0,375 / 0,368 dan 9,03 / 8,47 / 8,07.
- Tidak ada file `.py` tersisa di folder Final Project.

## Di luar scope
Penggambaran peta di app (T01-005).

## Hasil
tools/build_province_boundaries.R dan tools/build_national.R ditulis dan dijalankan; buat_batas_provinsi.py dan GeoJSON lama dihapus. Verifikasi: 38 fitur, semua valid, kode 11-96 lengkap; selisih luas maks 1,2% (Kep. Bangka Belitung), di bawah 3%; ke-38 nama tersambung ke data_bersih.csv setelah tiga pemetaan; ukuran 290 KB (target tampilan di bawah 400 KB dari plan 07 terpenuhi); nasional.csv 0,379/0,375/0,368 dan 9,03/8,47/8,07; tidak ada file .py di project. Penyimpangan: (1) CSV ditulis dengan write.csv dan st_as_text, bukan st_write GEOMETRY=AS_WKT, supaya nama kolom geometry sesuai plan; (2) st_as_text membulatkan ke angka penting, bukan desimal (bujur 95,372 menjadi 95,37), jadi koordinat dibulatkan manual ke 3 desimal (sekitar 110 m) dan poligon di bawah 1e-5 derajat persegi dibuang; (3) toleransi penyederhanaan 0,012 (bukan 0,005) untuk memenuhi target ukuran; (4) luas untuk ambang lubang dan pulau dihitung planar dalam derajat persegi karena luas elipsoid tanpa s2 memerlukan paket lwgeom. Unduhan dari BIG makan waktu sekitar 2 menit.
