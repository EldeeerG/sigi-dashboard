# T04-001: Nama, logo, rel baru, sumber di kaki halaman

| Item | Nilai |
|---|---|
| Tahap | 4: revisi setelah tinjauan user |
| Status | selesai |
| Dependensi | tidak ada |
| Estimasi | 1,5 jam |

## Tujuan
App memakai nama baru; rel tidak lagi punya tab yang menyambung ke tepi halaman dan berisi ringkasan Indonesia serta
provinsi pilihan; sumber data ada di kaki setiap halaman.

## Konteks
Plan 11 bagian 3.1 dan 3.2. Kritik user 2 sampai 3.

## Langkah
1. Ganti nama menjadi SIGI (Sebaran Indeks Gini Indonesia) di `shell.R`, `app.R` (judul jendela), PRODUCT.md, DESIGN.md,
   surface brief, memori project.
2. Tab: semua berjarak dari tepi rel; tab aktif isi penuh, lainnya warna muda dengan teks berwarna; buang garis 6 px di
   tepi halaman; judul halaman diberi garis bawah warna halaman.
3. Rel: blok "Indonesia sekarang" (Gini dan penduduk miskin nasional tahun terakhir dengan arah perubahan) dan blok
   "Provinsi pilihan" (nama, Gini, tombol kembali ke Indonesia), keduanya `uiOutput`.
4. Kaki halaman dengan sumber lengkap di keempat halaman; hapus catatan "BPS, Maret 2024-2026" dari rel.
5. Versi HP: tab tetap empat kolom; blok rel ringkas satu baris.

## Verifikasi
- Screenshot 1366 dan 375 tiap halaman; `tools/overflow_check.R` bersih.

## Di luar scope
Kontrol indikator dan tahun (T04-002).

## Hasil
Selesai 4 Desember 2026.
- Nama SIGI dengan kepanjangan di rel dan judul jendela; logo kurva tetap, tanpa menyebut nama Lorenz. PRODUCT.md,
  DESIGN.md, `design.json`, surface brief, dan memori project diperbarui.
- Tab rel berjarak dari tepi, warna muda dengan teks berwarna, tab aktif penuh; garis 6 px dibuang; judul halaman diberi
  batang 72 px warna halaman.
- Blok Indonesia (Gini dan penduduk miskin 2026 dengan arah sejak 2024) dan blok provinsi pilihan dengan tombol
  "Kembali ke Indonesia".
- Kaki halaman berisi sumber lengkap dan catatan rata-rata provinsi.
- Penyimpangan: di HP blok Indonesia disembunyikan, karena panel Indonesia sudah ada tepat di bawah kontrol; blok
  provinsi pilihan tetap tampil.
