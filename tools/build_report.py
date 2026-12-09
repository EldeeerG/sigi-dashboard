"""Builds laporan/Laporan-UAS-EVD-SIGI.docx from the Markdown chapters in laporan/ (plan 15, T08-005).

Layout follows the lecturer's rules in the team guide (A4, font 12, margins 3 cm on every side, line spacing 1.5,
at most 30 pages before the appendix) and, where those are silent, the FTMM thesis guide (section 6): Times New Roman 12, line spacing 1.5, justified paragraphs with a first-line indent, chapter titles centred on two
lines, table titles above and figure titles below in 10 pt, lists numbered or lettered (no bullets), foreign terms in
italics, roman page numbers before Bab I and arabic from Bab I.

Markdown accepted: '#' chapter, '##' section, '###' subsection, paragraphs, '1.' and '-' lists (dashes become a., b.),
pipe tables preceded by a 'Tabel x.y ...' line, images '![Gambar x.y ...](path){w=cm}' (two on one line sit side by
side), '$$ formula || (x.y)' equations, '::: center text', '::: toc FIELD', '::: include file.md', '\\pagebreak',
**bold**, *italic*, `code`.
Run from the project root: python tools/build_report.py
"""

import re
from pathlib import Path

from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK, WD_TAB_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Inches, Pt

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "laporan"
OUT = SRC / "Laporan-UAS-EVD-SIGI.docx"
CHAPTERS = ["judul.md", "bab-1.md", "bab-2.md", "bab-3.md", "bab-4.md", "bab-5.md", "pustaka.md", "lampiran.md"]
FONT = "Times New Roman"
TEXT_WIDTH = Cm(21 - 3 - 3)

# Foreign terms set in italics wherever they appear in running text (guide 6.2.1).
FOREIGN = ["pre-processing", "missing value", "outlier", "dashboard", "scatter plot", "dumbbell chart", "bump chart",
           "dot plot", "choropleth", "tooltip", "cache", "elbow", "silhouette", "z-score", "boxplot", "heatmap",
           "studentized", "state of the art", "seed", "framework", "deploy"]
FOREIGN_RE = re.compile(r"(?<![\w-])(" + "|".join(re.escape(t) for t in sorted(FOREIGN, key=len, reverse=True))
                        + r")(?![\w])", re.IGNORECASE)
INLINE_RE = re.compile(r"(\*\*[^*]+\*\*|\*[^*]+\*|`[^`]+`)")


def set_font(run, size=12, bold=None, italic=None):
    run.font.name = FONT
    run._element.rPr.rFonts.set(qn("w:eastAsia"), FONT)
    run.font.size = Pt(size)
    if bold is not None:
        run.bold = bold
    if italic is not None:
        run.italic = italic


def add_runs(par, text, size=12, bold=False, italic_terms=True):
    for part in INLINE_RE.split(text):
        if not part:
            continue
        if part.startswith("**"):
            pieces, b, it = [part[2:-2]], True, False
        elif part.startswith("`"):
            pieces, b, it = [part[1:-1]], False, False
        elif part.startswith("*"):
            pieces, b, it = [part[1:-1]], False, True
        else:
            pieces, b, it = [part], False, False
        for piece in pieces:
            chunks = FOREIGN_RE.split(piece) if italic_terms and not it else [piece]
            for i, chunk in enumerate(chunks):
                if chunk:
                    r = par.add_run(chunk)
                    set_font(r, size, bold or b, it or (italic_terms and i % 2 == 1))


def fmt(par, align=WD_ALIGN_PARAGRAPH.JUSTIFY, spacing=1.5, indent=None, left=None, before=0, after=0, keep=False):
    pf = par.paragraph_format
    par.alignment = align
    pf.line_spacing = spacing
    pf.space_before = Pt(before)
    pf.space_after = Pt(after)
    if indent is not None:
        pf.first_line_indent = indent
    if left is not None:
        pf.left_indent = left
    pf.widow_control = True
    if keep:
        pf.keep_with_next = True


def add_field(par, instr, size=12):
    run = par.add_run()
    set_font(run, size)
    for tag, text in (("begin", None), (None, instr), ("separate", None), (None, "Klik kanan, Update Field"), ("end", None)):
        if tag:
            el = OxmlElement("w:fldChar")
            el.set(qn("w:fldCharType"), tag)
            run._r.append(el)
        elif text == instr:
            el = OxmlElement("w:instrText")
            el.set(qn("xml:space"), "preserve")
            el.text = f" {instr} "
            run._r.append(el)
        else:
            t = OxmlElement("w:t")
            t.text = text
            run._r.append(t)


def page_numbers(section, fmt_name):
    sect = section._sectPr
    pg = OxmlElement("w:pgNumType")
    pg.set(qn("w:fmt"), fmt_name)
    pg.set(qn("w:start"), "1")
    sect.append(pg)
    section.footer.is_linked_to_previous = False
    footer = section.footer.paragraphs[0]
    footer.alignment = WD_ALIGN_PARAGRAPH.CENTER
    add_field(footer, "PAGE")


def heading(doc, text, level):
    style = {1: "Heading 1", 2: "Heading 2", 3: "Heading 3"}[level]
    par = doc.add_paragraph(style=style)
    if level == 1:
        m = re.match(r"(BAB [IVX]+)\s+(.*)", text)
        fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.5, Cm(0), after=12, keep=True)
        if m:
            add_runs(par, m.group(1), 12, True, False)
            par.runs[-1].add_break(WD_BREAK.LINE)
            add_runs(par, m.group(2), 12, True, False)
        else:
            add_runs(par, text, 12, True, False)
    else:
        fmt(par, WD_ALIGN_PARAGRAPH.LEFT, 1.5, Cm(0), before=6, keep=True)
        add_runs(par, text, 12, level == 2)
    for r in par.runs:
        r.font.color.rgb = None
    return par


def caption(doc, text, kind):
    par = doc.add_paragraph(style=f"Keterangan {kind}")
    if kind == "Tabel":
        fmt(par, WD_ALIGN_PARAGRAPH.LEFT, 1.0, Cm(0), before=6, keep=True)
    else:
        fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.0, Cm(0), after=6)
    add_runs(par, text, 10)
    tc_field(par, text, kind)


def tc_field(par, text, kind):
    # A TC field per caption feeds the tables and figures lists (TOC switches f t and f g); Word ignored a style-based
    # list built from the caption styles.
    plain = re.sub(r"[*`]", "", text).replace('"', "''")
    run = par.add_run()
    for tag, body in (("begin", None), (None, f' TC "{plain}" \\f {kind[0].lower()} \\l 1 '), ("end", None)):
        if tag:
            el = OxmlElement("w:fldChar")
            el.set(qn("w:fldCharType"), tag)
        else:
            el = OxmlElement("w:instrText")
            el.set(qn("xml:space"), "preserve")
            el.text = body
        run._r.append(el)


def table(doc, rows):
    cells = [[c.strip() for c in r.strip().strip("|").split("|")] for r in rows]
    header, body = cells[0], [r for r in cells[2:]]
    t = doc.add_table(rows=1 + len(body), cols=len(header))
    t.style = "Table Grid"
    t.alignment = WD_TABLE_ALIGNMENT.CENTER
    for j, h in enumerate(header):
        p = t.rows[0].cells[j].paragraphs[0]
        fmt(p, WD_ALIGN_PARAGRAPH.CENTER, 1.0, Cm(0))
        add_runs(p, h, 10, True)
    for i, row in enumerate(body, start=1):
        for j, v in enumerate(row[:len(header)]):
            p = t.rows[i].cells[j].paragraphs[0]
            numeric = re.fullmatch(r"[<>+\-]?\s?[\d.,]+%?|\d+", v.strip()) is not None
            fmt(p, WD_ALIGN_PARAGRAPH.CENTER if numeric else WD_ALIGN_PARAGRAPH.LEFT, 1.0, Cm(0))
            add_runs(p, v, 10)
    # Full text width, columns shared by the length of their longest entry, so long text does not wrap into a narrow
    # column and stretch the table down the page.
    t.autofit = False
    weights = [min(max(len(r[j]) if j < len(r) else 0 for r in [header] + body), 45) + 6 for j in range(len(header))]
    for j, w in enumerate(weights):
        width = int(TEXT_WIDTH * w / sum(weights))
        for row in t.rows:
            row.cells[j].width = width
    # Header row repeats when a table runs over a page.
    tr_pr = t.rows[0]._tr.get_or_add_trPr()
    el = OxmlElement("w:tblHeader")
    el.set(qn("w:val"), "true")
    tr_pr.append(el)
    spacer = doc.add_paragraph()
    fmt(spacer, spacing=1.0, indent=Cm(0))


IMAGE_RE = re.compile(r"!\[([^\]]*)\]\(([^)]*)\)(?:\{w=([\d.]+)\})?")


def picture_width(path, width, max_height):
    from PIL import Image
    with Image.open(path) as im:
        w, h = im.size
    return int(max_height * w / h) if width * h / w > max_height else width


def image(doc, specs):
    """One image across the text width, or two side by side in a borderless table, each with its caption below."""
    if len(specs) == 1:
        text, path, w = specs[0]
        full = (SRC / path).resolve()
        width = Cm(float(w)) if w else TEXT_WIDTH
        par = doc.add_paragraph()
        fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.0, Cm(0), before=6, keep=True)
        par.add_run().add_picture(str(full), width=picture_width(full, width, Cm(12)))
        # An image without a title (the logo on the title page) gets no caption and stays out of the figures list.
        if text:
            caption(doc, text, "Gambar")
        return
    t = doc.add_table(rows=1, cols=len(specs))
    t.alignment = WD_TABLE_ALIGNMENT.CENTER
    half = int(TEXT_WIDTH / len(specs)) - Cm(0.3)
    for cell, (text, path, w) in zip(t.rows[0].cells, specs):
        full = (SRC / path).resolve()
        par = cell.paragraphs[0]
        fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.0, Cm(0), keep=True)
        par.add_run().add_picture(str(full), width=picture_width(full, half, Cm(9)))
        cap = cell.add_paragraph(style="Keterangan Gambar")
        caption_into(cap, text)
    spacer = doc.add_paragraph()
    fmt(spacer, spacing=1.0, indent=Cm(0))


def caption_into(par, text):
    fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.0, Cm(0), after=6)
    add_runs(par, text, 10)
    tc_field(par, text, "Gambar")


def equation(doc, text):
    formula, number = [s.strip() for s in text.split("||")]
    par = doc.add_paragraph()
    fmt(par, WD_ALIGN_PARAGRAPH.LEFT, 1.5, Cm(0))
    stops = par.paragraph_format.tab_stops
    stops.add_tab_stop(int(TEXT_WIDTH / 2), WD_TAB_ALIGNMENT.CENTER)
    stops.add_tab_stop(TEXT_WIDTH, WD_TAB_ALIGNMENT.RIGHT)
    add_runs(par, "\t" + formula + "\t" + number, 12, italic_terms=False)


def list_item(doc, marker, text, level):
    par = doc.add_paragraph()
    left = Cm(0.75 + 0.75 * level)
    fmt(par, WD_ALIGN_PARAGRAPH.JUSTIFY, 1.5, Cm(-0.75), left)
    par.paragraph_format.tab_stops.add_tab_stop(left)
    add_runs(par, f"{marker}\t{text}")


def paragraph(doc, text, ref=False, plain=False):
    par = doc.add_paragraph()
    if ref:
        fmt(par, WD_ALIGN_PARAGRAPH.LEFT, 1.0, Cm(-1.27), Cm(1.27), after=8)
    elif plain:
        fmt(par, WD_ALIGN_PARAGRAPH.CENTER, 1.5, Cm(0))
    else:
        fmt(par, indent=Inches(0.38))
    add_runs(par, text, italic_terms=not ref)


def next_line(lines, i):
    for line in lines[i + 1:]:
        if line.strip():
            return line.strip()
    return ""


def render(doc, lines, ref=False):
    i, letters = 0, "abcdefghijklmnopqrstuvwxyz"
    bullet_count = {}
    while i < len(lines):
        line = lines[i].rstrip("\n")
        s = line.strip()
        if not s:
            bullet_count.clear()
            i += 1
            continue
        if s.startswith("<!--"):
            while "-->" not in lines[i]:
                i += 1
            i += 1
            continue
        if s == "\\pagebreak":
            doc.add_paragraph().add_run().add_break(WD_BREAK.PAGE)
        elif s.startswith("::: "):
            kind, _, text = s[4:].partition(" ")
            if kind == "center":
                paragraph(doc, text, plain=True)
            elif kind == "include":
                render(doc, (SRC / text).read_text(encoding="utf-8").splitlines())
            elif kind == "toc":
                par = doc.add_paragraph()
                fmt(par, WD_ALIGN_PARAGRAPH.LEFT, 1.0, Cm(0))
                add_field(par, text)
        elif s.startswith("### "):
            heading(doc, s[4:], 3)
        elif s.startswith("## "):
            heading(doc, s[3:], 2)
        elif s.startswith("# "):
            heading(doc, s[2:], 1)
        elif s.startswith("$$ "):
            equation(doc, s[3:])
        elif s.startswith("!["):
            image(doc, IMAGE_RE.findall(s))
        elif re.match(r"Tabel (\d+|L)\.\d+ ", s) and next_line(lines, i).startswith(("|", "::: include")):
            caption(doc, s, "Tabel")
        elif s.startswith("|"):
            rows = []
            while i < len(lines) and lines[i].strip().startswith("|"):
                rows.append(lines[i])
                i += 1
            table(doc, rows)
            continue
        elif re.match(r"\d+\. ", s):
            level = (len(line) - len(line.lstrip())) // 3
            m = re.match(r"(\d+)\. (.*)", s)
            list_item(doc, f"{m.group(1)}.", m.group(2), level)
        elif s.startswith("- "):
            level = (len(line) - len(line.lstrip())) // 2
            n = bullet_count.get(level, 0)
            bullet_count[level] = n + 1
            list_item(doc, f"{letters[n]}.", s[2:], level)
        else:
            paragraph(doc, s, ref=ref)
        i += 1


def styles(doc):
    st = doc.styles
    normal = st["Normal"]
    normal.font.name = FONT
    normal.font.size = Pt(12)
    normal.element.rPr.rFonts.set(qn("w:eastAsia"), FONT)
    for name in ("Heading 1", "Heading 2", "Heading 3"):
        h = st[name]
        h.font.name = FONT
        h.font.size = Pt(12)
        h.font.color.rgb = None
        h.element.rPr.rFonts.set(qn("w:ascii"), FONT)
        h.element.rPr.rFonts.set(qn("w:hAnsi"), FONT)
    from docx.enum.style import WD_STYLE_TYPE
    for kind in ("Tabel", "Gambar"):
        s = st.add_style(f"Keterangan {kind}", WD_STYLE_TYPE.PARAGRAPH)
        s.base_style = normal
        s.font.size = Pt(10)
    # Contents lists at single spacing with no gap between entries (guide 6.2.3).
    for name in ("toc 1", "toc 2"):
        try:
            ts = st[name]
        except KeyError:
            ts = st.add_style(name, WD_STYLE_TYPE.PARAGRAPH)
        ts.paragraph_format.space_after = Pt(0)
        ts.paragraph_format.line_spacing = 1.0
    # Word asks to refresh the contents, tables and figures lists when the file is opened.
    upd = OxmlElement("w:updateFields")
    upd.set(qn("w:val"), "true")
    doc.settings.element.append(upd)


def main():
    doc = Document()
    styles(doc)
    sec = doc.sections[0]
    sec.page_height, sec.page_width = Cm(29.7), Cm(21)
    sec.top_margin, sec.left_margin, sec.bottom_margin, sec.right_margin = Cm(3), Cm(3), Cm(3), Cm(3)
    sec.footer_distance = Cm(1.5)
    sec.different_first_page_header_footer = True
    page_numbers(sec, "lowerRoman")
    for name in CHAPTERS:
        path = SRC / name
        if not path.exists():
            continue
        lines = path.read_text(encoding="utf-8").splitlines()
        if name == "bab-1.md":
            new = doc.add_section(WD_SECTION.NEW_PAGE)
            new.different_first_page_header_footer = False
            page_numbers(new, "decimal")
        elif name != "judul.md":
            doc.add_paragraph().add_run().add_break(WD_BREAK.PAGE)
        render(doc, lines, ref=(name == "pustaka.md"))
    doc.save(OUT)
    print("saved", OUT.relative_to(ROOT))


if __name__ == "__main__":
    main()
