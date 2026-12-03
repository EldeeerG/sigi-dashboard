# T01-009: Tab Analisis: clustering

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-004 |
| Estimasi | 1,5 jam |

## Tujuan
Bagian Pengelompokan di tab Analisis menampilkan hasil k-means 2026 dengan k yang bisa digeser, dan menjelaskan
kenapa k = 3 yang dipakai.

## Konteks
Fungsi `cluster()` dan `label_clusters()` dari T01-003. Clustering hanya untuk 2026, sesuai script kelompok. Demo
presentasi menggeser jumlah klaster, jadi slider wajib ada.

## Langkah
1. Slider k dari 2 sampai 6, default 3.
2. Elbow plot k = 1 sampai 8 dengan titik k terpilih ditandai aksen.
3. Tabel profil klaster: nama (k = 3) atau nomor, jumlah anggota, rata-rata lima variabel dalam satuan asli.
4. Scatter % miskin vs Gini diwarnai klaster dengan hover nama provinsi.
5. Daftar anggota per klaster.
6. Saat k = 3: nama klaster (plan 03 bagian 6) dan saran kebijakan per klaster dari progress report (klaster
   kemiskinan tinggi: pengentasan kemiskinan dan pendidikan; klaster pengeluaran dan ketimpangan tinggi: pemerataan
   pendapatan dan lapangan kerja). Saat k lain: keterangan bahwa nama dan saran hanya disusun untuk 3 klaster.
7. Semua teks bagian ini mengikuti plan 03 bagian 5.5.

Tambahan dari plan 04 bagian 1.3: silhouette untuk k terpilih di samping elbow, dan teks pemilihan k dari plan 04. Verifikasi: k = 2 menampilkan 0,36, k = 3 menampilkan 0,29.

Tambahan dari plan 05 bagian 2 dan 3.2: grafik profil z-score sebagai tampilan utama dengan kalimat per klaster dari z-score di atas ±0,5; peta kecil klaster; elbow dan silhouette pindah ke accordion "Pemilihan jumlah klaster".

Tambahan dari plan 06 bagian 2.3: warna klaster tetap per nama (Ketimpangan lebih rendah biru, Pengeluaran dan ketimpangan tinggi oranye, Kemiskinan tinggi aqua); sorotan di grafik klaster memakai cincin tinta utama; untuk k > 3 peta dan scatter tidak diwarnai, profil menjadi panel kecil per klaster, keanggotaan dari tabel.

## Verifikasi
- k = 3: anggota sama persis dengan progress report (6, 8, 24).
- Semua k dari 2 sampai 6 tampil tanpa error.
- Warna klaster sama dengan peta klaster di tab Peta.

## Di luar scope
Clustering tahun 2024 dan 2025.

## Hasil
Sub-tab Pengelompokan provinsi: slider k 2-6, kalimat ringkas, grafik profil z-score (k <= 3 berwarna dengan legenda; k > 3 satu warna dengan nomor klaster di tiap titik), tabel klaster (ciri dari interpret_cluster, anggota, arah kebijakan untuk k = 3), accordion pemilihan k (teks plan 04, elbow, silhouette). Verifikasi: k = 3 menghasilkan 6, 8, 24 dengan anggota sesuai progress report (tes); k = 5 tampil tanpa error. Penyimpangan: peta kecil klaster tidak dibuat di sub-tab ini; tabel menautkan ke mode Klaster provinsi di tab Peta yang isinya sama, supaya tidak ada dua peta leaflet; arah kebijakan klaster Ketimpangan lebih rendah disusun sendiri karena progress report hanya memuat dua klaster dan perlu disamakan dengan Bab 5.
