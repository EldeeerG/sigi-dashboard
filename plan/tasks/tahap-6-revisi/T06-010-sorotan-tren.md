# T06-010: Sorotan Tren

| Item | Nilai |
|---|---|
| Tahap | 6: revisi setelah percobaan 4 Desember sore |
| Status | belum |
| Dependensi | tidak ada |
| Estimasi | 45 menit |

## Tujuan
Menyorot garis provinsi di Tren Overview menampilkan nama dan nilainya, dan garis Indonesia tetap terlihat.

## Konteks
Plan 13 bagian 2 (P9) dan 3.8. `trend_all_chart()` di `page_ikhtisar.R`: 38 garis tipis, Indonesia putus-putus, provinsi
pilihan vermilion; tooltip per titik.

## Langkah
1. Garis provinsi: `triggerLineEvent = TRUE`; label ujung tersembunyi biasa dan tampil saat disorot
   (`endLabel.show = FALSE`, `emphasis.endLabel.show = TRUE`) berisi nama dan nilai tahun terakhir.
2. Garis Indonesia dan provinsi pilihan: `blur` dengan opacity penuh supaya tidak memudar.
3. Label ujung yang tampil saat sorot tidak menimpa label Indonesia (`labelLayout` atau posisi), diperiksa untuk provinsi
   yang nilainya dekat dengan Indonesia.
4. Klik pada garis (bukan hanya titik) tetap memilih provinsi.
5. Versi HP: label dua baris seperti mode sempit yang ada.

## Verifikasi
- Hover sungguhan dengan mouse (chromote `Input.dispatchMouseEvent`) di tengah ruas garis DKI Jakarta dan satu provinsi
  dekat garis Indonesia: screenshot memperlihatkan nama dan nilainya, garis Indonesia tetap tegas.
- `tools/series_check.R` dan `test_server.R` lulus.

## Di luar scope
Tooltip grafik lain.

## Hasil
