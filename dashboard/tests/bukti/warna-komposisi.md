# Warna dan komposisi, diukur

Screenshot di `senjang/`, 3 Desember 2026, diukur dengan `Rscript tools/measure_frame.R` (JPG dikonversi ke PNG dulu).
Aturan dari CLAUDE.md workspace, bagian Warna dan komposisi.

"Bingkai" artinya area konten di luar rail dan di luar lempeng peta. Lempeng adalah konten utama, jadi warna tanahnya
tidak dihitung sebagai aksen.

| Layar | Saturasi latar | Piksel netral di bingkai | Piksel aksen di bingkai | Merah atlas, seluruh layar |
|---|---|---|---|---|
| 1366 Ringkasan | 0,02 | 99,8% | 0% | 0% |
| 1366 Peta, sorot Papua Tengah | 0,02 | 100% | 0% | 0% |
| 1366 Eksplorasi | 0,02 | 95% | 0% | 0% |
| 1366 Analisis | 0,02 | 99,9% | 0% | 0% |
| 1366 Profil Papua Tengah | 0,02 | 99,5% | 0,2% | 0,1% |
| 1366 Data | 0,02 | 100% | 0% | 0% |
| 1024 Ringkasan | 0,02 | 99% | 0% | 0% |
| 375 Ringkasan | (bilah judul hijau) | 91,5% | 0,4% | 0% |

Rail hijau atlas: saturasi 0,55, kecerahan 0,34. Rail ini warna sekunder yang gelap, bukan aksen, karena aturan aksen
meminta saturasi di atas 0,45 dan terang. Rail mengisi 18% layar di 1366 dan 24% di 1024.

Bacaan:
- Latar di bawah 0,15 di semua layar.
- Aksen jauh di bawah 10%. Merah atlas hanya muncul untuk provinsi yang dipilih: label di laut pada peta, titik pada
  tabel Profil, dan garis tren Profil. Label sorotan di peta terlalu kecil untuk tertangkap pengukuran (di bawah 0,05%).
- Pembagian 60-30-10 tidak tercapai secara harfiah. Bingkainya hampir seluruhnya netral, rail adalah bagian sekunder,
  dan warna ada di konten (peta tanah, grafik biru atlas). Ini sesuai kontrak arah: halaman kertas yang tenang dengan
  lempeng berwarna.
- Titik fokus: headline dan lempeng sama-sama mulai di tepi kiri konten, jadi keduanya berada di satu garis baca
  vertikal. Pusat lempeng ada di 0,59 lebar layar pada 1366 dan 0,62 pada 1024, yaitu tengah area konten di kanan rail.
  Tepi kirinya di 0,25 lebar layar (1366) dan 0,33 (1024): pada 1024 tepi lempeng tepat di garis sepertiga.
