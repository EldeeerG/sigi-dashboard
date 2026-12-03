# Lists elements whose content is wider than their box, or that stick out of the leaf around them, on every page at
# a given viewport. Catches overflowing text and controls; chart internals (canvas) are checked by eye.
# Run from the project root while the app is served on port 8765:
#   Rscript tools/overflow_check.R <width> <height>

args <- commandArgs(trailingOnly = TRUE)
width <- as.integer(args[1])
height <- as.integer(args[2])

probe <- "
(() => {
  const out = [];
  const name = el => el.tagName.toLowerCase() + (el.id ? '#' + el.id : '') +
    (el.className && typeof el.className === 'string' ? '.' + el.className.trim().split(/\\s+/).slice(0, 2).join('.') : '');
  const page = document.querySelector('.tab-pane.active');
  for (const el of page.querySelectorAll('*')) {
    if (el.closest('.html-widget') || !el.offsetParent) continue;
    const s = getComputedStyle(el);
    if (s.overflowX === 'auto' || s.overflowX === 'scroll') {
      if (el.scrollWidth > el.clientWidth + 1) out.push('scrolls: ' + name(el));
      continue;
    }
    if (el.scrollWidth > el.clientWidth + 1 && el.children.length === 0) out.push('text wider than box: ' + name(el) + ' \"' + el.textContent.trim().slice(0, 30) + '\"');
    const leaf = el.parentElement && el.parentElement.closest('.leaf');
    if (leaf) {
      const r = el.getBoundingClientRect(), l = leaf.getBoundingClientRect();
      if (r.width > 0 && (r.right > l.right + 1 || r.left < l.left - 1)) out.push('outside leaf: ' + name(el) + ' \"' + el.textContent.trim().slice(0, 30) + '\"');
    }
  }
  if (document.documentElement.scrollWidth > innerWidth) out.push('page scrolls sideways');
  return JSON.stringify([...new Set(out)]);
})()
"

b <- chromote::ChromoteSession$new(width = width, height = height)
invisible(b$Page$navigate("http://localhost:8765/"))
invisible(b$Page$loadEventFired())
Sys.sleep(5)
for (page in c("ikhtisar", "bandingkan", "pola", "kelompok")) {
  b$Runtime$evaluate(sprintf("document.querySelector('#page input[value=%s]').click()", page))
  Sys.sleep(2)
  found <- jsonlite::fromJSON(b$Runtime$evaluate(probe)$result$value)
  cat(sprintf("%d %s: %s\n", width, page, if (length(found)) paste(found, collapse = " | ") else "ok"))
}
b$close()
