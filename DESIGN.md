---
name: SIGI
description: Ketimpangan antarprovinsi Indonesia 2024-2026, dibaca seperti manual software bertab.
colors:
  ground: "#efe9dc"
  leaf: "#f8f5ee"
  ink: "#1d1d1b"
  ink-soft: "#4b463d"
  muted: "#6e675a"
  line: "#cfc6b2"
  ultramarine: "#2f3f9e"
  oxide-orange: "#e2632b"
  grass: "#4f9a48"
  violet: "#6a4aa8"
  chrome-yellow: "#f2b71f"
  teal: "#1f8f8a"
  sienna: "#8a4a2b"
  vermilion: "#e03a1e"
typography:
  display:
    fontFamily: "Archivo Narrow, sans-serif"
    fontSize: "3.875rem"
    fontWeight: 700
    lineHeight: 0.92
    letterSpacing: "-0.01em"
  value:
    fontFamily: "Archivo Narrow, sans-serif"
    fontSize: "6.5rem"
    fontWeight: 700
    lineHeight: 0.85
  figure:
    fontFamily: "Archivo Narrow, sans-serif"
    fontSize: "3rem"
    fontWeight: 700
    lineHeight: 1
  title:
    fontFamily: "Archivo, sans-serif"
    fontSize: "1.375rem"
    fontWeight: 800
    letterSpacing: "-0.015em"
  body:
    fontFamily: "Archivo, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
  control:
    fontFamily: "Archivo, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 600
  label:
    fontFamily: "JetBrains Mono, monospace"
    fontSize: "0.6875rem"
    fontWeight: 700
    letterSpacing: "0.12em"
rounded:
  tab: "8px"
  control: "8px"
  leaf: "10px"
spacing:
  grid-gap: "20px"
  leaf-pad: "24px"
  leaf-pad-phone: "16px"
  page-x: "40px"
  page-top: "32px"
components:
  rail-tab:
    backgroundColor: "page hue mixed 16% into leaf"
    textColor: "page hue mixed 62% into ink"
    rounded: "{rounded.leaf}"
    height: "48px"
    padding: "0 16px"
  rail-tab-active:
    backgroundColor: "{colors.ultramarine}"
    textColor: "{colors.leaf}"
    height: "48px"
  leaf:
    backgroundColor: "{colors.leaf}"
    textColor: "{colors.ink}"
    rounded: "{rounded.leaf}"
    padding: "{spacing.leaf-pad}"
  segment-active:
    backgroundColor: "{colors.ultramarine}"
    textColor: "{colors.leaf}"
    typography: "{typography.control}"
  button-play:
    backgroundColor: "{colors.chrome-yellow}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
  province-value:
    textColor: "{colors.vermilion}"
    typography: "{typography.value}"
---

# Design System: SIGI

## Overview

**Creative North Star: "Manual software bertab"**

The site reads like a boxed-software reference manual lying open at a tabbed section. Every page is a coloured
divider whose hue shows only on its tab, the short bar under its title, its data and its selected controls; the content
sits on milk-acetate leaves with ink keylines. The ground stays calm so colour can do jobs: say which page you are on,
carry the data, and mark the one province the visitor chose. The name SIGI stands for Sebaran Indeks Gini Indonesia,
chosen by the user on 3 December 2026; the logo is the curve the Gini Ratio is measured from, drawn in its unit square
without naming it. The system refuses the white card dashboard and the report page: no
paragraphs, no method sections, no shadows.

**Key Characteristics:**
- A rail of four tinted tabs that stand clear of the page; the active tab fills with its hue. Under them, Indonesia's
  latest Gini Ratio and poverty rate, and the chosen province with a way back to Indonesia.
- Leaves on a cream ground, each with a 1 px ink keyline and 10 px radius.
- One hue per page: Ikhtisar ultramarine, Bandingkan oxide orange, Pola grass, Kelompok violet.
- Vermilion for the chosen province only.
- Narrow caps for page titles and big figures, mono caps for small labels, Archivo for everything else.

## Colors

### Primary
- **Ultramarine** (`#2f3f9e`): Ikhtisar's hue. Map ramp, ranking bars, selected segments and the primary button there.
- **Oxide Orange** (`#e2632b`): Bandingkan's hue. Ink text on it (cream on orange is 3.2:1).
- **Grass** (`#4f9a48`): Pola's hue. Positive correlations and effects; ink text on it.
- **Violet** (`#6a4aa8`): Kelompok's hue and the high-spending, high-inequality group.

### Secondary
- **Chrome Yellow** (`#f2b71f`): the Putar button, map hover, and the lower-inequality group.
- **Teal** (`#1f8f8a`): the high-poverty group, never an alarm colour, and the third compared province.
- **Sienna** (`#8a4a2b`): negative correlations and effects; Kalimantan among the islands.
- **Rose** (`#c4477a`): Maluku-Papua among the islands, and nothing else.

### Tertiary
- **Vermilion** (`#e03a1e`): the chosen province's value, outline and marks. Nothing else.

### Neutral
- **Ground** (`#efe9dc`): the milk-acetate page, chosen by the user from the reference ("Ikut referensi").
- **Leaf** (`#f8f5ee`): surfaces that hold content.
- **Ink** (`#1d1d1b`): text, keylines, the second compared province.
- **Ink Soft** (`#4b463d`) and **Muted** (`#6e675a`): secondary text and small labels, 5.1:1 on leaf at least.
- **Line** (`#cfc6b2`): grid lines and inner dividers.

### Named Rules
**The One Province Rule.** Vermilion marks the province the visitor chose, on every page. Buttons, headings and
status never take it.

**The Page Hue Rule.** A page's hue appears on its tab, its title bar, its data ramp and its selected controls, and on
nothing outside that page.

## Typography

**Display Font:** Archivo Narrow (with sans-serif)
**Body Font:** Archivo (with sans-serif)
**Label Font:** JetBrains Mono (with monospace)

All three are self-hosted through `bslib::font_google()`, so the site needs no network at the demo.

### Hierarchy
- **Display** (700, 3.875rem, 0.92): page titles in caps, one per page.
- **Value** (700, 6.5rem, 0.85): the chosen province's value in vermilion.
- **Figure** (700, 3rem, 1): key figures on Ikhtisar.
- **Title** (800, 1.375rem): leaf titles, written as findings.
- **Body** (400, 1rem): the few sentences, at most one per chart, 60ch wide at most.
- **Control** (600, 0.875rem): segments and buttons.
- **Label** (700, 0.6875rem, 0.12em, caps): legend ends and counts, never above a heading.

### Named Rules
**The Sixty Word Rule.** A page carries at most 60 words outside labels, province names and numbers, except the
sentences Pola writes as results of the visitor's own choice (correlation, slope, regression), which the user asked for
on 3 December 2026. Test statistics live in tooltips.

## Layout

A 216 px rail on the left holding the wordmark, the four tabs and the Indonesia and chosen-province blocks; content at
40 px side padding with a 20 px grid gap, and a one-line footer under every page ("© 2026 SIGI. Data: BPS; Gini Ratio
dan kemiskinan per Maret, TPT per Februari."). Titles carry no month; the footer names the months once.
Ikhtisar: the main leaf across the full width with a Peta, Urutan, Tren, Tabel switch, because Indonesia is about 2,8
times wider than tall; below it the Indonesia or province leaf (one third) beside four key figures as rows (two thirds).
Below 1200 px the map is 320 px tall and the panel and figures (two by two) stack. Bandingkan: position chart full
width, then trend and urban-rural side by side. Pola: two columns from 1200 px, one below. Kelompok: the map full width, then three
group leaves in a row from 1200 px, stacked below. Below 992 px the grids become one column; below 768 px the rail folds above the page,
the four tabs sit in a row above the page, and leaves pad 16 px.

## Elevation & Depth

Flat. Leaves separate by keyline and the ground around them, never by shadow.

### Named Rules
**The Keyline Rule.** If an element needs separating, give it a 1 px ink keyline or space, never a shadow.

## Shapes

Chips and controls 8 px radius; rail tabs and leaves 10 px.

## Components

### Navigation
Four rail tabs from `radioButtons()`, each tinted with its page hue and inset from the rail edge; the active one fills
with the hue. Hover draws an inset ring in the hue. No line joins a tab to the page. The menu names are English
(Overview, Compare, Patterns, Clusters, chosen by the user on 4 December 2026); page titles and content stay Indonesian.
The tabs start 28 px below the wordmark.

### Inputs / Fields
Province search (selectize) at the top of the chosen-province leaf on Ikhtisar; it empties after a pick because the
leaf names the province in large type. Indicator and view choices are chips with padding (`chip_input()`); the
selected chip takes the page hue. The year is a box the visitor can type into, styled like the province search, with two
stacked triangles inside it that step one year up or down and fade at either end; typed years outside the data snap to
the nearest one. It stays one box however many years the data holds. Beside it the Putar button, chrome yellow with an
ink keyline, steps through the years from R (`year_control()`) and reads Jeda while it plays.

### Map (signature)
echarts map of 38 provinces from one GeoJSON registered once; colour ramp from leaf to the page hue, one scale for all
three years so playing the years shows change; draggable legend filters provinces; the chosen province has a 3 px
vermilion outline.

### Charts
echarts with one shared theme (`sg_chart()`): Archivo text, leaf tooltips with an ink keyline, eased updates of 450 ms
so marks move rather than redraw. Numbers are formatted in R with Indonesian decimals and travel as an extra data
dimension or a finished tooltip line; tooltips always carry finished text, because echarts reads dimension templates
only in labels. Axes that need numbers format them with the one JavaScript formatter the user allowed (`AXIS_NUMBER`,
Indonesian locale). Indonesia appears as a dashed ink line, 2 px, with a bold ink label (`ref_line_style()`), or as a
diamond; for indicators without an official national figure it is the 38-province average and says so. Fitted trend
lines are solid so they never read as the Indonesia line. On the ranking the line runs over the bars and the values
stand in one column right of the longest bar, so the line never crosses a value. Every main leaf has a title.

### Key Figures
A leaf with a narrow 3rem figure and one line of explanation under it.

### Group Leaves
Kelompok's three groups as leaves: colour swatch, name, count in mono caps, five bars showing each clustering
indicator against the 38-province average, one policy line, a "Sorot di peta" button, and member chips that choose a
province.

## Do's and Don'ts

### Do:
- **Do** write every leaf title as the finding or question it answers.
- **Do** keep vermilion for the chosen province alone.
- **Do** format every visible number in R so decimals use a comma.
- **Do** put test statistics in tooltips and the plain-language result in the sentence.

### Don't:
- **Don't** add method, limitation or processing sections; the report carries them.
- **Don't** fill the ground with a page hue; hue shows on tabs, title bars, data and selected controls only.
- **Don't** draw a line or edge that joins the rail to the page.
- **Don't** add shadows, gradients on surfaces, or a label above a heading.
- **Don't** use an alarm colour for the poorest group.
