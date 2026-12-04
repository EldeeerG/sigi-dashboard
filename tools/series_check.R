# Browser checks of what the charts and the page actually show after each change, which test_server.R cannot see
# because it only reads the options built in R (plans 12 and 13):
# - redrawn charts carry only the series of the latest choice (echarts merges a redraw into the old chart);
# - the trend line arrives as number pairs, a single compared province arrives as a list, ranking tooltips are text;
# - clicking a pair, a chip or a menu tab never scrolls the page out of place;
# - Compare opens with the highest and lowest Gini Ratio.
# Run from the project root while the app is served on port 8765:
#   Rscript tools/series_check.R [<width> <height>]

args <- commandArgs(trailingOnly = TRUE)
# A short window by default: the misplaced inputs of plan 13 (P1) only stuck out where the page is taller than it.
size <- if (length(args) == 2) as.integer(args) else c(1366L, 700L)
b <- chromote::ChromoteSession$new(width = size[1], height = size[2])
invisible(b$Page$navigate("http://localhost:8765/"))
invisible(b$Page$loadEventFired())
Sys.sleep(6)

# Clicking every chip takes longer than chromote's default 10 second wait.
run <- function(js) b$Runtime$evaluate(js, awaitPromise = TRUE, returnByValue = TRUE, timeout_ = 120)$result$value

invisible(run("
window.sc = {
  wait: ms => new Promise(r => setTimeout(r, ms)),
  option: id => echarts.getInstanceByDom(document.getElementById(id)).getOption(),
  // 'name:points' for every series of a chart that has points.
  counts: id => sc.option(id).series.filter(s => (s.data || []).length > 0).map(s => s.name + ':' + s.data.length),
  page: async p => { document.querySelector('#page input[value=' + p + ']').click(); await sc.wait(2500); },
  // How far the document itself has scrolled and how much taller than the window it is; both must stay 0 where the
  // content scrolls inside its own area.
  shift: () => [document.documentElement.scrollTop,
                Math.max(0, document.documentElement.scrollHeight - window.innerHeight)],
  // Clicks every label matched by the selector and returns the largest shift seen after any click. Below 768 px the
  // rail folds above the page and the document itself is the scroller by design, so the result is 'document'.
  clickAll: async sel => {
    if (window.innerWidth < 768) return ['document'];
    let worst = [0, 0];
    for (const el of document.querySelectorAll(sel)) {
      el.click(); await sc.wait(1200);
      const s = sc.shift(); worst = [Math.max(worst[0], s[0]), Math.max(worst[1], s[1])];
    }
    return worst;
  }
};
"))

steps <- list(
  compare_default = "(async () => { await sc.page('bandingkan'); return $('#bd_prov')[0].selectize.getValue(); })()",
  scatter_group = "(async () => { await sc.page('pola'); document.querySelector('#pl_color input[value=kelompok]').click();
                   await sc.wait(3000); return sc.counts('pl_scatter'); })()",
  scatter_island = "(async () => { document.querySelector('#pl_color input[value=pulau]').click(); await sc.wait(3000);
                    return sc.counts('pl_scatter'); })()",
  trend_line_pairs = "(() => { const l = sc.option('pl_scatter').series.find(s => s.name === 'Garis tren');
                      return l.data.map(p => Array.isArray(p) && p.length === 2 && p.every(Number.isFinite) ? 'pair' : 'bad'); })()",
  scatter_no_fit = "(async () => { document.getElementById('pl_fit').click(); await sc.wait(3000);
                    const c = sc.counts('pl_scatter'); document.getElementById('pl_fit').click(); await sc.wait(1500); return c; })()",
  scroll_pairs = "sc.clickAll('#pl_pair .radio label')",
  bump_chosen = "(async () => { $('#prov')[0].selectize.setValue('Aceh'); await sc.wait(3000); return sc.counts('pl_bump'); })()",
  # The way back to Indonesia is on the Overview province panel (plan 14, 3.4).
  bump_back = "(async () => { try { await sc.page('ikhtisar');
               for (let i = 0; i < 60 && !document.getElementById('back_id'); i++) await sc.wait(250);
               document.getElementById('back_id').click(); await sc.wait(2500);
               await sc.page('pola'); await sc.wait(3000); return sc.counts('pl_bump'); }
               catch (e) { return ['error: ' + e]; } })()",
  compare_one = "(async () => { await sc.page('bandingkan'); $('#bd_prov')[0].selectize.setValue(['Aceh']); await sc.wait(3500);
                 return [sc.counts('bd_pos'), sc.counts('bd_trend'), sc.counts('bd_kd')]; })()",
  city_village_jakarta = "(async () => { $('#bd_prov')[0].selectize.setValue(['DKI Jakarta']); await sc.wait(3500);
                          const o = sc.option('bd_kd'); return [Array.isArray(o.yAxis[0].data) ? 'list' : 'text', ...sc.counts('bd_kd')]; })()",
  city_village_bali = "(async () => { $('#bd_prov')[0].selectize.setValue(['Bali']); await sc.wait(3500);
                       const o = sc.option('bd_kd'); return [Array.isArray(o.yAxis[0].data) ? 'list' : 'text', ...sc.counts('bd_kd')]; })()",
  rank_tooltips = "(async () => { await sc.page('ikhtisar'); document.querySelector('#ik_view input[value=urutan]').click();
                   document.querySelector('#ik_key input[value=pengeluaran_per_kapita]').click(); await sc.wait(3500);
                   const s = sc.option('ik_rank').series[0];
                   const tips = [(s.tooltip || {}).formatter || ''].concat(s.data.map(d => ((d.tooltip || {}).formatter) || ''));
                   return tips.some(t => t.includes('{@')) ? 'template' : 'text'; })()",
  scroll_chips = "sc.clickAll('.chips .radio-inline')",
  scroll_menu = "sc.clickAll('#page .radio label')"
)
got <- lapply(steps, function(js) unlist(run(js)))
b$close()

# What each step must show. Point lists are compared in any order; the 38-province strip of the position chart leaves
# out missing values, so its count is read from the browser.
strip <- grep("^38 provinsi:", got$compare_one, value = TRUE)
same <- function(w) function(g) length(g) == length(w) && setequal(g, w)
lines_of <- function(n) function(g) length(g) == n && all(grepl(":3$", g))
checks <- list(
  compare_default = function(g) identical(g, c("DKI Jakarta", "Kepulauan Bangka Belitung")),
  scatter_group = same(c("Banyak warga miskin:6", "Makmur tapi timpang:8", "Lebih merata:24", "Garis tren:2")),
  scatter_island = same(c("Sumatera:10", "Jawa:6", "Bali-Nusa Tenggara:3", "Kalimantan:5", "Sulawesi:6", "Maluku-Papua:8",
                          "Garis tren:2")),
  trend_line_pairs = same(c("pair", "pair")),
  scatter_no_fit = same(c("Sumatera:10", "Jawa:6", "Bali-Nusa Tenggara:3", "Kalimantan:5", "Sulawesi:6", "Maluku-Papua:8")),
  scroll_pairs = function(g) identical(g, "document") || all(g == 0),
  # Ten lines, plus the chosen province when it is outside the ten.
  bump_chosen = lines_of(11),
  bump_back = lines_of(10),
  # Position (strip, Indonesia, Aceh), trend (Aceh, Indonesia), city and village (Aceh).
  compare_one = same(c(strip, "Indonesia:8", "Aceh:8", "Aceh:3", "Indonesia:3", "Aceh:2")),
  # DKI Jakarta has no rural area, so only its city point.
  city_village_jakarta = function(g) identical(g, c("list", "DKI Jakarta:1")),
  city_village_bali = function(g) identical(g, c("list", "Bali:2")),
  rank_tooltips = function(g) identical(g, "text"),
  scroll_chips = function(g) identical(g, "document") || all(g == 0),
  scroll_menu = function(g) identical(g, "document") || all(g == 0)
)

failed <- FALSE
for (n in names(checks)) {
  ok <- isTRUE(checks[[n]](got[[n]]))
  cat(sprintf("%-21s %s  %s\n", n, if (ok) "ok  " else "FAIL", paste(got[[n]], collapse = ", ")))
  failed <- failed || !ok
}
if (failed) quit(status = 1)
