# T01-006: Tab Eksplorasi: sebaran dan tren

| Item | Nilai |
|---|---|
| Tahap | 1: dashboard sampai online |
| Status | selesai |
| Dependensi | T01-004 |
| Estimasi | 1,5 jam |

## Tujuan
Bagian pertama tab Eksplorasi menjawab "provinsi mana yang paling timpang, wilayah mana, kota atau desa, dan ke mana
arahnya" lewat empat grafik.

## Konteks
Grafik padanannya di laporan: `03_ranking_gini.png`, `04_boxplot_wilayah.png`, `05_kota_vs_desa.png`,
`08_tren_gini.png`. Versi dashboard interaktif dan mengikuti tahun yang dipilih. Judul tiap grafik berupa kalimat
temuan, bukan nama variabel (contoh: "Gini kota lebih tinggi dari desa, kecuali di Maluku-Papua").

## Langkah
1. Kontrol tahun di sidebar tab, berlaku untuk semua grafik kecuali tren.
2. Ranking Gini 38 provinsi: batang horizontal terurut, garis Gini nasional tahun itu dari `nasional.csv`, batang
   Jawa dibedakan dengan nilai warna, bukan hue baru.
3. Sebaran per wilayah: strip plot titik per provinsi dengan penanda rata-rata wilayah, hover nama provinsi
   (plan 02 pola 5; menggantikan boxplot).
4. Kota vs desa: rata-rata Gini kota dan desa per wilayah, batang berdampingan.
5. Tren (plan 02 pola 6 dan bagian 1.1): tanpa provinsi sorotan, garis rata-rata per wilayah berlabel langsung. Dengan
   sorotan, 38 garis provinsi abu-abu tipis, provinsi sorotan berwarna aksen, tertinggi dan terendah 2026 berlabel.
   Garis nasional abu-abu gelap putus-putus di keduanya. Pilihan variabel Gini atau % miskin. Sumbu X hanya tiga
   tahun dengan keterangan "3 titik waktu".
6. Sorotan provinsi juga berlaku di ranking dan strip plot.
7. Judul kalimat temuan dihitung dari data tahun terpilih jika bisa (misalnya nama wilayah tertinggi), selain itu
   teks tetap.

Tambahan dari plan 04 bagian 1.2 dan 1.5: daftar enam provinsi "penduduk miskin turun, Gini Ratio naik" dengan besar perubahan dan catatan galat sampel Susenas; label wilayah memakai "rata-rata provinsi".

Tambahan dari plan 05 bagian 3.1: wilayah diurutkan menurut rata-rata; kalimat cara membaca strip plot.

Tambahan dari plan 06 bagian 1 dan 1.2 (menggantikan batang kota-desa dan sidebar): dumbbell kota-desa per wilayah diurutkan menurut selisih, hanya provinsi yang punya kedua angka (Jawa tanpa DKI, dengan keterangan); pita kontrol di atas; sumbu tetap lintas tahun. Verifikasi: rata-rata Gini Ratio kota Jawa 2026 pada dumbbell 0,382.

## Verifikasi
- Ganti tahun 2024, 2025, 2026: keempat grafik berubah dan tidak ada error.
- Garis nasional 2026 di 0,368.
- Rata-rata Gini desa Maluku-Papua 2026 = 0,357 dan kota 0,274 (angka progress report).

## Di luar scope
Tabel kesenjangan dan korelasi (T01-007).

## Hasil
R/tab_eksplorasi.R: strip plot wilayah (urut menurut rata-rata, penanda rata-rata, garis nasional), dumbbell kota-desa (kota_desa_means() di analysis.R, hanya provinsi dengan kedua angka), tren 2024-2026 (tanpa sorotan: rata-rata wilayah berlabel; dengan sorotan: 38 garis abu-abu, sorotan oranye, tertinggi dan terendah berlabel), tabel enam provinsi penduduk miskin turun-Gini Ratio naik dengan catatan galat sampel. Verifikasi di browser: judul 'Gini Ratio rata-rata provinsi tertinggi di Jawa', 'Gini Ratio kota lebih tinggi daripada desa di 5 dari 6 wilayah; di Maluku-Papua sebaliknya', 'Gini Ratio nasional turun dari 0,379 (2024) ke 0,368 (2026)'; label ujung garis direnggangkan (spread_labels) setelah bertumpuk. Penyimpangan: ranking 38 provinsi tidak diulang di Eksplorasi karena sudah ada di bawah peta (tab Peta) dengan isi yang sama; pilihan Gini Ratio atau penduduk miskin untuk tren diletakkan tepat di atas grafik tren karena hanya berlaku untuk grafik itu.
