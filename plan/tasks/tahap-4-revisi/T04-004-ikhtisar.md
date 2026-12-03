# T04-004: Ikhtisar: pilihan tampilan

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | T04-002, T04-003 |
| Estimasi | 2 jam |

## Tujuan
Lembar utama Ikhtisar bisa ditampilkan sebagai Peta, Urutan, Tren, atau Tabel; peta bisa diperbesar; tinggi lembar
seimbang tanpa ruang kosong.

## Konteks
Plan 11 bagian 3.5 dan 3.7. Temuan A1, A2, A3.

## Langkah
1. Pilihan tampilan sebagai chip di kepala lembar utama.
2. Urutan: batang 38 provinsi dengan garis nasional; Tren: garis semua provinsi tipis, Indonesia dan provinsi pilihan
   tebal; Tabel: reactable bisa diurutkan dan dicari, angka berformat Indonesia.
3. Peta: `roam` dengan tombol perbesar dan perkecil; batas perbesaran.
4. Lembar urutan terpisah dibuang; angka kunci dan panel provinsi di kolom kanan dengan tinggi yang sama dengan lembar
   utama.

## Verifikasi
- Keempat tampilan untuk semua indikator dan tahun di `test_server.R`; screenshot tiga ukuran; overflow bersih.

## Di luar scope
Pola.

## Hasil
Selesai 4 Desember 2026.
- Chip Peta, Urutan, Tren, Tabel di kepala lembar utama; panel kanan setinggi lembar utama; empat angka kunci satu
  baris di bawah.
- Peta `roam = "move"` dengan tombol perbesar/perkecil empat langkah (1; 1,8; 3; 5), hanya tampil di Peta.
- Urutan dengan garis Indonesia di bawah label angka; Tren semua provinsi tipis, Indonesia putus-putus, provinsi
  pilihan vermilion, di HP label ujung dua baris; Tabel reactable yang bisa dicari, diurutkan, dan diklik untuk memilih
  provinsi, kolom angka tidak terlipat.
- Bukti: `dashboard/tests/bukti/tahap4/*-ikhtisar-*.png` di tiga ukuran; overflow bersih.
