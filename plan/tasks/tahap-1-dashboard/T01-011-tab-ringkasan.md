# T01-011: Tab Ringkasan

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-007, T01-008, T01-009 |
| Estimasi | 1 jam |

## Tujuan
Halaman pertama memberi jawaban penelitian dalam satu layar untuk pengunjung yang datang dari QR poster.

## Konteks
Dikerjakan setelah tab lain supaya semua angkanya diambil dari fungsi yang sama, bukan diketik ulang. Temuan utama
dari progress report: ketimpangan dan kemiskinan adalah dua masalah berbeda; Jawa paling timpang; kesenjangan
antarprovinsi paling lebar pada kemiskinan.

## Langkah
1. Kalimat temuan utama sebagai judul halaman.
2. Empat angka kunci dalam satu baris teks besar tanpa kotak warna: Gini Ratio nasional Maret 2026 (0,368 dan
   perubahan dari 2025), kesenjangan penduduk miskin antarprovinsi (8,8 kali), kesenjangan Gini Ratio antarprovinsi
   (2,0 kali), korelasi Gini Ratio dengan penduduk miskin (r = 0,17, tidak signifikan).
3. Empat jawaban rumusan masalah, masing-masing dua kalimat dan tautan ke tab yang memuat buktinya.
4. Saran kebijakan per klaster.
5. Baris kecil sumber data dan periode.

Langkah 2 sudah disesuaikan dengan plan 04 bagian 1.2: angka "6 provinsi" dipindah ke bagian tren Eksplorasi.

## Verifikasi
- Semua angka di halaman ini sama dengan tab asalnya (dicek satu per satu).
- Halaman muat di satu layar 1366x768 tanpa gulir untuk judul dan angka kunci.
- Tautan ke tiap tab berpindah ke tab yang benar.

## Di luar scope
Teks panjang latar belakang (ada di laporan).

## Hasil
R/tab_ringkasan.R: judul temuan, kalimat pendukung, empat angka kunci (0,368 turun 0,007; 8,8 kali; 2,0 kali; r = 0,17 tidak signifikan), empat jawaban rumusan masalah dengan tautan ke tab dan sub-tab yang tepat, tabel arah kebijakan per klaster, baris periode dan sumber. Semua angka dari fungsi analisis. Verifikasi: judul dan angka kunci muat di layar pertama 1366x768; tautan berpindah ke tab. Penyimpangan: tautan jawaban 2-4 juga memilih sub-tab Analisis yang sesuai.
