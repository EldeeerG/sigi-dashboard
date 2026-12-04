# T07-013: Tabel Overview rapi

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Tampilan Tabel di Overview memuat kesebelas kolom tanpa digeser di layar laptop, tanpa lingkaran pilih, tanpa kotak cari
kedua, dan header tidak tertutup scrollbar.

## Konteks
Plan 14 bagian 3.4. Diukur di versi online: isi tabel 1425 px dalam wadah 990 px (1366) dan 1160 px (1536), sehingga
hanya 6 dari 11 kolom terlihat; header "Penduduk miskin" terpotong scrollbar tegak (screenshot user).

## Langkah
1. Judul kolom diperpendek, nama lengkap dan satuan di tooltip judul; nama provinsi singkat (`short_name()`).
2. Lebar minimum kolom disesuaikan supaya total muat di 1366; di HP tabel tetap bisa digeser dengan kolom provinsi
   menempel.
3. Kolom pilih reactable disembunyikan; klik baris tetap memilih provinsi, baris terpilih bertepi vermilion.
4. Kotak cari tabel dibuang.
5. Permintaan user berikutnya: teks rata tengah; kolom provinsi tetap menempel di kiri; baris Indonesia di kaki tabel
   dengan keterangan rata-rata provinsi di sel yang sama.

## Verifikasi
- Di browser 1366 dan 1536: lebar isi tabel tidak melebihi wadahnya; header utuh; klik baris memilih provinsi.
- `test_server.R` lulus; overflow bersih tiga ukuran; deploy dan cek online.

## Di luar scope
Isi kolom.

## Hasil
Selesai 4 Desember 2026.
- Kesebelas kolom muat tanpa digeser: lebar isi tabel 990 dari 990 px (1366) dan 1160 dari 1160 px (1536). Judul kolom
  pendek dengan nama lengkap di tooltip; satuan panjang pindah ke judul ("Pengeluaran (ribu Rp)", "Sekolah (tahun)");
  nama provinsi singkat; teks rata tengah; nilai kosong ditulis "-".
- Kolom pilih reactable disembunyikan (`.selection`), kotak cari dibuang; klik sel tetap memilih provinsi (diuji: DI
  Yogyakarta), baris terpilih bertepi vermilion.
- Baris kaki Indonesia: angka nasional BPS untuk Gini dan penduduk miskin, rata-rata 38 provinsi bertanda bintang untuk
  yang lain, keterangan "* rata-rata provinsi" di bawah kata Indonesia; tidak ikut berpindah saat diurutkan.
- Kaki tabel: sel Provinsi dan Pulau tampil sebagai satu sel bertuliskan "Indonesia" dengan keterangan "* rata-rata
  provinsi" di sampingnya (permintaan user). reactable tidak bisa menggabung sel kaki, jadi kedua kolom dibuat sama lebar
  (145 px) dan isi sel Provinsi dilebarkan 200% di atas sel Pulau yang kosong; diperiksa di 1366 dan 1536.
- Penyimpangan: judul "Pengangguran" sempat terpatah pada lebar 116 px; dikembalikan ke 124 px dan kolom Pulau
  dikecilkan.
- `test_server.R` 2746 output, 0 gagal; overflow bersih; deploy ulang ke sigi-id.shinyapps.io/indonesia.
