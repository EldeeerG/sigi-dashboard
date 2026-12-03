# T03-014: Koreksi dari tinjauan user

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-011 |
| Estimasi | 1,5 jam |

## Tujuan
Memperbaiki tumpang tindih dan kejanggalan yang ditemukan user saat mencoba app, lalu menyisir halaman lain dengan cara
yang sama.

## Konteks
Laporan user 3 Desember dengan lima screenshot: kontrol segmen tergeser, rel samping (cari provinsi di rel), angka
provinsi meluber dari panel, label tren bertumpuk, nama kelompok "pendidikan rendah" muncul tanpa penjelasan, "dan lain
sebagainya".

## Langkah
1. Perbaiki tiap temuan user.
2. Pemindaian otomatis elemen yang meluber di empat halaman pada tiga ukuran (`tools/overflow_check.R`).
3. Periksa screenshot untuk tumpang tindih di dalam grafik.
4. Kedua tes.

## Verifikasi
- `tools/overflow_check.R` bersih di 1366, 1024, 375 (kecuali kontrol indikator HP yang sengaja bisa digeser).
- Kedua tes lulus.

## Di luar scope
Mengganti nama kelompok (menunggu keputusan user, nama dipakai juga di laporan).

## Hasil
Selesai 3 Desember 2026. Task ini ditulis sesudah perbaikan karena user meminta perbaikan langsung.

Temuan user:
1. Kontrol segmen: grup punya `gap` 16 px dari bslib dan padding kiri `.radio-inline` 26,6 px mengalahkan aturan
   sendiri, sehingga blok terpilih tergeser dari garis pemisah. `gap: 0` dan padding dengan selector yang lebih kuat.
   Tombol Putar tidak lagi berubah gelap setelah diklik.
2. Rel: kotak cari provinsi pindah ke panel provinsi di Ikhtisar (kosong lagi setelah memilih, karena nama tampil besar
   di bawahnya). Pegangan pengubah lebar rel dari bslib disembunyikan.
3. Angka provinsi: satuan ("ribu", "tahun") dipisah ke teks kecil, angka di atas lima karakter dikecilkan; jarak di
   bawah angka ditambah supaya koma tidak menyentuh teks.
4. Tren Bandingkan: label tiap titik diganti label akhir berisi nama dan nilai plus nilai awal; label yang bertabrakan
   digeser atau disembunyikan; di lebar sempit nama pindah ke legenda. Indikator dipilih lewat `select`.
5. Kelompok: radar dibuang; tiap lembar kelompok punya lima batang ciri terhadap rata-rata 38 provinsi, sehingga
   terlihat kelompok pertama paling rendah lama sekolahnya (asal kata "pendidikan rendah"). Peta selebar halaman.

Temuan dari penyisiran sendiri:
- Lembar kelompok meluber di 1024 dan 1366 px; disusun satu kolom di bawah 1200 px dan keterangan sumbu dipendekkan.
- Label "Indonesia 0,368" menimpa titik Maluku-Papua; dipindah ke kiri. Label garis median dan nasional diberi latar
  kertas.
- Nama sumbu peta panas korelasi saling tumpuk; diganti satu kata dan dimiringkan.
- Nama sumbu Y scatter tidak tampil; ruang kiri ditambah.
- Titik paling kiri di grafik posisi menempel pada nama indikator; sumbu diberi ruang 3%.
- Label "kota 0,196" tertimpa garis sumbu dumbbell; garis sumbu dibuang.

Verifikasi: `tools/overflow_check.R` bersih di 1366, 1024, 375; `test_server.R` 1.066 output, 0 gagal;
`test_analysis.R` lulus. Screenshot baru di `dashboard/tests/bukti/tahap3/`. DESIGN.md disesuaikan (rel, kotak cari,
lembar kelompok).
