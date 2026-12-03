# 12: Revisi tahap 5: peta yang utuh, grafik yang bersih, dan rel yang rapi

Lanjutan dari plan 11. Pada 4 Desember 2026 user melihat preview hasil tahap 4 dan memberi tujuh catatan. Dua di
antaranya ternyata bug yang lebih luas dari yang terlihat. Plan ini mengganti beberapa keputusan plan 11; bagian 5
menyebut mana saja. Deploy (T04-009) menunggu tahap ini selesai.

## 1. Catatan user (4 Desember)

1. Pemilih tahun sebaiknya seperti kotak "Cari provinsi" (dropdown), bukan penggeser.
2. Kaki halaman berisi daftar sumber terasa aneh; lebih baik seperti situs umum, misalnya hak cipta.
3. Peta Indonesia terlalu sempit, lebarnya seperti tidak cukup.
4. Blok rel "Indonesia, Maret 2026" membandingkan dengan dua tahun lalu (2024). Aneh.
5. Warna kelompok di scatter Pola seperti tercampur dengan warna pulau.
6. Ruang di bawah logo dan tulisan SIGI masih terlalu kosong.
7. Nama menu di rel sebaiknya bahasa Inggris; "Pola", "Bandingkan", "Kelompok" terasa aneh untuk menu dashboard.

## 2. Penyebab yang ditemukan

| No | Catatan | Penyebab |
|---|---|---|
| P1 | 3 | Peta tertarik tegak dua kali lipat: skala bujur 7,1 px per derajat, lintang 14,2 px. Opsi `left`, `right`, `top`, `bottom` yang semuanya diisi membuat echarts mengisi kotak tanpa menjaga rasio. Batas timur Papua (garis lurus 141 derajat BT) menempel di tepi grafik, jadi tampak terpotong. Diuji di browser: `preserveAspect = "contain"` (echarts 6) membuat skala sama, 7,14 px per derajat di kedua arah. Akibatnya peta di lembar 2/3 lebar hanya setinggi sekitar 200 px. |
| P2 | 5 | Bug, bukan soal palet saja. Grafik digambar ulang dengan `dispose = FALSE` supaya bergerak halus, dan echarts menggabungkan opsi baru dengan yang lama. Seri yang tidak ada di opsi baru tidak dihapus. Setelah ganti ke Kelompok, seri Kalimantan, Sulawesi, dan Maluku-Papua lama tetap tergambar: 57 titik untuk 38 provinsi. |
| P3 | (temuan) | Bug yang sama di tempat lain: mematikan "Garis tren" tidak menghapus garisnya; di Bandingkan, mengganti tiga provinsi menjadi satu tetap menyisakan garis provinsi lama. Bump chart dan grafik lain yang jumlah serinya berubah perlu diperiksa. |
| P4 | 5 | Setelah bug diperbaiki pun, palet pulau (enam warna) memakai teal dan ungu yang juga dipakai dua kelompok, dengan arti berbeda. |
| P5 | 6 | Jarak dari subjudul merek ke tab pertama sekitar 70 px, lebih besar dari jarak lain di rel (8 sampai 24 px). |

## 3. Keputusan

### 3.1 Bug seri tertinggal (P2, P3), dikerjakan pertama
- Grafik yang tidak dianimasikan antartahun (tren Bandingkan, bump chart, dan grafik lain yang serinya bergantung pada
  provinsi yang dipilih) digambar ulang penuh (`dispose = TRUE`). Tidak ada gerak yang hilang, karena grafik ini tidak
  berubah oleh tombol Putar.
- Scatter Pola tetap bergerak antartahun, jadi jumlah serinya dibuat tetap: enam slot titik (kelompok memakai tiga, tiga
  sisanya kosong) dan satu slot garis tren (kosong saat dimatikan). Slot kosong tidak muncul di legenda.
- Tes baru membaca jumlah seri dan titik dari browser setelah setiap pergantian, karena `test_server.R` hanya melihat
  opsi baru di R dan tidak bisa menangkap penggabungan di browser.

### 3.2 Peta dan tata letak Ikhtisar (P1)
- Peta memakai `preserveAspect = "contain"` dengan sedikit ruang di kiri dan kanan, supaya batas Papua tidak menempel.
- Lembar utama (Peta, Urutan, Tren, Tabel) selebar area konten. Di 1366 px, peta jadi sekitar 1000 px lebar dan 370 px
  tinggi, tanpa ruang kosong di atas dan bawah.
- Di bawahnya satu baris: panel Indonesia atau provinsi (1/3) dan empat angka kunci dalam kisi 2 x 2 (2/3).
- Tinggi lembar mengikuti tampilan: peta sekitar 420 px, Urutan tetap memanjang, Tren 470 px, Tabel 470 px.

### 3.3 Pemilih tahun (catatan 1)
- Tahun dipilih lewat dropdown bergaya sama dengan "Cari provinsi", di Ikhtisar, Bandingkan, dan Pola. Ukurannya tetap
  sama berapa pun jumlah tahunnya, jadi alasan plan 11 bagian 3.3 tetap terpenuhi.
- Tombol Putar kuning tetap ada di samping dropdown (jawaban nomor 1).

### 3.4 Kaki halaman (catatan 2)
- Kaki halaman berisi satu baris hak cipta dan satu tautan sumber data ke situs BPS, seperti situs data umumnya. Daftar
  survei per indikator dan catatan rata-rata provinsi dihapus dari situs; laporan yang memuatnya. Label "rata-rata
  provinsi" di panel tetap ada, jadi pengunjung tetap tahu angka mana yang bukan angka resmi.
- Teksnya "© 2026 SIGI. Data: BPS", dengan "BPS" bertaut ke bps.go.id (jawaban nomor 2).

### 3.5 Rel (catatan 4, 6, 7)
- Blok Indonesia membandingkan dengan tahun sebelumnya: "turun dari 0,375 (2025)", bukan dari 2024.
- Jarak merek ke tab pertama dirapatkan menjadi 28 px, sama dengan jarak tab ke blok Indonesia; tidak ada isi baru
  yang ditambahkan hanya untuk mengisi ruang.
- Nama menu di rel dalam bahasa Inggris: Overview, Compare, Patterns, Clusters. Hanya menu; judul halaman, kalimat,
  dan label grafik tetap bahasa Indonesia (jawaban nomor 3).

### 3.6 Palet pulau (P4)
- Palet pulau tidak lagi memakai warna kelompok (teal, ungu, kuning) dan vermilion. Usulan: Sumatera ultramarine, Jawa
  oranye, Bali-Nusa Tenggara hijau, Kalimantan sienna, Sulawesi ink-soft, Maluku-Papua mawar `#c4477a` (warna baru,
  hanya untuk pulau).
- Gambar laporan yang memakai warna pulau diekspor ulang.

## 4. Task tahap 5

| ID | Judul | Isi |
|---|---|---|
| T05-001 | Seri tertinggal | Bagian 3.1, plus tes browser |
| T05-002 | Peta dan tata letak Ikhtisar | Bagian 3.2 |
| T05-003 | Pemilih tahun dropdown | Bagian 3.3 |
| T05-004 | Rel: menu, jarak, tahun pembanding | Bagian 3.5 |
| T05-005 | Kaki halaman hak cipta | Bagian 3.4 |
| T05-006 | Palet pulau | Bagian 3.6 |
| T05-007 | Uji, sisir, tinjauan | Kedua tes, tes browser, sapuan tiga ukuran, dokumen |

Rincian ada di `tasks/tahap-5-revisi/`. T04-009 (deploy) bergantung pada T05-007.

## 5. Bagian plan lama yang digantikan

| Plan lama | Bagian | Diganti oleh |
|---|---|---|
| 11 | 3.3, penggeser tahun dengan tombol putar bawaan | 3.3 di sini |
| 11 | 3.2, sumber lengkap di kaki setiap halaman | 3.4 di sini |
| 11 | 3.2, blok Indonesia dengan arah sejak tahun pertama | 3.5 di sini |
| 09 | Nama halaman di rel (Ikhtisar, Bandingkan, Pola, Kelompok) | 3.5 di sini |
| 09 dan 11 | Lembar peta 2/3 dengan panel provinsi di sampingnya | 3.2 di sini |
| DESIGN.md | Palet pulau (teal untuk Sulawesi, ungu untuk Kalimantan) | 3.6 di sini |

## 6. Pertanyaan Terbuka

Semua terjawab 4 Desember 2026; jawaban ada di bawah tiap pertanyaan.

1. Pemilih tahun jadi dropdown. Apakah tombol Putar (memutar 2024 sampai 2026) tetap ada di sebelahnya, atau dibuang?
   Jawaban: tetap, di samping dropdown.
2. Teks hak cipta di kaki halaman. Usulan: "© 2026 SIGI. Data: Badan Pusat Statistik." PRODUCT.md melarang nama tim di
   situs; jika ingin nama kelompok atau anggota, aturan itu ikut berubah.
   Jawaban: "© 2026 SIGI. Data: BPS", tanpa nama tim.
3. Bahasa Inggris hanya untuk nama menu di rel, atau juga judul halaman (misalnya "OVERVIEW: GINI RATIO 2026")? Isi
   grafik, kalimat, dan label tetap bahasa Indonesia, karena pengunjungnya orang Indonesia.
   Jawaban: menu saja.

## Log Revisi

- 4 Desember 2026: dibuat.
- 4 Desember 2026: jawaban Pertanyaan Terbuka 1 sampai 3 dimasukkan ke bagian 3.3, 3.4, 3.5.
