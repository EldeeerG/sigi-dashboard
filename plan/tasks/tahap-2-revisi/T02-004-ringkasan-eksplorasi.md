# T02-004: Ringkasan dan Eksplorasi

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | T02-002, T02-003 |
| Estimasi | 2 jam |

## Tujuan
Halaman Ringkasan mengikuti layar pertama kontrak; Eksplorasi memakai grafik ggiraph dan tabel reactable tanpa teks redundan.

## Konteks
Plan 08 bagian 4. Isi dan kalimat temuan tahap 1 tetap.

## Langkah
1. Ringkasan: judul temuan, satu kalimat, lempeng Gini Ratio, empat angka kunci, jawaban empat pertanyaan, arah kebijakan.
2. Eksplorasi: ganti semua grafik ke ggiraph dan tabel ke reactable; hapus baris cara membaca dan keterangan arah; sumber satu baris pendek.
3. Kontrol tahun tetap satu baris di atas konten.

## Verifikasi
- Tidak ada teks 'Cara membaca', 'makin tinggi', 'Lebih gelap' di UI (grep).
- test_server.R lulus; angka judul sama dengan tahap 1.

## Di luar scope
Halaman lain.

## Hasil
Selesai 3 Des 2026.

- Ringkasan: judul temuan (dua baris di 1366x768), satu kalimat, lempeng Gini Ratio Maret 2026, empat angka kunci,
  "Empat temuan" (sebelumnya "Jawaban empat pertanyaan penelitian"), lalu arah kebijakan per kelompok. Tautan jawaban
  menjadi "Buka Eksplorasi" atau "Buka Analisis", karena navigasinya sekarang halaman di rel, bukan tab.
- Lempeng dipindah ke `R/plate.R` sebagai komponen: `plate_frame(id)` dan `plate_server(id, layer)`. Ringkasan dan Peta
  memakainya tanpa salinan kode. Sorotan dari "Cari provinsi" dan klik ke profil berlaku di kedua halaman.
- Kolom `direction` ("makin tinggi makin timpang/buruk/baik") dihapus dari metadata indikator; caption sekarang hanya
  satuan, periode, dan sumber.
- Eksplorasi sudah memakai ggiraph dan reactable sejak T02-002; caption-nya pendek dan tidak ada lagi baris cara
  membaca. Kontrol tahun tetap satu baris di atas.
- Verifikasi: grep "Cara membaca|makin tinggi|Lebih gelap" di dashboard/R dan app.R kosong; test_server.R 1642 output,
  0 gagal (termasuk lempeng Ringkasan); angka judul dan angka kunci sama dengan tahap 1 (0,368; 8,8 kali; 2,0 kali;
  r = 0,17, p = 0,31).

Penyimpangan dari plan:
- Empat angka kunci berada tepat di bawah lempeng, tetapi tidak masuk layar pertama 1366x768 karena lempeng setinggi
  sekitar 430 px. Lempeng diutamakan karena itu inti arah atlas.
