# T01-010: Tab Profil Provinsi

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-005, T01-009 |
| Estimasi | 1,5 jam |

## Tujuan
Pengguna memilih satu provinsi dan langsung melihat posisinya: nilai tiap indikator, peringkat dari 38, klaster,
dan tren tiga tahun.

## Konteks
Klik di tab Peta mengisi pilihan provinsi di tab ini (T01-005). Peringkat dihitung per indikator dengan arah yang
jelas (peringkat 1 = Gini tertinggi, % miskin tertinggi, dan seterusnya; disebutkan di label).

## Langkah
1. Provinsi diambil dari "Sorot provinsi" di navbar (plan 02 pola 1), bukan input terpisah. Jika kosong, tab ini
   menampilkan pilihan provinsi dan petunjuk singkat.
2. Baris judul: nama provinsi, wilayah, klaster 2026 beserta warnanya.
3. Tabel indikator (plan 02 pola 7, mengikuti tab Summary ScotPHO): indikator, satuan, nilai 2026, posisi di antara
   38 provinsi (titik provinsi pada garis min-maks dengan tanda median), peringkat dari 38, sparkline 2024-2026.
   Satu tabel, bukan deret kartu angka.
4. Grafik tren kecil Gini dan % miskin 2024-2026 untuk provinsi itu dengan garis nasional sebagai pembanding.
5. Satu kalimat posisi, misalnya "Gini di atas nasional, kemiskinan di bawah nasional", dihitung dari data.

Tambahan dari plan 05 bagian 3.3: kolom posisi dengan cara membaca di kepala kolom; kolom kata "di atas/di bawah median" dengan arah baik-buruk tertulis.

Tambahan dari plan 06 bagian 1 (menggantikan langkah 4): dua grafik tren kecil terpisah untuk Gini Ratio dan penduduk miskin, tidak pernah dua sumbu Y.

## Verifikasi
- DKI Jakarta: Gini 0,435 peringkat 1; Bangka Belitung peringkat 38.
- Semua 38 provinsi bisa dipilih tanpa error, termasuk DKI dengan Gini desa kosong.
- Klik provinsi di Peta mengisi pilihan di sini.

## Di luar scope
Membandingkan dua provinsi berdampingan (prioritas rendah di progress report).

## Hasil
R/tab_profil.R: pilihan provinsi sinkron dua arah dengan Sorot provinsi, kalimat posisi terhadap nasional, tabel 8 indikator 2026 (nilai, garis posisi SVG min-median-maks, peringkat dari 38, kata di atas/di bawah median dengan arah, sparkline 2024-2026), dua grafik tren kecil terpisah (Gini Ratio, penduduk miskin) dengan garis nasional. Verifikasi: DKI Jakarta Gini Ratio 0,435 peringkat 1 dari 38, Gini Ratio desa 'tidak ada data' dengan catatan; klik provinsi di Peta membuka tab ini. Penyimpangan: tanpa sorotan, tab ini menampilkan pilihan provinsi di pita kontrol dan kalimat petunjuk.
