# T07-006: Rel tanpa blok provinsi pilihan

| Item | Nilai |
|---|---|
| Tahap | 7: menutup celah rumusan masalah 1 |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 30 menit |

## Tujuan
Rel hanya berisi merek, menu, dan blok Indonesia; kembali ke Indonesia lewat tombol di panel provinsi Overview.

## Konteks
Plan 14 bagian 3.4. Blok provinsi pilihan mengulang panel provinsi di Overview.

## Langkah
1. Hapus `province_block()` dan `uiOutput("rail_prov")`.
2. Tombol `back_id` "Kembali ke Indonesia" di panel provinsi Overview, di samping "Bandingkan".
3. Sesuaikan tes yang memakai `rail_prov` dan CSS HP.

## Verifikasi
- Tombol mengembalikan Overview ke Indonesia (diamati di browser); `test_server.R` lulus; overflow bersih.

## Di luar scope
Isi blok Indonesia.

## Hasil
Selesai 4 Desember 2026. `province_block()` dan `rail_prov` dihapus; tombol "Kembali ke Indonesia" di panel provinsi
Overview, di bawah "Bandingkan". Tes server dan cek browser disesuaikan (langkah kembali kini lewat Overview).
