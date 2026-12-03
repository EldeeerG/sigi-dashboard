# Writes the browser tab icon from the same logo the rail draws (logo_mark() in shell.R): an SVG for current browsers
# and a 32 px PNG for the rest, rendered through headless Chrome (plan 13, T06-008).
# Run from the project root: Rscript tools/make_favicon.R

suppressPackageStartupMessages(library(shiny))
# theme.R uses mix_hex() from map.R.
for (f in c("map.R", "theme.R", "shell.R")) source(file.path("dashboard/R", f))

out <- "dashboard/www"
dir.create(out, showWarnings = FALSE)
svg <- as.character(tagAppendAttributes(logo_mark(32), xmlns = "http://www.w3.org/2000/svg"))
writeLines(svg, file.path(out, "favicon.svg"))

b <- chromote::ChromoteSession$new(width = 32, height = 32)
invisible(b$Emulation$setDefaultBackgroundColorOverride(color = list(r = 0, g = 0, b = 0, a = 0)))
# Wait for the load event set up before navigating: a data URL loads before a later wait could start.
loaded <- b$Page$loadEventFired(wait_ = FALSE)
invisible(b$Page$navigate(paste0("data:text/html,", utils::URLencode(
  paste0("<html><body style='margin:0;background:transparent'>", svg, "</body></html>"), reserved = TRUE))))
invisible(b$wait_for(loaded))
b$screenshot(file.path(out, "favicon.png"), cliprect = c(0, 0, 32, 32), scale = 1)
b$close()
cat("saved", file.path(out, c("favicon.svg", "favicon.png")), "\n")
