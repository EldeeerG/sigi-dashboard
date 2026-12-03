# T04-003: Tampilan awal Indonesia

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-001 |
| Estimasi | 1 jam |

## Tujuan
Sebelum pengunjung memilih provinsi, semua halaman menampilkan Indonesia sebagai acuan, bukan provinsi tertinggi.

## Konteks
Plan 11 bagian 3.4 dan jawaban pertanyaan terbuka 4.

## Langkah
1. Provinsi pilihan global bernilai "Indonesia" saat awal; fungsi panel membedakan Indonesia dan provinsi.
2. Panel Ikhtisar: angka nasional resmi untuk Gini dan penduduk miskin; indikator lain mengikuti keputusan bagian 6
   nomor 4.
3. Peta dan urutan: garis atau penanda nasional; tidak ada provinsi bersorot.
4. Tombol "kembali ke Indonesia" di rel mengembalikan keadaan awal.

## Verifikasi
- Halaman pertama menampilkan Indonesia; memilih lalu kembali ke Indonesia bekerja di keempat halaman.

## Di luar scope
Bandingkan dan Kelompok (T04-006).

## Hasil
Selesai 4 Desember 2026.
- Provinsi pilihan global bernilai "" (string kosong) untuk Indonesia; `indonesia_value()` di `reference.R` memberi angka
  resmi untuk Gini dan penduduk miskin, rata-rata 38 provinsi untuk indikator lain dengan label "rata-rata provinsi".
- Garis Indonesia di Urutan dan Tren, belah ketupat di grafik posisi Bandingkan, garis di tren Bandingkan dan di
  sebaran per pulau, silang di scatter Pola.
- Tombol kembali di rel diuji di `test_server.R`.
- Penyimpangan: peta tidak diberi penanda nasional karena peta warna tidak punya sumbu; angka Indonesia ada di panel
  kanan. Angka kunci pertama diganti "Gini Ratio tertinggi" karena 0,368 sudah tampil besar di panel.
