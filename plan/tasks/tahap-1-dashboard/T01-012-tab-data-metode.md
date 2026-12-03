# T01-012: Tab Data dan Metode

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-004 |
| Estimasi | 1 jam |

## Tujuan
Satu tab rujukan berisi data yang bisa diunduh, ringkasan pre-processing, sumber, dan arti istilah.

## Konteks
Menggantikan tab Data, Pre-processing, dan Tentang di rancangan progress report (plan induk bagian 3.1). Atribusi BIG
wajib karena batas provinsi diturunkan dari datanya.

## Langkah
1. Tabel `DT` data bersih dengan filter tahun dan wilayah, nama kolom yang mudah dibaca, tombol unduh CSV.
2. Ringkasan 8 tahap pre-processing dalam daftar pendek, dengan angka nyata (jumlah nilai kosong, duplikat, provinsi
   outlier dan alasan tidak dihapus).
3. Metode: satu paragraf per metode (deskriptif, ANOVA, regresi, k-means) dan asumsi yang diuji.
4. Glosarium: Gini ratio, TPT, IPM, rata-rata lama sekolah, pengeluaran per kapita, z-score, klaster.
5. Sumber: BPS (tabel Gini, kemiskinan, IPM, TPT, PDRB), BIG (batas wilayah, dengan nama layanan dan edisi).
6. Identitas: Kelompok 1 SID205, nama dan NIM tiga anggota, mata kuliah, program studi.

## Verifikasi
- Unduh CSV menghasilkan file dengan baris sesuai filter.
- Angka di ringkasan pre-processing sama dengan output script kelompok.

## Di luar scope
Penjelasan statistika panjang (ada di Bab 2 laporan).

## Hasil
R/tab_data.R dan preprocessing_summary() di analysis.R: tabel DT dengan filter tahun dan wilayah, angka format Indonesia, unduh CSV sesuai filter; delapan tahap pengolahan dengan angka dari data (nilai kosong Gini Ratio desa 3 sel dan PDRB 38 sel, duplikat 0, nilai tidak logis 0, outlier 2026 per indikator); metode; glosarium 13 istilah; sumber BPS dan BIG; batasan; penyusun. Penyimpangan: NIM dua anggota lain belum dicantumkan karena belum diketahui (hanya NIM Anggota A dari nama file).
