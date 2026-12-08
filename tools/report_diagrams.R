# Draws the two diagrams of the report (plan 15): the research flow (Bab 3) and the framework of thought (Bab 2).
# Drawn at the size they are printed (about 9 cm wide), so the 7-point text stays readable in the report.
# Run from the project root: Rscript tools/report_diagrams.R

suppressPackageStartupMessages(library(ggplot2))

TEXT_MM <- 2.6

# Boxes are rows of a data frame (x, y centre, w, h, label, fill); arrows join box `from` to box `to` by row number.
draw <- function(boxes, arrows, file, width, height) {
  edge <- function(i, side) {
    b <- boxes[i, ]
    switch(side, bottom = c(b$x, b$y - b$h / 2), top = c(b$x, b$y + b$h / 2),
           left = c(b$x - b$w / 2, b$y), right = c(b$x + b$w / 2, b$y))
  }
  segs <- do.call(rbind, lapply(seq_len(nrow(arrows)), function(k) {
    a <- arrows[k, ]
    s <- edge(a$from, a$out)
    e <- edge(a$to, a$into)
    data.frame(x = s[1], y = s[2], xend = e[1], yend = e[2])
  }))
  p <- ggplot() +
    geom_segment(data = segs, aes(x, y, xend = xend, yend = yend), linewidth = 0.35,
                 arrow = arrow(length = unit(1.6, "mm"), type = "closed")) +
    geom_rect(data = boxes, aes(xmin = x - w / 2, xmax = x + w / 2, ymin = y - h / 2, ymax = y + h / 2),
              fill = boxes$fill, colour = "black", linewidth = 0.3) +
    geom_text(data = boxes, aes(x, y, label = label), size = TEXT_MM, lineheight = 0.9, family = "Arial") +
    coord_fixed(xlim = range(c(boxes$x - boxes$w / 2, boxes$x + boxes$w / 2)),
                ylim = range(c(boxes$y - boxes$h / 2, boxes$y + boxes$h / 2)), expand = TRUE) +
    theme_void()
  ragg::agg_png(file, width = width, height = height, units = "cm", res = 300, background = "white")
  print(p)
  invisible(dev.off())
  cat("saved", file, "\n")
}

box <- function(x, y, w, h, label, fill = "white") data.frame(x, y, w, h, label, fill)
link <- function(from, to, out = "bottom", into = "top") data.frame(from, to, out, into)
grey <- "#eeeeee"

# Research flow ------------------------------------------------------------------------------
flow <- rbind(
  box(5, 15, 6.4, 1.2, "Mulai: studi literatur dan rumusan masalah", grey),
  box(5, 13.1, 6.4, 1.2, "Pengumpulan data BPS\n38 provinsi, Maret 2024-2026"),
  box(5, 11.2, 6.4, 1.2, "Pre-processing delapan tahap"),
  box(5, 9.3, 6.4, 1.2, "Analisis data eksploratif"),
  box(1.6, 7, 3.1, 1.8, "ANOVA satu arah\ndan uji Tukey"),
  box(5, 7, 3.1, 1.8, "Regresi linier\nberganda dan\nuji asumsi"),
  box(8.4, 7, 3.1, 1.8, "K-means,\nelbow dan\nsilhouette"),
  box(5, 4.7, 6.4, 1.2, "Interpretasi dan pembahasan"),
  box(5, 2.8, 6.4, 1.2, "Dashboard R Shiny (SIGI):\npengujian dan publikasi"),
  box(5, 0.9, 6.4, 1.2, "Selesai: kesimpulan dan saran", grey)
)
flow_links <- rbind(link(1, 2), link(2, 3), link(3, 4), link(4, 5), link(4, 6), link(4, 7),
                    link(5, 8), link(6, 8), link(7, 8), link(8, 9), link(9, 10))
draw(flow, flow_links, "figures/18_diagram_alir.png", 9, 13.6)

# Framework of thought ------------------------------------------------------------------------
frame <- rbind(
  box(2.4, 12.6, 4.6, 1.9, "Landasan teori\nKurva Lorenz dan Gini\nHipotesis Kuznets\nKetimpangan antarwilayah"),
  box(7.6, 12.6, 4.6, 1.9, "Penelitian terdahulu\nDeterminan ketimpangan\nDisparitas wilayah\nPengelompokan provinsi"),
  box(5, 9.9, 9.8, 1.4, "Celah: 38 provinsi setelah pemekaran Papua (2024-2026);\nkemiskinan dan ketimpangan dibaca berdampingan", grey),
  box(2.4, 7.2, 4.6, 2.1, "Variabel bebas (X)\nPenduduk miskin\nPengangguran terbuka\nRata-rata lama sekolah\nPengeluaran per kapita"),
  box(7.6, 7.2, 4.6, 2.1, "Variabel terikat (Y)\nGini ratio pengeluaran\n(total, kota, desa)\nmenurut provinsi dan pulau"),
  box(1.6, 4.3, 3.1, 1.5, "Gambaran\n(eksploratif)"),
  box(5, 4.3, 3.1, 1.5, "Antarpulau (ANOVA)\nHubungan\n(regresi)"),
  box(8.4, 4.3, 3.1, 1.5, "Tipe provinsi\n(k-means)"),
  box(5, 1.8, 9.8, 1.3, "Arah kebijakan menurut tipe provinsi,\ndisajikan di dashboard interaktif", grey)
)
frame_links <- rbind(link(1, 3), link(2, 3), link(3, 4), link(3, 5), link(4, 5, "right", "left"),
                     link(4, 6), link(5, 7), link(5, 8), link(6, 9), link(7, 9), link(8, 9))
draw(frame, frame_links, "figures/19_kerangka_pemikiran.png", 9.5, 11.5)
