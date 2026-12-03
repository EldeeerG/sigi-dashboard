# T03-007: Halaman Bandingkan

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-005 |
| Estimasi | 1,5 jam |

## Tujuan
Pengunjung membandingkan dua sampai tiga provinsi pada semua indikator, tren tiga tahun, dan Gini kota lawan desa.

## Konteks
Plan 09 bagian 3.2. Provinsi terpilih global menjadi provinsi pertama.

## Langkah
1. Pilih provinsi lewat cari (maksimal tiga) atau klik peta mini.
2. Batang berdampingan semua indikator, dengan rata-rata 38 provinsi sebagai garis acuan.
3. Garis tren 2024-2026 per indikator yang dipilih.
4. Dumbbell Gini kota lawan desa untuk provinsi yang dipilih.

## Verifikasi
- Satu, dua, dan tiga provinsi terpilih tampil tanpa error; hapus provinsi mengembalikan keadaan bawaan.
- Screenshot 1366, 375.

## Di luar scope
Profil klaster (T03-009).

## Hasil
Selesai 3 Desember 2026. `R/page_bandingkan.R`: pilih sampai tiga provinsi (provinsi pilihan global otomatis masuk
pertama), tahun; grafik posisi delapan indikator di antara 38 provinsi (titik abu untuk semua, titik berwarna untuk yang
dibandingkan, klik titik memilih provinsi); garis tren 2024-2026 per indikator dengan garis Indonesia untuk Gini dan
penduduk miskin; dumbbell Gini kota dan desa.

Verifikasi: screenshot `dashboard/tests/bukti/tahap3/1440-bandingkan.png` dan `375-bandingkan.png` lewat
`tools/shot.R` (chromote, dipasang 3 Desember untuk memotret halaman utuh karena panel Browser terlalu sempit).

Penyimpangan dari plan:
- "Batang berdampingan semua indikator" diganti grafik posisi: delapan indikator bersatuan beda tidak bisa dibaca dalam
  satu sumbu batang; posisi di antara 38 provinsi bisa.
- Peta mini tidak dibuat; provinsi dipilih lewat kotak pilih, cari, atau klik di halaman lain.
- DKI Jakarta tidak punya daerah perdesaan, jadi dumbbell-nya hanya titik kota.
