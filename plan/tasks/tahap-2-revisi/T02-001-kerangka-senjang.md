# T02-001: Kerangka rel samping dan tema Senjang

| Item | Nilai |
|---|---|
| Tahap | 2: revisi mayor tampilan |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1,5 jam |

## Tujuan
App memakai rel samping hijau atlas dengan nama Senjang, navigasi enam halaman, dan kolom cari provinsi; tema kertas dan huruf Source Serif 4 / Source Sans 3; tanpa identitas kelompok.

## Konteks
Plan 08 bagian 1, 3, 4. Sekarang app memakai page_navbar dengan tab di atas dan kaki halaman identitas.

## Langkah
1. Ganti page_navbar dengan page_sidebar: rel berisi nama, subjudul '38 provinsi, 2024-2026', enam tautan halaman, kolom cari provinsi (menggantikan Sorot provinsi di navbar).
2. Isi halaman memakai navset_hidden; tautan rel memanggil nav_select; tautan aktif ditandai.
3. Tema bslib dan R/style.R mengikuti palet kontrak; font lewat font_google.
4. Hapus kaki halaman identitas, deretan '·', dan judul laporan; judul tab browser 'Senjang'.
5. Rel bisa dilipat di HP (perilaku bawaan sidebar bslib).

## Verifikasi
- App terbuka di 1366x768 dan 375x812 tanpa error konsol; rel tampil di kiri, enam halaman bisa dibuka.
- Tidak ada string 'Kelompok', 'SID205', NIM, atau ' · ' di UI (grep di dashboard/R dan app.R).
- test_server.R lulus.

## Di luar scope
Isi grafik dan peta (T02-002, T02-003).

## Hasil
page_sidebar dengan rel hijau atlas (Senjang, 38 provinsi 2024-2026, enam tautan dari radioButtons bergaya navigasi, kolom Cari provinsi), isi halaman lewat navset_hidden, go_to_page() untuk perpindahan dari peta dan Ringkasan; tema Source Sans 3 / Source Serif 4, palet atlas di R/charts.R dan R/style.R; kaki halaman identitas dan bagian Penyusun dihapus; ' · ' di Profil diganti. Verifikasi: 1366x768 dan 375x812 tanpa error konsol; grep identitas kelompok kosong; test_server.R 1.719 output, 0 gagal. Penyimpangan: di layar di bawah 576 px rel terlipat, jadi ditambah bilah judul hijau 'Senjang' yang hanya tampil di layar sempit; warna klaster diganti biru-oker-hijau (validasi semua pasangan ΔE 13,7) karena oranye lama bentrok dengan palet atlas.
