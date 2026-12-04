# T07-009: Panel ponsel, batal pilih, label scatter

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Pilihan provinsi bisa dibatalkan dari grafik mana pun, panel Overview di HP selalu menampilkan pilihan terbaru, dan label provinsi pilihan di scatter tidak terpotong.

## Konteks
Plan 14 bagian 3.4. User bertanya cara mengembalikan pilihan ke bawaan dari Patterns; saat tes ditemukan panel Overview di HP tidak tergambar ulang setelah provinsi dipilih di halaman lain.

## Langkah
1. `toggle_province()` di `shell.R`: klik pada provinsi yang sudah terpilih kembali ke Indonesia; dipakai semua klik grafik.
2. `ik_prov` selalu dirender (`suspendWhenHidden = FALSE`).
3. Label provinsi pilihan di scatter rata kanan atau kiri di dekat tepi (`edge_align()`).

## Verifikasi
- Tes server: klik kedua membatalkan pilihan; alur HP pilih di Patterns lalu buka Overview menampilkan provinsi dan tombol kembali.

## Di luar scope
Grafik lain.

## Hasil
Selesai 4 Desember 2026.
- Bug HP: di 375 px, setelah memilih provinsi di Patterns lalu membuka Overview, `.clientdata_output_ik_prov_hidden` tetap
  true dan panel tertahan "recalculating" lebih dari 20 detik (di 1366 px kembali false). Dengan `ik_prov` selalu
  dirender, panel langsung menampilkan Aceh dan tombol kembali.
- echarts4r mengirim klik dengan prioritas event, jadi klik kedua pada titik yang sama memang sampai ke server.
- Kotak cari, baris tabel, dan chip anggota kelompok tetap hanya memilih.
