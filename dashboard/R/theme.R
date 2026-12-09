# SIGI visual system: a boxed-software manual open at a tabbed section (surface brief
# .impeccable/surfaces/dashboard-app-r.md). Milk-acetate ground, leaves with ink keylines, one print-strength hue per
# page that shows on its tab, its title mark, its data and its selected controls. Vermilion marks the chosen province.

SG <- list(
  ground = "#efe9dc", leaf = "#f8f5ee", ink = "#1d1d1b", ink2 = "#4b463d", muted = "#6e675a", line = "#cfc6b2",
  ultra = "#2f3f9e", orange = "#e2632b", grass = "#4f9a48", violet = "#6a4aa8",
  yellow = "#f2b71f", teal = "#1f8f8a", sienna = "#8a4a2b", verm = "#e03a1e",
  # Rose is for islands only, so no island shares a colour with a group (plan 12, 3.6).
  rose = "#c4477a"
)

# Compared provinces after the chosen one (always vermilion).
# n clearly different colours for charts that draw one line per province (plan 14, 3.4). Hues are spread evenly from
# 50 to 340 degrees (HCL), leaving out the red-orange band that vermilion holds for the chosen province, and are handed
# out with a stride, so lines that sit next to each other (in the order given) get hues far apart. `soft` mixes the
# colours towards the paper, for many thin lines behind a few strong ones.
line_colors <- function(n, soft = 1) {
  hues <- seq(50, 340, length.out = n)
  stride <- max(1, round(n * 0.38))
  while (n > 1 && any(stride %% seq(2, n)[n %% seq(2, n) == 0] == 0)) stride <- stride + 1
  picked <- hues[((seq_len(n) - 1) * stride) %% n + 1]
  vapply(grDevices::hcl(picked, c = 65, l = 52), function(x) mix_hex(x, SG$leaf, soft), "")
}

COMPARE_COLORS <- c(SG$ink, SG$teal, SG$sienna)

# Each page's hue, the text that sits on it (paper on the dark hues, ink on the light ones: white on orange or grass is
# 3.2:1), a pale tint of it for unselected tabs and chips, and a darkened hue for text on that tint (4.5:1 or more).
PAGES <- data.frame(
  id = c("ikhtisar", "bandingkan", "pola", "kelompok"),
  # Menu names in Indonesian, matching the page titles (T07-015; replaces the English names of plan 12, 3.5).
  label = c("Ringkasan", "Bandingkan", "Pola", "Tipe Provinsi"),
  hue = c(SG$ultra, SG$orange, SG$grass, SG$violet),
  on_hue = c(SG$leaf, SG$ink, SG$ink, SG$leaf),
  stringsAsFactors = FALSE
)
PAGES$tint <- vapply(PAGES$hue, function(h) mix_hex(h, SG$leaf, 0.16), "")
PAGES$hue_text <- vapply(PAGES$hue, function(h) mix_hex(h, SG$ink, 0.62), "")

sg_theme <- function() {
  bs_theme(
    version = 5,
    bg = SG$ground, fg = SG$ink, primary = SG$ultra,
    base_font = font_google("Archivo", wght = c(400, 500, 600, 700, 800, 900)),
    heading_font = font_google("Archivo Narrow", wght = c(600, 700)),
    code_font = font_google("JetBrains Mono", wght = c(500, 700)),
    "font-size-base" = "1rem",
    "border-color" = SG$line,
    "border-radius" = "10px"
  ) |>
    bs_add_rules(c(sg_css(), sg_page_css()))
}

sg_css <- function() {
  hue_vars <- function(sel, i) sprintf("%s { --hue: %s; --on-hue: %s; --tint: %s; --hue-text: %s; }", sel, PAGES$hue[i],
                                       PAGES$on_hue[i], PAGES$tint[i], PAGES$hue_text[i])
  page_hues <- paste(c(vapply(seq_len(nrow(PAGES)), function(i) hue_vars(paste0(".pg-", PAGES$id[i]), i), ""),
                       vapply(seq_len(nrow(PAGES)), function(i) hue_vars(sprintf("#page .radio:nth-child(%d) label", i), i), "")),
                     collapse = "\n")
  paste(page_hues, sprintf("
:root { --ground: %s; --leaf: %s; --ink: %s; --ink2: %s; --muted: %s; --line: %s; --verm: %s; --yellow: %s; }
::selection { background: var(--ink); color: var(--leaf); }
html { scrollbar-color: var(--line) var(--ground); caret-color: var(--ink); }
:focus-visible { outline: 2px solid var(--ink); outline-offset: 2px; }
::placeholder { color: var(--muted); opacity: 1; }
body { font-variant-numeric: tabular-nums; }
.shiny-label-null { display: none; }

/* Rail: wordmark, four page tabs, then what is true now: Indonesia's figures and the chosen province. */
.bslib-sidebar-layout > .sidebar { border-right: 1px solid var(--line); }
/* The rail has a fixed width; bslib otherwise adds a drag handle to resize it. */
.bslib-sidebar-resize-handle { display: none; }
.brand { display: grid; grid-template-columns: auto 1fr; column-gap: 10px; align-items: center; margin: 0 24px 28px 0; }
.brand-name { font-weight: 900; font-size: 1.875rem; letter-spacing: 0.02em; line-height: 1; }
.brand-full { grid-column: 1 / -1; margin-top: 8px; font-size: 0.8125rem; color: var(--ink2); }
#page { margin: 0; }
#page .shiny-options-group { display: flex; flex-direction: column; gap: 8px; }
#page .radio { margin: 0; padding: 0; }
#page .radio label { display: flex; align-items: center; justify-content: center; height: 48px; margin: 0 24px 0 0; padding: 0 16px; border-radius: 10px;
  background: var(--tint); color: var(--hue-text); font-weight: 700; font-size: 1.0625rem; cursor: pointer;
  transition: background-color 90ms steps(2, end), color 90ms steps(2, end); }
#page input { position: absolute; opacity: 0; pointer-events: none; }
#page .radio label:hover { box-shadow: inset 0 0 0 2px var(--hue); }
#page .radio label:has(input:checked) { background: var(--hue); color: var(--on-hue); font-weight: 800; }
#page .radio label:has(input:focus-visible) { outline: 2px solid var(--ink); outline-offset: 2px; }
.rail-block { margin: 24px 24px 0 0; padding: 14px; background: var(--leaf); border: 1px solid var(--line); border-radius: 10px; }
.rail-block h2 { margin: 0 0 10px; font-size: 0.9375rem; font-weight: 800; }
/* Number, label and change stacked, so both figures read alike in the narrow rail. */
.rail-stat { display: grid; gap: 2px; margin-top: 10px; }
.rail-stat b { font-family: 'Archivo Narrow', sans-serif; font-size: 1.625rem; line-height: 1; }
.rail-stat span { font-size: 0.8125rem; color: var(--ink2); }
.rail-stat small { font-size: 0.75rem; color: var(--muted); }
.prov-actions { display: flex; flex-wrap: wrap; gap: 8px; }
#ik_table .rt-tfoot .rt-td:first-child, #ik_table .rt-tfoot .rt-td:first-child .rt-td-inner { overflow: visible; }
.foot-merge { width: 200%%; text-align: center; white-space: nowrap; }
.foot-note { margin-left: 8px; font-weight: 400; color: var(--ink2); }
.span-pick { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; margin-bottom: 12px; color: var(--ink2); }
.btn-back { padding: 10px 16px; border: 1px solid var(--ink); border-radius: 8px; background: var(--ground);
  font-weight: 700; }
.btn-back:hover { background: var(--ink); color: var(--leaf); }

/* Page: title with a short bar in the page hue, then controls, content, and the sources at the foot. */
.pg { min-height: 100vh; padding: 32px 40px 40px; }
.pg-head { display: flex; flex-direction: column; align-items: flex-start; gap: 20px; margin-bottom: 24px; }
.pg-title { margin: 0; font-family: 'Archivo Narrow', sans-serif; font-weight: 700; font-size: clamp(2.5rem, 4.4vw, 3.875rem);
  line-height: 0.92; letter-spacing: -0.01em; text-transform: uppercase; text-wrap: balance; }
.pg-title::after { content: ''; display: block; width: 72px; height: 6px; margin-top: 14px; border-radius: 3px; background: var(--hue); }
.pg-foot { margin-top: 40px; font-size: 0.8125rem; color: var(--muted); text-align: center; }
.pg-foot a { color: var(--ink2); }
.leaf { background: var(--leaf); border: 1px solid var(--ink); border-radius: 10px; padding: 24px; }
.leaf-title { margin: 0 0 16px; font-weight: 800; font-size: 1.375rem; letter-spacing: -0.015em; text-wrap: balance; }

/* Controls: chips for choices, a dropdown and Putar for the year. */
.controls { display: flex; flex-wrap: wrap; gap: 12px 20px; align-items: center; }
.controls .form-group, .controls .shiny-input-container { margin: 0; width: auto; }
.chips .shiny-options-group { display: flex; flex-wrap: wrap; gap: 8px; }
.chips .shiny-options-group > .radio-inline { margin: 0; padding: 9px 16px; border-radius: 10px; background: var(--tint);
  color: var(--hue-text); font-weight: 600; font-size: 0.9375rem; cursor: pointer; white-space: nowrap;
  transition: background-color 90ms steps(2, end); }
.chips input { position: absolute; opacity: 0; pointer-events: none; }
/* Hidden radio inputs stay inside their label. Without a positioned parent they sit relative to the outer layout, the
   document grows taller than the window, and focusing one on click scrolls the whole page out of place. */
#page .radio label, .chips .radio-inline, .pair-list .radio label { position: relative; }
.chips .radio-inline:hover { box-shadow: inset 0 0 0 2px var(--hue); }
.chips .radio-inline:has(input:checked) { background: var(--hue); color: var(--on-hue); font-weight: 700; }
.chips .radio-inline:has(input:focus-visible) { outline: 2px solid var(--ink); outline-offset: 2px; }
.year-pick { display: flex; align-items: center; gap: 8px; }
.year-pick .form-group { margin: 0; }
.btn-play { padding: 10px 16px; border: 1px solid var(--ink); border-radius: 8px; background: var(--yellow); color: var(--ink);
  font-weight: 800; font-size: 0.875rem; }
.btn-play:hover { box-shadow: inset 0 0 0 2px var(--ink); }
.btn-hue { background: var(--hue); color: var(--on-hue); border: 0; border-radius: 8px; padding: 11px 18px; font-weight: 700; }
.pick-small .form-group { margin: 0; }
.pick-small label { display: block; margin-bottom: 4px; font-size: 0.8125rem; color: var(--ink2); }
.pick-small select { padding: 8px 32px 8px 12px; border: 1px solid var(--ink); border-radius: 8px; background-color: var(--ground);
  font-weight: 600; }

@media (max-width: 767.98px) {
  .bslib-sidebar-layout > .sidebar { border-right: 0; }
  /* bslib sets the rail padding inline from sidebar(padding = ...); the phone layout needs its own. */
  .bslib-sidebar-layout > .sidebar > .sidebar-content { padding: 16px 16px 0 !important; }
  .brand { margin: 0 0 14px; }
  .brand-name { font-size: 1.5rem; }
  .brand-full { display: none; }
  #page .shiny-options-group { display: grid; grid-template-columns: repeat(4, 1fr); gap: 6px; }
  #page .radio label { justify-content: center; height: 40px; margin: 0; padding: 0 4px; font-size: 0.8125rem; white-space: nowrap; }
  .rail-block { display: none; }
  .pg { min-height: 0; padding: 20px 16px 32px; }
  .leaf { padding: 16px; }
}
", SG$ground, SG$leaf, SG$ink, SG$ink2, SG$muted, SG$line, SG$verm, SG$yellow), sep = "\n")
}

# One echarts theme for every chart: Archivo text, ink axes, leaf tooltips with an ink keyline, short eased updates
# so a change of indicator or year moves the marks instead of redrawing them.
sg_echarts_theme <- function() {
  jsonlite::toJSON(list(
    color = c(SG$ultra, SG$orange, SG$grass, SG$violet, SG$teal, SG$sienna),
    backgroundColor = "transparent",
    textStyle = list(fontFamily = "Archivo, sans-serif", color = SG$ink, fontSize = 13),
    animationDuration = 500, animationDurationUpdate = 450, animationEasingUpdate = "quarticOut",
    tooltip = list(backgroundColor = SG$leaf, borderColor = SG$ink, borderWidth = 1, padding = c(8, 12),
                   textStyle = list(color = SG$ink, fontFamily = "Archivo, sans-serif", fontSize = 13)),
    categoryAxis = list(axisLine = list(lineStyle = list(color = SG$ink)), axisTick = list(show = FALSE),
                        axisLabel = list(color = SG$ink2), splitLine = list(show = FALSE)),
    valueAxis = list(axisLine = list(show = FALSE), axisLabel = list(color = SG$muted),
                     splitLine = list(lineStyle = list(color = SG$line)))
  ), auto_unbox = TRUE) |> as.character()
}

sg_chart <- function(e) e_theme_custom(e, sg_echarts_theme(), "sigi")

# Page layouts --------------------------------------------------------------------------------------------------------

sg_page_css <- function() "
/* Indonesia is about 2,8 times wider than tall, so the main leaf takes the full width; Indonesia or the chosen province
   and the four key figures sit below it. */
.ik-grid { display: grid; grid-template-columns: minmax(300px, 1fr) minmax(0, 2fr); gap: 20px; align-items: stretch; }
.ik-main { grid-column: 1 / -1; }
.ik-main-head { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 12px; }
.zoom { display: flex; gap: 6px; }
/* Zoom acts on the map only. */
.ik-main-head:has(input[value='peta']:not(:checked)) .zoom { display: none; }
.ik-main-head .form-group { margin-bottom: 0; }
.zoom .btn { width: 36px; height: 36px; padding: 0; border: 1px solid var(--ink); border-radius: 8px; background: var(--ground);
  font-weight: 800; font-size: 1.125rem; line-height: 1; }
.zoom .btn:hover { background: var(--ink); color: var(--leaf); }
.ik-figs { display: flex; }
/* Four figures as rows beside the panel, number left and its meaning right, so the column ends with the panel. The
   rows share one number column as wide as the widest number (subgrid), so every meaning starts just after it. */
.ik-figs-row { flex: 1; display: grid; grid-template-columns: max-content minmax(0, 1fr); grid-auto-rows: 1fr; gap: 20px; }
.ik-figs-row .fig { grid-column: 1 / -1; display: grid; grid-template-columns: subgrid; align-items: center; column-gap: 28px; }
.ik-figs-row .fig-value { justify-self: center; }
.ik-figs-row .fig-text { margin: 0; }
.is-key { font-weight: 800; background: var(--tint); }
/* Year box: looks like the province search; the browser's own spinner is hidden and two stacked triangles sit where the
   search box has its arrow. */
.year-box { position: relative; }
.year-box input[type=number] { height: 44px; padding: 0 36px 0 14px; border: 1px solid var(--ink); border-radius: 8px;
  background: var(--ground); color: var(--ink); font-weight: 700; font-size: 1rem; box-shadow: none; appearance: textfield;
  -moz-appearance: textfield; }
.year-box input[type=number]::-webkit-inner-spin-button, .year-box input[type=number]::-webkit-outer-spin-button {
  -webkit-appearance: none; margin: 0; }
.year-step { position: absolute; top: 5px; right: 6px; bottom: 5px; display: flex; flex-direction: column; }
.year-step .btn { flex: 1; width: 24px; padding: 0; border: 0; border-radius: 4px; background: transparent; display: flex;
  align-items: center; justify-content: center; }
.year-step .btn:hover:not(:disabled) { background: var(--tint); }
.year-step .btn:disabled { opacity: 0.25; }
.step-up::before, .step-down::before { content: ''; border-left: 5px solid transparent; border-right: 5px solid transparent; }
.step-up::before { border-bottom: 6px solid var(--ink); }
.step-down::before { border-top: 6px solid var(--ink); }
.prov-pick { margin-bottom: 12px; }
.prov-pick .form-group { margin: 0; }
.prov-pick .selectize-input { background: var(--ground); border: 1px solid var(--ink); border-radius: 8px; padding: 10px 14px;
  font-size: 1rem; box-shadow: none; }
.prov-name { margin: 0; font-weight: 800; font-size: 1.875rem; letter-spacing: -0.02em; line-height: 1.05; text-wrap: balance; }
.prov-value { margin: 10px 0 12px; font-family: 'Archivo Narrow', sans-serif; font-weight: 700; font-size: 6.5rem; line-height: 0.95;
  letter-spacing: -0.02em; color: var(--verm); }
.prov-value.is-long { font-size: 4rem; }
.prov-unit { margin-left: 8px; font-family: Archivo, sans-serif; font-size: 1.25rem; font-weight: 700; letter-spacing: 0; }
.prov-rank { margin: 0 0 16px; color: var(--ink2); }
.prov-kv { display: grid; grid-template-columns: 1fr auto; gap: 9px 16px; margin: 0 0 14px; padding-top: 14px;
  border-top: 1px solid var(--line); }
.prov-kv dt { font-weight: 400; color: var(--ink2); }
.prov-kv dt small { display: block; font-size: 0.75rem; color: var(--muted); }
.prov-kv dd { margin: 0; font-weight: 700; text-align: right; white-space: nowrap; }
.prov-group { margin: 0 0 20px; font-weight: 700; }
.prov-group span { display: block; font-weight: 400; color: var(--ink2); }
.prov-hint { margin: 0; font-size: 0.875rem; color: var(--muted); }
.fig { padding: 18px 22px; }
.fig-value { font-family: 'Archivo Narrow', sans-serif; font-weight: 700; font-size: 3rem; line-height: 1; letter-spacing: -0.01em; }
.fig-text { margin-top: 8px; font-size: 0.9375rem; color: var(--ink2); }
.bd-grid { display: grid; grid-template-columns: minmax(0, 3fr) minmax(0, 2fr); gap: 20px; }
.bd-pos { grid-column: 1 / -1; }
.bd-pick { width: 560px; max-width: 100%; }
.bd-pick .form-group { margin: 0; }
.bd-pick .selectize-input { background: var(--leaf); border: 1px solid var(--ink); border-radius: 8px; padding: 8px 10px; box-shadow: none; }
.bd-pick .selectize-input .item { background: var(--ground); border: 1px solid var(--line); border-radius: 6px; padding: 2px 8px; }
.leaf-head { display: flex; flex-direction: column; align-items: flex-start; gap: 12px; margin-bottom: 16px; }
.leaf-head .leaf-title { margin: 0; }
.axis-ends { display: flex; justify-content: space-between; font: 700 0.6875rem/1.3 'JetBrains Mono', monospace;
  letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); }
.pl-grid { display: grid; grid-template-columns: minmax(0, 3fr) minmax(0, 2fr); gap: 20px; align-items: stretch; }
.pl-explore { grid-column: 1 / -1; }
.explore-controls { display: flex; flex-wrap: wrap; align-items: flex-end; gap: 12px 20px; margin-bottom: 16px; }
.explore-controls .form-group, .explore-controls .shiny-input-container { margin: 0; width: auto; }
.explore-controls .checkbox { margin: 0 0 8px; }
.explore-controls .checkbox label { font-weight: 600; }
.explore-body { display: grid; grid-template-columns: minmax(0, 2fr) minmax(260px, 1fr); gap: 24px; align-items: start; }
.explore-side h3 { margin: 20px 0 8px; font-size: 1rem; font-weight: 800; }
.pair-list .shiny-options-group { display: grid; gap: 6px; }
.pair-list .radio { margin: 0; padding: 0; }
.pair-list .radio label { display: block; padding: 8px 12px; border-radius: 8px; background: var(--tint); color: var(--hue-text); font-size: 0.875rem;
  font-weight: 600; cursor: pointer; }
.pair-list input { position: absolute; opacity: 0; pointer-events: none; }
.pair-list .radio label:hover { box-shadow: inset 0 0 0 2px var(--hue); }
.pair-list .radio label:has(input:checked) { background: var(--hue); color: var(--on-hue); }
.finding { margin: 0 0 12px; max-width: 60ch; font-size: 1.0625rem; color: var(--ink); }
.finding[title] { text-decoration: underline dotted var(--muted); text-underline-offset: 4px; cursor: help; }
.finding-sub { margin: 0 0 12px; font-size: 0.9375rem; color: var(--ink2); }
.reg-lines { margin: 0 0 12px; padding-left: 18px; font-size: 0.9375rem; }
.reg-lines li { margin-bottom: 6px; cursor: help; }
.reg-lines li.is-faint { color: var(--muted); }
.kl-grid { display: grid; grid-template-columns: minmax(0, 1fr); gap: 20px; }
.kl-groups { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 20px; align-items: stretch; }
.kl-group { display: flex; flex-direction: column; align-items: flex-start; gap: 8px; }
.kl-swatch { display: block; width: 28px; height: 10px; border-radius: 3px; background: var(--group); border: 1px solid var(--ink); }
.kl-name { margin: 0; font-weight: 800; font-size: 1.25rem; letter-spacing: -0.01em; line-height: 1.15; }
.kl-count { font: 700 0.75rem/1.3 'JetBrains Mono', monospace; letter-spacing: 0.1em; text-transform: uppercase; color: var(--muted); }
.kl-traits { display: grid; gap: 4px; width: 100%; margin: 4px 0; }
.kl-trait { display: grid; grid-template-columns: 8.5rem 1fr; align-items: center; gap: 8px; font-size: 0.8125rem; color: var(--ink2); }
.kl-trait-track { position: relative; height: 10px; border-radius: 2px; background: var(--ground); }
.kl-trait-track::after { content: ''; position: absolute; left: 50%; top: -3px; bottom: -3px; width: 1px; background: var(--ink); }
.kl-trait-bar { position: absolute; top: 0; bottom: 0; background: var(--group); border-radius: 2px; }
.kl-trait-near { position: absolute; left: calc(50%% + 6px); top: -3px; font-size: 0.6875rem; line-height: 16px; color: var(--muted); }
.ik-download { margin-top: 12px; }
.kl-trait-ends { display: grid; grid-template-columns: 8.5rem 1fr 1fr 1fr; width: 100%; font-size: 0.6875rem; color: var(--muted); }
.kl-trait-ends span:first-child { grid-column: 2; }
.kl-trait-ends span:nth-child(2) { text-align: center; }
.kl-trait-ends span:last-child { text-align: right; }
.kl-policy { margin: 4px 0; font-size: 1rem; }
.btn-group { padding: 7px 14px; border: 1px solid var(--ink); border-radius: 8px; background: var(--group); color: var(--on-group);
  font-weight: 700; font-size: 0.875rem; }
.btn-group:hover { box-shadow: inset 0 0 0 2px var(--ink); }
.btn-group.is-on { background: var(--ink); color: var(--leaf); }
.kl-members { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 4px; }
.kl-member { padding: 4px 10px; border-radius: 8px; background: var(--ground); color: var(--ink); font-size: 0.8125rem;
  text-decoration: none; }
.kl-member:hover { background: var(--ink); color: var(--leaf); }
/* The chosen province: filled like an active control, with the vermilion edge that marks it everywhere. */
.kl-member.is-on { background: var(--ink); color: var(--leaf); font-weight: 700; box-shadow: inset 0 0 0 2px var(--verm); }
@media (max-width: 1199.98px) {
  .pl-grid { grid-template-columns: minmax(0, 1fr); }
  .kl-groups { grid-template-columns: minmax(0, 1fr); }
  .explore-body { grid-template-columns: minmax(0, 1fr); }
  /* The main leaf is narrower here, so the map is shorter; panel and figures stack, figures two by two. */
  #ik_map { height: 320px !important; }
  #kl_map { height: 280px !important; }
  .ik-grid { grid-template-columns: minmax(0, 1fr); }
  .ik-figs-row { grid-template-columns: repeat(2, minmax(0, 1fr)); grid-auto-rows: auto; }
  .ik-figs-row .fig { display: block; grid-column: auto; }
  .ik-figs-row .fig-text { margin-top: 8px; }
}
@media (max-width: 991.98px) {
  .bd-grid { grid-template-columns: minmax(0, 1fr); }
}
@media (max-width: 767.98px) {
  .prov-value { font-size: 4.5rem; }
  .prov-value.is-long { font-size: 3rem; }
  .controls { width: 100%; }
  /* echarts4rOutput sets its height inline; a phone-width map or chart needs less than the desktop height. */
  #ik_map { height: 200px !important; }
  #ik_trend { height: 280px !important; }
  #kl_map { height: 180px !important; }
  .fig-value { font-size: 2.25rem; }
  .ik-figs-row { gap: 12px; }
}
"
