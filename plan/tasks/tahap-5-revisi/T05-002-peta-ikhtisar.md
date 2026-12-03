# T05-002: Peta dan tata letak Ikhtisar

| Item | Nilai |
|---|---|
| Tahap | 5: revisi setelah preview 4 Desember |
| Status | selesai |
| Dependensi | T05-001 |
| Estimasi | 1,5 jam |

## Tujuan
Peta Indonesia tampil dengan rasio yang benar dan selebar area konten; panel Indonesia atau provinsi dan angka kunci pindah ke bawahnya.

## Konteks
Plan 12 bagian 2 (P1) dan 3.2. Sekarang lembar utama 2/3 lebar dan peta tertarik tegak dua kali lipat.

## Langkah
1. `map_chart()`: `preserveAspect = "contain"` dan ruang kiri-kanan kecil; berlaku juga untuk peta Kelompok.
2. Kisi Ikhtisar: lembar utama selebar konten; baris di bawahnya berisi panel (1/3) dan empat angka kunci 2 x 2 (2/3).
3. Tinggi tiap tampilan: peta sekitar 420 px, Tren dan Tabel 470 px, Urutan tetap.
4. Versi 1024 dan HP: panel dan angka kunci bertumpuk di bawah lembar utama.

## Verifikasi
- Skala bujur dan lintang sama (dibaca dari `coordinateSystem.transform` di browser).
- Screenshot 1366, 1024, 375: Papua utuh dengan jarak dari tepi, tanpa ruang kosong besar di atas atau bawah peta; overflow bersih.

## Di luar scope
Pemilih tahun (T05-003).

## Hasil
Selesai 4 Desember 2026.
- `map_chart()` dan peta Kelompok memakai `preserveAspect = "contain"` dengan ruang 12 px kiri-kanan. Skala dibaca di
  browser sebelum dan sesudah: 7,14 dan 14,24 px per derajat menjadi 7,14 dan 7,14.
- Lembar utama selebar konten; peta 420 px di layar lebar, 320 px di bawah 1200 px, 200 px di HP. Peta Kelompok 400,
  280, 180 px.
- Panel Indonesia atau provinsi (1/3) di samping empat angka kunci (2/3).
- Penyimpangan: angka kunci menjadi empat baris mendatar (angka kiri, keterangan kanan), bukan kisi 2 x 2. Kisi 2 x 2
  setinggi panel membuat tiap kotak 230 px dengan ruang kosong besar. Di bawah 1200 px panel dan angka kunci bertumpuk,
  angka kunci 2 x 2.
