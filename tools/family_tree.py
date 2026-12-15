#!/usr/bin/env python3
"""Draw the family-tree figure of the READMEs: assets/family-tree.png and assets/family-tree.zh-CN.png.

Rows, dates and branches follow docs/family-tree.md. A report is dated by the month in its arXiv ID.

    python3 tools/family_tree.py          # writes the two PNGs (2x)
    python3 tools/family_tree.py --svg    # also writes the SVG next to each PNG

Needs Playwright for Python with Chromium, and the fonts Inter, Noto Sans SC and JetBrains Mono.
"""
import argparse
import sys
from pathlib import Path
from xml.sax.saxutils import escape

from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "assets"

SANS = "Inter, 'Noto Sans SC', sans-serif"
MONO = "'JetBrains Mono', monospace"
# Light editorial palette: white card, soft tints, one clear colour per family (line colour, text colour)
INK, MUTED, DIM, TITLE = "#1F2937", "#5B6472", "#8A94A3", "#111827"
PAPER, BORDER, GRID, GRID_Q, EARLY_BG = "#FFFFFF", "#E3E7ED", "#E3E8EE", "#EEF1F5", "#F7F9FB"
TAGS = {"typo": ("Pckage", "#D9434E", "#FDECEE"), "fixed": ("Package", "#4B5B70", "#EBF0F5")}

# Point kinds: s = LaTeX source checked, p = first page only, h = date written in the file itself.
# Siblings are listed latest first, so no branch line has to cross another row's line.
FAMILIES = [
    dict(color="#3B7DDD", ink="#2459A8", repo="templates/deepmind-style",
         name={"en": "DeepMind class", "zh": "DeepMind 类文件"},
         info={"en": [("m", "deepmind.cls → googledeepmind.cls → google.cls"), ("s", "  ·  CC BY-SA 4.0")],
               "zh": [("m", "deepmind.cls → googledeepmind.cls → google.cls"), ("s", "  ·  CC BY-SA 4.0")]},
         rows=[
             dict(id="deepmind", label="deepmind.cls", mono=True, tag="typo",
                  pts=[("2018-12", "h"), ("2020-06", "s"), ("2021-12", "s")],
                  annot=("2021-12", {"en": "Pckage typo first seen: Gopher, 2021",
                                     "zh": "Pckage 错字最早见于 Gopher（2021）"})),
             dict(id="deepseek", parent="deepmind", label="DeepSeek", tag="typo",
                  pts=[("2024-01", "s"), ("2024-12", "s"), ("2025-01", "s"), ("2026-06", "s")]),
             dict(id="kwai", parent="deepseek", label={"en": "Kuaishou KwaiKAT", "zh": "快手 KwaiKAT"}, tag="typo",
                  pts=[("2025-07", "s"), ("2026-07", "s")]),
             dict(id="xiaomi", parent="deepseek", label={"en": "Xiaomi MiMo", "zh": "小米 MiMo"}, tag="typo",
                  pts=[("2025-05", "s"), ("2026-10", "s")]),
             dict(id="stepfun", parent="deepseek", label={"en": "StepFun", "zh": "阶跃星辰"}, tag="typo",
                  pts=[("2025-03", "s"), ("2026-02", "s")],
                  note=("left", {"en": "via Open-Reasoner-Zero", "zh": "经 Open-Reasoner-Zero"})),
             dict(id="gdm", parent="deepmind", label="googledeepmind.cls", mono=True, tag="typo",
                  pts=[("2023-09", "h"), ("2024-04", "s"), ("2025-03", "s"), ("2026-07", "s")]),
             dict(id="minimax", parent="gdm", label="MiniMax", tag="typo",
                  pts=[("2025-06", "s"), ("2026-12", "p")]),
             dict(id="google", parent="gdm", label="google.cls", mono=True, tag="fixed",
                  pts=[("2025-03", "h"), ("2025-07", "s")]),
             dict(id="nvidia", parent="gdm", label="NVIDIA", tag="typo",
                  pts=[("2024-08", "h"), ("2025-04", "s"), ("2025-08", "s")]),
         ]),
    dict(color="#9A6ACB", ink="#6E44A3", repo="templates/meta-style",
         name={"en": "Meta FAIR class", "zh": "Meta FAIR 类文件"},
         info={"en": [("m", "fairmeta.cls"), ("s", "  ·  MIT copy in "), ("m", "facebookresearch/metapaired")],
               "zh": [("m", "fairmeta.cls"), ("s", "  ·  MIT 版本见 "), ("m", "facebookresearch/metapaired")]},
         rows=[
             dict(id="meta", label="Meta FAIR / MSL",
                  pts=[("2024-07", "s"), ("2025-06", "s"), ("2026-06", "p"), ("2026-09", "p")]),
             dict(id="ant", parent="meta", label={"en": "Ant Group Ling", "zh": "蚂蚁百灵"},
                  pts=[("2025-06", "p"), ("2025-10", "s"), ("2026-06", "s")]),
             dict(id="seed", parent="meta", label={"en": "ByteDance Seed", "zh": "字节 Seed"}, tag="typo",
                  pts=[("2025-03", "s"), ("2025-04", "s")]),
             dict(id="thu", parent="seed", label={"en": "Tsinghua College of AI", "zh": "清华 AI 学院（综述）"},
                  tag="typo", pts=[("2026-05", "s")]),
             dict(id="ai2", parent="meta", label="Ai2",
                  pts=[("2024-11", "s"), ("2025-01", "s"), ("2025-12", "s")]),
             dict(id="hf", parent="ai2", label="Hugging Face",
                  pts=[("2025-04", "s"), ("2025-10", "s")]),
         ]),
    dict(color="#22A07D", ink="#167A5E", repo="templates/qwen-style",
         name={"en": "Qwen's edited COLM style", "zh": "Qwen 改的 COLM 样式"},
         info={"en": [("m", "colm2024_conference.sty"), ("s", "  ·  the COLM 2024 style plus 89 lines by Qwen")],
               "zh": [("m", "colm2024_conference.sty"), ("s", "  ·  COLM 2024 官方样式加上 Qwen 改的 89 行")]},
         rows=[
             dict(id="qwen", label="Qwen", pts=[("2024-12", "s"), ("2025-05", "s"), ("2026-04", "s")]),
             dict(id="hunyuan", parent="qwen", label={"en": "Tencent Hunyuan", "zh": "腾讯混元"}, pts=[("2026-09", "s")]),
             dict(id="keye", parent="qwen", label={"en": "Kuaishou Keye", "zh": "快手 Keye"}, pts=[("2026-06", "s")]),
             dict(id="ms", parent="qwen", label={"en": "Microsoft AI Frontiers", "zh": "微软 AI Frontiers"},
                  pts=[("2026-03", "s")]),
             dict(id="ernie", parent="qwen", label={"en": "Baidu ERNIE 5.0", "zh": "百度文心 ERNIE 5.0"},
                  pts=[("2026-02", "s")],
                  note=("right", {"en": "+ Meta-style title panel", "zh": "+ Meta 式标题框"})),
             dict(id="tongyi", parent="qwen", label={"en": "Tongyi", "zh": "通义"}, pts=[("2025-10", "s")]),
             dict(id="dots", parent="qwen", label={"en": "rednote dots.llm1", "zh": "小红书 dots.llm1"},
                  pts=[("2025-06", "s")]),
         ]),
    dict(color="#E0912B", ink="#A8620F", repo="templates/arxiv-style",
         name={"en": "arxiv-style (open source)", "zh": "arxiv-style 开源模板"},
         info={"en": [("m", "kourgeorge/arxiv-style"), ("s", "  ·  MIT  ·  about 1.6k stars")],
               "zh": [("m", "kourgeorge/arxiv-style"), ("s", "  ·  MIT  ·  约 1.6k 星")]},
         rows=[
             dict(id="kg", label="kourgeorge/arxiv-style", mono=True, pts=[("2020", "h")]),
             dict(id="longcat", parent="kg", label={"en": "Meituan LongCat", "zh": "美团 LongCat"},
                  pts=[("2025-09", "p"), ("2026-01", "s")]),
             dict(id="pangu", parent="kg", label={"en": "Huawei Pangu", "zh": "华为盘古"}, pts=[("2025-04", "s")]),
             dict(id="kimi", parent="kg", label="Kimi", pts=[("2025-01", "s"), ("2025-07", "s"), ("2026-07", "p")]),
         ]),
]

TEXT = {
    "en": dict(
        title="Who adapted whose class file: LLM report templates on arXiv, 2018–2026",
        sub="One row per lab file; dots are the arXiv reports we checked. "
            "Each branch joins a file to the file it was edited from.",
        legend=[("s", "LaTeX source checked"), ("p", "first page only"), ("h", "date written in the file"),
                ("ext", "copied again later"), ("typo", "carries DeepMind's typo"), ("fixed", "typo fixed")],
        early="2018–23 compressed",
        foot=["Official conference styles: NeurIPS (Zhipu GLM, Mistral, Tencent Hunyuan in 2024), "
              "ICML (Hugging Face SmolLM2), ICLR (Anthropic papers).",
              "No brand class file of their own: OpenAI, Anthropic, Apple. Cohere had one written (cohere.cls).",
              "Evidence for every row: docs/family-tree.md  ·  as of 2026-12-12"]),
    "zh": dict(
        title="大模型技术报告模板族谱：谁改了谁的类文件（2018–2026）",
        sub="每行是一家机构的类文件或样式文件，圆点是查过的 arXiv 报告；每条分支连到它改自的那份文件。",
        legend=[("s", "查过 LaTeX 源码"), ("p", "只看了首页"), ("h", "文件里写的日期"),
                ("ext", "之后又被别家复制"), ("typo", "带着 DeepMind 的错字"), ("fixed", "错字已改对")],
        early="2018–23 年压缩显示",
        foot=["用会议官方样式的：NeurIPS（智谱 GLM、Mistral、2024 年的腾讯混元）、"
              "ICML（Hugging Face SmolLM2）、ICLR（Anthropic 的论文）。",
              "没有单独的品牌类文件：OpenAI、Anthropic、苹果。Cohere 请人写了一套 cohere.cls。",
              "每一行的证据见 docs/family-tree.zh-CN.md  ·  信息截至 2026-12-12"]),
}

W, PAD = 1060, 28
LX0, LX1 = PAD + 12, 292            # label column; tag pills end at LX1
TX0, TX1 = 308, W - PAD - 12        # time axis
EARLY = 150                         # width given to 2018-2023; 2024-2026 share the rest
MONTH = (TX1 - TX0 - EARLY) / 36
ROW, ROW_ANNOT, HEAD, INDENT = 25, 40, 30, 14
FS = dict(title=22, sub=13.5, legend=12, axis=13.5, axis_early=11.5, head=13.5, info=12, mono_info=11.5,
          label=13.5, mono_label=12.5, pill=10.5, note=11.5, foot=12)


def x_idx(i):
    """x of month index i, counted from January 2018."""
    return TX0 + i / 72 * EARLY if i < 72 else TX0 + EARLY + (i - 72) * MONTH


def x_of(d):
    y, m = (int(d), 6.0) if len(d) == 4 else (int(d[:4]), int(d[5:]) - 0.5)
    return x_idx((y - 2018) * 12 + m)


def tr(v, lang):
    return v[lang] if isinstance(v, dict) else v


def draw(lang, measure):
    t = TEXT[lang]
    out = []

    def text(x, y, s, size, fill=INK, weight=400, mono=False, anchor="start", cls="t"):
        out.append(f'<text class="{cls}" x="{x:.1f}" y="{y:.1f}" font-family="{MONO if mono else SANS}" '
                   f'font-size="{size}" font-weight="{weight}" fill="{fill}" text-anchor="{anchor}">{escape(s)}</text>')

    def pill_width(kind):
        return measure(TAGS[kind][0], FS["pill"], 500, True) + 12

    def pill(x, y, kind):
        s, fg, bg = TAGS[kind]
        w = pill_width(kind)
        out.append(f'<rect class="pill" x="{x:.1f}" y="{y - 8:.1f}" width="{w:.1f}" height="16" rx="8" fill="{bg}"/>')
        text(x + w / 2, y + 3.7, s, FS["pill"], fg, 500, True, "middle", "pilltext")
        return w

    def mark(x, y, kind, color):
        if kind == "s":
            out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4.6" fill="{color}" stroke="{PAPER}" stroke-width="1.6"/>')
        elif kind == "p":
            out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="{PAPER}" stroke="{color}" stroke-width="1.8"/>')
        else:
            for fill, extra in ((PAPER, f'stroke="{color}" stroke-width="1.6"'), (color, 'fill-opacity="0.3"')):
                out.append(f'<rect x="{x - 3.8:.1f}" y="{y - 3.8:.1f}" width="7.6" height="7.6" fill="{fill}" {extra} '
                           f'transform="rotate(45 {x:.1f} {y:.1f})"/>')

    # legend items, wrapped onto a second line when they do not fit
    legend, lx, row = [], PAD + 14, 0
    for kind, label in t["legend"]:
        w = {"s": 10, "p": 10, "h": 10, "ext": 22}.get(kind) or pill_width(kind)
        width = w + 7 + measure(label, FS["legend"]) + 19
        if lx + width - 19 > W - PAD - 14:
            lx, row = PAD + 14, row + 1
        legend.append((lx, row, kind, label, w))
        lx += width

    # vertical layout
    y_title = PAD + 26
    y_sub = y_title + 26
    y_leg = y_sub + 30
    axis_y = y_leg + 22 * row + 38
    fams, cy_of, yy = [], {}, axis_y + 10
    for f in FAMILIES:
        top, rows = yy, []
        yy += HEAD + 4
        for r in f["rows"]:
            h = ROW_ANNOT if r.get("annot") else ROW
            cy_of[r["id"]] = yy + h - ROW / 2
            rows.append((r, yy, h))
            yy += h
        fams.append((f, top, rows))
        yy += 14
    grid_bottom = yy - 10
    foot_y = grid_bottom + 30
    H = int(foot_y + 19 * (len(t["foot"]) - 1) + PAD)

    out.append(f'<rect x="0.5" y="0.5" width="{W - 1}" height="{H - 1}" rx="14" fill="{PAPER}" stroke="{BORDER}"/>')
    text(PAD + 14, y_title, t["title"], FS["title"], TITLE, 600, cls="title")
    text(PAD + 14, y_sub, t["sub"], FS["sub"], MUTED, cls="sub")
    for lx, row, kind, label, w in legend:
        ly = y_leg + 22 * row
        if kind in ("s", "p", "h"):
            mark(lx + 5, ly - 4.5, kind, MUTED)
        elif kind == "ext":
            out.append(f'<line x1="{lx:.1f}" y1="{ly - 4.5:.1f}" x2="{lx + w:.1f}" y2="{ly - 4.5:.1f}" stroke="{MUTED}" '
                       f'stroke-width="1.8" stroke-dasharray="1.5 3.5" stroke-linecap="round"/>')
        else:
            pill(lx, ly - 4.5, kind)
        text(lx + w + 7, ly, label, FS["legend"], MUTED, cls="legend")

    # time grid behind everything else
    out.append(f'<rect x="{TX0}" y="{axis_y}" width="{EARLY}" height="{grid_bottom - axis_y:.1f}" fill="{EARLY_BG}"/>')
    for f, top, rows in fams:
        for k, (r, ry, h) in enumerate(rows):
            if k % 2:
                out.append(f'<rect x="{PAD + 4}" y="{ry:.1f}" width="{W - 2 * PAD - 8}" height="{h}" rx="4" '
                           f'fill="{f["color"]}" fill-opacity="0.045"/>')
    for i in range(72, 109, 3):
        if i % 12:
            out.append(f'<line x1="{x_idx(i):.1f}" y1="{axis_y}" x2="{x_idx(i):.1f}" y2="{grid_bottom:.1f}" '
                       f'stroke="{GRID_Q}" stroke-dasharray="2 3"/>')
    for year in range(2018, 2028):
        x = x_idx((year - 2018) * 12)
        out.append(f'<line x1="{x:.1f}" y1="{axis_y - (7 if year >= 2024 else 4)}" x2="{x:.1f}" y2="{grid_bottom:.1f}" '
                   f'stroke="{GRID}"/>')
    for year in (2018, 2020, 2022):
        text(x_idx((year - 2018) * 12 + 6), axis_y - 8, str(year), FS["axis_early"], DIM, anchor="middle", cls="axis")
    for year in (2024, 2025, 2026):
        text(x_idx((year - 2018) * 12 + 6), axis_y - 9, str(year), FS["axis"], INK, 600, anchor="middle", cls="axis")
    out.append(f'<line x1="{TX0}" y1="{axis_y}" x2="{TX1}" y2="{axis_y}" stroke="{GRID}"/>')
    text(TX0 + EARLY / 2, grid_bottom - 8, t["early"], 11, DIM, anchor="middle", cls="early")

    conns, lines, marks, labels = [], [], [], []
    for f, top, rows in fams:
        c, ink = f["color"], f["ink"]
        out.append(f'<rect x="{PAD}" y="{top}" width="{W - 2 * PAD}" height="{HEAD}" rx="7" fill="{c}" fill-opacity="0.11"/>')
        out.append(f'<rect x="{PAD}" y="{top}" width="4" height="{HEAD}" rx="2" fill="{c}"/>')
        spans = [f'<tspan font-weight="600" fill="{ink}">{escape(f["name"][lang])}</tspan>']
        for kind, s in f["info"][lang]:
            mono = kind == "m"
            spans.append(f'<tspan font-family="{MONO if mono else SANS}" font-size="{FS["mono_info"] if mono else FS["info"]}" '
                         f'fill="{INK if mono else MUTED}">{escape(s)}</tspan>')
        out.append(f'<text class="head" x="{LX0}" y="{top + 19.5}" font-family="{SANS}" font-size="{FS["head"]}">'
                   f'{spans[0]}&#160;&#160;&#160;{"".join(spans[1:])}</text>')
        text(W - PAD - 14, top + 19.5, "→ " + f["repo"], FS["mono_info"], ink, 500, True, "end", "repo")

        level = {}
        for r, ry, h in rows:
            level[r["id"]] = level[r["parent"]] + 1 if r.get("parent") in level else 0
            cy = cy_of[r["id"]]
            xs = [x_of(d) for d, _ in r["pts"]]
            label, lx = tr(r["label"], lang), LX0 + level[r["id"]] * INDENT
            if r.get("mono"):
                labels.append((lx, cy + 4.3, label, FS["mono_label"], ink, 500, True, "start", "label"))
            else:
                labels.append((lx, cy + 4.7, label, FS["label"], INK, 600, False, "start", "label"))
            if r.get("tag"):
                labels.append(("pill", r["tag"], cy))
            kids = [x_of(k["pts"][0][0]) for k, _, _ in rows if k.get("parent") == r["id"]]
            if len(xs) > 1:
                lines.append(f'<line class="span" x1="{xs[0]:.1f}" y1="{cy:.1f}" x2="{xs[-1]:.1f}" y2="{cy:.1f}" '
                             f'stroke="{c}" stroke-width="2.6" stroke-linecap="round"/>')
            if kids and max(kids) > xs[-1] + 1:
                lines.append(f'<line class="ext" x1="{xs[-1]:.1f}" y1="{cy:.1f}" x2="{max(kids):.1f}" y2="{cy:.1f}" '
                             f'stroke="{c}" stroke-width="1.8" stroke-dasharray="1.5 3.5" stroke-linecap="round"/>')
            if r.get("parent"):
                py = cy_of[r["parent"]]
                conns.append(f'<line class="conn" x1="{xs[0]:.1f}" y1="{py:.1f}" x2="{xs[0]:.1f}" y2="{cy - 4.5:.1f}" '
                             f'stroke="{c}" stroke-width="1.6" stroke-opacity="0.6"/>')
            for x, (_, kind) in zip(xs, r["pts"]):
                marks.append((x, cy, kind, c))
            if r.get("note"):
                side, s = r["note"]
                x, anchor = (xs[0] - 10, "end") if side == "left" else (xs[-1] + 10, "start")
                labels.append((x, cy + 4, s[lang], FS["note"], MUTED, 400, False, anchor, "note"))
            if r.get("annot"):
                d, s = r["annot"]
                x = x_of(d)
                red = TAGS["typo"][1]
                lines.append(f'<line x1="{x:.1f}" y1="{cy - 14:.1f}" x2="{x:.1f}" y2="{cy - 5.5:.1f}" stroke="{red}" '
                             f'stroke-width="1.3"/>')
                labels.append((x - 4, cy - 18, s[lang], FS["note"], red, 600, False, "start", "annot"))

    out.extend(conns)
    out.extend(lines)
    for m in marks:
        mark(*m)
    for item in labels:
        if item[0] == "pill":
            _, kind, cy = item
            pill(LX1 - pill_width(kind), cy, kind)
        else:
            text(*item)

    for i, line in enumerate(t["foot"]):
        text(PAD + 14, foot_y + 19 * i, line, FS["foot"], MUTED, cls="foot")

    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">'
           + "".join(out) + "</svg>")
    return svg, H


QA_JS = """() => {
  const svg = document.querySelector('svg');
  const box = e => { const b = e.getBBox(); return {x: b.x, y: b.y, w: b.width, h: b.height}; };
  return {
    texts: [...svg.querySelectorAll('text')].map(e => ({cls: e.getAttribute('class'), s: e.textContent, ...box(e)})),
    lines: [...svg.querySelectorAll('line.conn, line.span, line.ext')].map(e => ({cls: e.getAttribute('class'),
      x1: +e.getAttribute('x1'), y1: +e.getAttribute('y1'), x2: +e.getAttribute('x2'), y2: +e.getAttribute('y2')})),
    pills: [...svg.querySelectorAll('rect.pill')].map(box),
  };
}"""


def qa(data, H):
    """Overlaps between texts, texts and lines, labels and tag pills, and anything outside the canvas."""
    def hit(a, b, pad=1.0):
        return (a["x"] + pad < b["x"] + b["w"] and b["x"] + pad < a["x"] + a["w"]
                and a["y"] + pad < b["y"] + b["h"] and b["y"] + pad < a["y"] + a["h"])
    issues, texts = [], [t for t in data["texts"] if t["cls"] != "pilltext"]
    for i, a in enumerate(texts):
        if a["x"] < PAD - 4 or a["x"] + a["w"] > W - PAD + 4 or a["y"] < 4 or a["y"] + a["h"] > H - 4:
            issues.append(f"outside canvas: {a['s']}")
        for b in texts[i + 1:]:
            if hit(a, b):
                issues.append(f"text overlap: {a['s']!r} / {b['s']!r}")
        for p in data["pills"]:
            if hit(a, p):
                issues.append(f"text on pill: {a['s']!r}")
        for ln in data["lines"]:
            seg = {"x": min(ln["x1"], ln["x2"]) - 1, "y": min(ln["y1"], ln["y2"]) - 1,
                   "w": abs(ln["x2"] - ln["x1"]) + 2, "h": abs(ln["y2"] - ln["y1"]) + 2}
            if hit(a, seg, 0.5):
                issues.append(f"text on {ln['cls']} line: {a['s']!r}")
    return issues


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--svg", action="store_true", help="also write the SVG next to each PNG")
    args = ap.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    failed = False
    with sync_playwright() as p:
        browser = p.chromium.launch()
        page = browser.new_page(viewport={"width": W, "height": 1200}, device_scale_factor=2)
        page.set_content("<html><body style='margin:0'></body></html>")
        cache = {}

        def measure(s, size, weight=400, mono=False):
            key = (s, size, weight, mono)
            if key not in cache:
                font = f"{weight} {size}px {MONO if mono else SANS}"
                cache[key] = page.evaluate(
                    "([f, s]) => { const c = document.createElement('canvas').getContext('2d');"
                    " c.font = f; return c.measureText(s).width; }", [font, s])
            return cache[key]

        for lang, name in (("en", "family-tree"), ("zh", "family-tree.zh-CN")):
            svg, H = draw(lang, measure)
            page.set_viewport_size({"width": W, "height": H})
            page.set_content(f"<html><body style='margin:0;background:transparent'>{svg}</body></html>")
            page.evaluate("document.fonts.ready")
            issues = qa(page.evaluate(QA_JS), H)
            page.locator("svg").screenshot(path=str(OUT / f"{name}.png"), omit_background=True)
            if args.svg:
                (OUT / f"{name}.svg").write_text(svg, encoding="utf-8")
            print(f"{name}.png  {W}x{H} (2x)  " + ("OK" if not issues else f"{len(issues)} issue(s)"))
            for s in issues:
                print("   ", s)
            failed |= bool(issues)
        browser.close()
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
