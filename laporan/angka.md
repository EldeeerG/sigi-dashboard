# Angka laporan

Ditulis oleh `tools/report_numbers.R` pada 2026-12-08. Jangan disunting tangan.

## Nasional (BPS)

 tahun gini_total persen_miskin
  2024      0.379          9.03
  2025      0.375          8.47
  2026      0.368          8.07

## Pre-processing
baris 114; provinsi 38; tahun 2024, 2025, 2026; duplikat provinsi-tahun 0; nilai di luar rentang 0
missing: gini_desa = 3; pdrb_per_kapita = 38
outlier boxplot 2026: persen_miskin: Papua Pegunungan, Papua Tengah | ipm: DI Yogyakarta, DKI Jakarta, Papua Pegunungan, Papua Tengah | rata_lama_sekolah: Papua Pegunungan, Papua Tengah | pengeluaran_per_kapita: DKI Jakarta, Papua Pegunungan
kategori Gini per tahun:

 Rendah Sedang
      6     32
     11     27
     11     27

kategori IPM per tahun:

 Rendah Sangat Tinggi Sedang Tinggi
      1             2      5     30
      1             3      4     30
      1             5      2     30

## Deskriptif 2024

                    key  n      mean    median        sd       min
             gini_total 38     0.341     0.344     0.046     0.244
              gini_kota 38     0.342     0.342     0.056     0.224
              gini_desa 37     0.306     0.289     0.061     0.196
          persen_miskin 38    11.146    10.130     6.747     4.000
                    tpt 38     4.368     4.140     1.402     1.180
                    ipm 38    73.501    74.075     5.133    54.430
      rata_lama_sekolah 38     8.841     8.885     1.228     4.210
 pengeluaran_per_kapita 38 11591.974 11613.500  2463.450  5707.000
        pdrb_per_kapita 38 84377.342 68596.000 62202.926 18105.000
                  min_prov        max         max_prov    cv
 Kepulauan Bangka Belitung      0.435    DI Yogyakarta 0.134
          Papua Pegunungan      0.456   Sulawesi Barat 0.163
 Kepulauan Bangka Belitung      0.435    Papua Selatan 0.198
                      Bali     32.970 Papua Pegunungan 0.605
          Papua Pegunungan      7.020           Banten 0.321
          Papua Pegunungan     84.150      DKI Jakarta 0.070
          Papua Pegunungan     11.490      DKI Jakarta 0.139
          Papua Pegunungan  19953.000      DKI Jakarta 0.213
          Papua Pegunungan 344383.000      DKI Jakarta 0.737

## Deskriptif 2025

                    key  n      mean    median        sd       min
             gini_total 38     0.336     0.332     0.050     0.222
              gini_kota 38     0.338     0.332     0.057     0.207
              gini_desa 37     0.299     0.275     0.071     0.199
          persen_miskin 38    10.611     9.490     6.551     3.720
                    tpt 38     4.430     4.190     1.389     1.580
                    ipm 38    74.248    74.815     5.196    54.910
      rata_lama_sekolah 38     9.029     9.050     1.240     4.300
 pengeluaran_per_kapita 38 11962.474 11977.500  2543.098  5861.000
        pdrb_per_kapita 38 89419.632 73665.500 65123.403 19111.000
                  min_prov        max         max_prov    cv
 Kepulauan Bangka Belitung      0.441      DKI Jakarta 0.148
              Papua Tengah      0.441      DKI Jakarta 0.168
 Kepulauan Bangka Belitung      0.511            Papua 0.238
                      Bali     30.030 Papua Pegunungan 0.617
                      Bali      6.920            Papua 0.314
          Papua Pegunungan     85.050      DKI Jakarta 0.070
          Papua Pegunungan     11.590      DKI Jakarta 0.137
          Papua Pegunungan  20676.000      DKI Jakarta 0.213
          Papua Pegunungan 367687.000      DKI Jakarta 0.728

## Deskriptif 2026

                    key  n      mean    median       sd      min
             gini_total 38     0.328     0.314    0.050    0.214
              gini_kota 38     0.327     0.326    0.056    0.196
              gini_desa 37     0.294     0.282    0.069    0.191
          persen_miskin 38    10.095     9.135    6.243    3.440
                    tpt 38     4.386     4.095    1.392    1.590
                    ipm 38    74.944    75.380    5.265   55.250
      rata_lama_sekolah 38     9.186     9.220    1.273    4.310
 pengeluaran_per_kapita 38 12391.816 12406.500 2650.031 6002.000
        pdrb_per_kapita  0        NA        NA       NA       NA
                  min_prov       max         max_prov    cv
 Kepulauan Bangka Belitung     0.435      DKI Jakarta 0.152
              Papua Tengah     0.435      DKI Jakarta 0.171
 Kepulauan Bangka Belitung     0.481 Papua Barat Daya 0.236
                      Bali    30.410     Papua Tengah 0.618
                      Bali     7.020            Papua 0.317
          Papua Pegunungan    85.880      DKI Jakarta 0.070
          Papua Pegunungan    11.760      DKI Jakarta 0.139
          Papua Pegunungan 21431.000      DKI Jakarta 0.214
                      <NA>        NA             <NA>    NA

## Urutan Gini 2026

                      nama            wilayah gini_total gini_kota gini_desa
               DKI Jakarta               Jawa      0.435     0.435        NA
                Jawa Barat               Jawa      0.413     0.424     0.312
             DI Yogyakarta               Jawa      0.411     0.412     0.329
             Papua Selatan       Maluku-Papua      0.405     0.284     0.423
                     Papua       Maluku-Papua      0.398     0.320     0.468
                 Gorontalo           Sulawesi      0.384     0.380     0.363
               Papua Barat       Maluku-Papua      0.384     0.283     0.421
                Jawa Timur               Jawa      0.365     0.377     0.326
          Papua Barat Daya       Maluku-Papua      0.362     0.260     0.481
       Nusa Tenggara Barat Bali-Nusa Tenggara      0.358     0.381     0.319
         Sulawesi Tenggara           Sulawesi      0.356     0.362     0.332
          Sulawesi Selatan           Sulawesi      0.355     0.360     0.332
               Jawa Tengah               Jawa      0.354     0.384     0.298
            Kepulauan Riau           Sumatera      0.354     0.356     0.244
            Sulawesi Utara           Sulawesi      0.344     0.341     0.335
                      Bali Bali-Nusa Tenggara      0.342     0.340     0.281
                  Bengkulu           Sumatera      0.340     0.403     0.282
       Nusa Tenggara Timur Bali-Nusa Tenggara      0.319     0.273     0.307
              Papua Tengah       Maluku-Papua      0.315     0.196     0.325
            Sulawesi Barat           Sulawesi      0.314     0.418     0.266
                    Banten               Jawa      0.312     0.312     0.220
          Kalimantan Timur         Kalimantan      0.312     0.309     0.310
          Kalimantan Barat         Kalimantan      0.311     0.344     0.260
                     Jambi           Sumatera      0.305     0.330     0.283
        Kalimantan Selatan         Kalimantan      0.301     0.313     0.276
          Papua Pegunungan       Maluku-Papua      0.301     0.243     0.301
                      Riau           Sumatera      0.301     0.330     0.264
                   Lampung           Sumatera      0.290     0.314     0.260
              Maluku Utara       Maluku-Papua      0.288     0.339     0.220
            Sumatera Barat           Sumatera      0.285     0.304     0.231
          Sumatera Selatan           Sumatera      0.285     0.346     0.212
                    Maluku       Maluku-Papua      0.281     0.267     0.217
         Kalimantan Tengah         Kalimantan      0.278     0.299     0.257
            Sumatera Utara           Sumatera      0.278     0.299     0.230
           Sulawesi Tengah           Sulawesi      0.277     0.302     0.242
                      Aceh           Sumatera      0.275     0.323     0.221
          Kalimantan Utara         Kalimantan      0.253     0.253     0.244
 Kepulauan Bangka Belitung           Sumatera      0.214     0.226     0.191
 persen_miskin
          3.96
          6.54
          9.70
         18.54
         18.39
         12.16
         18.68
          9.06
         16.49
         11.17
         10.02
          7.24
          9.21
          4.09
          6.32
          3.44
         11.83
         17.52
         30.41
         10.00
          5.38
          5.14
          5.78
          6.67
          3.63
         26.34
          6.19
          9.31
          5.79
          5.27
          9.50
         14.91
          5.09
          7.10
         10.46
         12.34
          5.18
          4.75

## Gini per pulau per tahun (rata-rata provinsi)

            wilayah gini.2024 gini.2025 gini.2026
           Sumatera     0.307     0.302     0.293
               Jawa     0.395     0.390     0.382
 Bali-Nusa Tenggara     0.346     0.346     0.340
         Kalimantan     0.300     0.294     0.291
           Sulawesi     0.360     0.343     0.338
       Maluku-Papua     0.352     0.354     0.342

## Penduduk miskin per pulau per tahun (rata-rata provinsi)

            wilayah miskin.2024 miskin.2025 miskin.2026
           Sumatera        8.71        8.01        7.70
               Jawa        8.12        7.69        7.31
 Bali-Nusa Tenggara       12.13       11.37       10.71
         Kalimantan        5.54        5.18        4.96
           Sulawesi       10.68        9.90        9.37
       Maluku-Papua       19.95       19.70       18.69

## Provinsi: Gini naik atau turun 2024 ke 2026
turun 30; naik 8; tetap 0
## Kota dan desa per pulau 2026 (provinsi dengan kedua angka)

            wilayah  kota  desa selisih
               Jawa 0.382 0.297   0.085
           Sumatera 0.323 0.242   0.081
           Sulawesi 0.360 0.312   0.049
         Kalimantan 0.304 0.269   0.034
 Bali-Nusa Tenggara 0.331 0.302   0.029
       Maluku-Papua 0.274 0.357  -0.083

provinsi 2026 dengan Gini desa > kota: Kalimantan Timur, Nusa Tenggara Timur, Papua, Papua Barat, Papua Barat Daya, Papua Pegunungan, Papua Selatan, Papua Tengah
## Kesenjangan antarprovinsi 2026

                    key       max     max_prov      min
          persen_miskin    30.410 Papua Tengah    3.440
                    tpt     7.020        Papua    1.590
 pengeluaran_per_kapita 21431.000  DKI Jakarta 6002.000
      rata_lama_sekolah    11.760  DKI Jakarta    4.310
             gini_total     0.435  DKI Jakarta    0.214
                    ipm    85.880  DKI Jakarta   55.250
                  min_prov ratio
                      Bali 8.840
                      Bali 4.415
          Papua Pegunungan 3.571
          Papua Pegunungan 2.729
 Kepulauan Bangka Belitung 2.033
          Papua Pegunungan 1.554

## Kemiskinan turun, Gini naik

                nama d_gini d_miskin
      Sulawesi Utara  0.001    -0.39
      Sumatera Barat  0.003    -0.08
               Jambi  0.004    -0.52
 Nusa Tenggara Timur  0.004    -1.08
         Papua Barat  0.010    -1.98
  Kalimantan Selatan  0.014    -0.21


                nama d_gini d_miskin
    Kalimantan Barat  0.001    -0.54
      Sumatera Barat  0.002    -0.70
 Nusa Tenggara Timur  0.003    -1.96
      Kepulauan Riau  0.005    -1.28
         DKI Jakarta  0.012    -0.34
    Papua Barat Daya  0.016    -1.64

## Korelasi dengan Gini 2026

                    key     r     p
 pengeluaran_per_kapita 0.295 0.072
                    tpt 0.207 0.212
                    ipm 0.184 0.269
          persen_miskin 0.168 0.315
      rata_lama_sekolah 0.143 0.391

## Matriks korelasi 2026

 gini_total persen_miskin   tpt   ipm rata_lama_sekolah pengeluaran_per_kapita
       1.00          0.17  0.21  0.18              0.14                   0.30
       0.17          1.00 -0.15 -0.81             -0.64                  -0.70
       0.21         -0.15  1.00  0.34              0.51                   0.21
       0.18         -0.81  0.34  1.00              0.89                   0.88
       0.14         -0.64  0.51  0.89              1.00                   0.67
       0.30         -0.70  0.21  0.88              0.67                   1.00

## ANOVA 2026
F = 4.79; df = 5, 32; p = 0.00223; Shapiro p = 0.533; Bartlett p = 0.613; Kruskal p = 0.00578

 higher      lower  diff     p
   Jawa   Sumatera 0.089 0.002
   Jawa Kalimantan 0.091 0.010


            wilayah  n  mean lower upper
               Jawa  6 0.382 0.333 0.430
       Maluku-Papua  8 0.342 0.299 0.385
 Bali-Nusa Tenggara  3 0.340 0.291 0.388
           Sulawesi  6 0.338 0.299 0.378
           Sumatera 10 0.293 0.265 0.320
         Kalimantan  5 0.291 0.260 0.322

## Regresi 2026
R2 = 0.387; R2 adj = 0.313; F = 5.22 (4, 33); p F = 0.00227; Shapiro p = 0.764; BP = 2.49, p = 0.646; n = 38
intersep = 0.05507

                    key estimate       p     vif    beta beta_low beta_high
          persen_miskin  0.00598 0.00089 2.27205 0.75036  0.33255   1.16817
                    tpt  0.00507 0.39569 1.46612 0.14196 -0.19366   0.47759
      rata_lama_sekolah  0.00112 0.90129 2.83296 0.02866 -0.43788   0.49520
 pengeluaran_per_kapita  0.00001 0.00086 2.39623 0.77340  0.34433   1.20248


                      nama cooks
              Papua Tengah 0.491
                Jawa Barat 0.199
 Kepulauan Bangka Belitung 0.155
                    Maluku 0.116

efek per poin miskin = 0.006; per Rp1 juta = 0.0145
## Ketahanan

 tahun      f      p kruskal_p
  2024 7.2929 0.0001    0.0013
  2025 5.2130 0.0013    0.0058
  2026 4.7860 0.0022    0.0058


                        model     r2 p_miskin p_pengeluaran  p_tpt p_sekolah
                   Maret 2024 0.3826   0.0007        0.0004 0.5738    0.6152
                   Maret 2025 0.4718   0.0001        0.0001 0.3704    0.9666
                   Maret 2026 0.3875   0.0009        0.0009 0.3957    0.9013
 Maret 2026 tanpa DKI Jakarta 0.2967   0.0023        0.0076 0.4072    0.9029

model pembanding 2025 dengan log PDRB: koef = 0.0042, p = 0.791; R2 = 0.168
## Klaster
WSS k = 1..8: 185; 133.69; 101.46; 78.8; 62.25; 51.01; 43.18; 36.07
Silhouette k = 2..6: 0.359; 0.288; 0.243; 0.279; 0.27

             klaster  n gini_total persen_miskin   tpt rata_lama_sekolah
 Banyak warga miskin  6      0.348        21.330 4.075             7.477
 Makmur tapi timpang  8      0.372         7.440 5.902            10.320
        Lebih merata 24      0.308         8.171 3.958             9.236
 pengeluaran_per_kapita
                8693.50
               15074.12
               12422.29


             klaster gini_total persen_miskin   tpt rata_lama_sekolah
 Banyak warga miskin        0.4          1.80 -0.22             -1.34
 Makmur tapi timpang        0.9         -0.43  1.09              0.89
        Lebih merata       -0.4         -0.31 -0.31              0.04
 pengeluaran_per_kapita
                  -1.40
                   1.01
                   0.01

Banyak warga miskin: Nusa Tenggara Timur, Papua Barat, Papua Barat Daya, Papua Pegunungan, Papua Selatan, Papua Tengah
Makmur tapi timpang: Banten, DI Yogyakarta, DKI Jakarta, Jawa Barat, Kalimantan Timur, Kepulauan Riau, Papua, Sulawesi Utara
Lebih merata: Aceh, Bali, Bengkulu, Gorontalo, Jambi, Jawa Tengah, Jawa Timur, Kalimantan Barat, Kalimantan Selatan, Kalimantan Tengah, Kalimantan Utara, Kepulauan Bangka Belitung, Lampung, Maluku, Maluku Utara, Nusa Tenggara Barat, Riau, Sulawesi Barat, Sulawesi Selatan, Sulawesi Tengah, Sulawesi Tenggara, Sumatera Barat, Sumatera Selatan, Sumatera Utara
