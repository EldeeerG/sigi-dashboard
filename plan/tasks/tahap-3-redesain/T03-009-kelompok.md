# T03-009: Halaman Kelompok

| Item | Nilai |
|---|---|
| Tahap | 3: redesain total |
| Status | selesai |
| Dependensi | T03-005 |
| Estimasi | 1,5 jam |

## Tujuan
Menjawab rumusan masalah 4: tiga kelompok provinsi di peta, profil tiap kelompok, anggota, dan satu kalimat saran
kebijakan per kelompok.

## Konteks
Plan 09 bagian 3.2. Jumlah klaster tetap tiga (kontrol k dibuang karena teknis). Saran kebijakan disamakan dengan
laporan.

## Langkah
1. Peta berwarna klaster memakai modul T03-005.
2. Profil klaster: radar atau koordinat paralel, dipilih setelah dicoba dengan data asli.
3. Klik klaster menyorot anggotanya di peta dan profil; daftar anggota.
4. Satu kalimat saran kebijakan per klaster.

## Verifikasi
- Anggota 6, 8, 24 provinsi.
- Klik klaster menyorot di dua grafik.

## Di luar scope
Mengubah metode klaster.

## Hasil
Selesai 3 Desember 2026. `R/page_kelompok.R`: peta berwarna kelompok (teal, ungu, kuning; kelompok termiskin tidak
diberi warna peringatan), radar skor baku lima indikator, tiga lembar kelompok sebagai tombol (nama, jumlah, satu
kalimat saran, anggota). Klik lembar menyorot anggota di peta dan bentuknya di radar; klik lagi menampilkan semua.

Verifikasi: anggota 6, 8, 24; screenshot `1440-kelompok.png` dan `375-kelompok.png`.

Penyimpangan dari plan: radar dipilih (bukan koordinat paralel) karena lima indikator dan tiga kelompok terbaca sebagai
tiga bentuk. Kalimat saran diringkas dari naskah lama di `dashboard/lama/tab_analisis.R` dan perlu disamakan dengan
Bab 5 laporan sebelum dibekukan.
