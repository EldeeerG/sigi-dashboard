# Full-page screenshots of the running app at a given size, through headless Chrome (chromote).
# Run from the project root while the app is served on port 8765:
#   Rscript tools/shot.R <page> <width> <height> <file> [<script>]
#   Rscript tools/shot.R pola 1440 900 dashboard/tests/bukti/tahap3/1440-pola.png
# <page> is one of ikhtisar, bandingkan, pola, kelompok. <script>, if given, is run after the page opens, for example
# to pick a view: "document.querySelector('#ik_view input[value=tren]').click()".

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 4:5)
page <- args[1]
width <- as.integer(args[2])
height <- as.integer(args[3])
file <- args[4]

b <- chromote::ChromoteSession$new(width = width, height = height)
invisible(b$Page$navigate("http://localhost:8765/"))
invisible(b$Page$loadEventFired())
Sys.sleep(4)
invisible(b$Runtime$evaluate(sprintf("document.querySelector('#page input[value=%s]').click()", page)))
Sys.sleep(4)
if (length(args) == 5) {
  invisible(b$Runtime$evaluate(args[5]))
  Sys.sleep(3)
}
dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
b$screenshot(file, selector = "html", scale = 1)
b$close()
cat("saved", file, "\n")
