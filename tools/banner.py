#!/usr/bin/env python3
"""Write the README banners assets/banner.svg (English) and assets/banner.zh-CN.svg (Chinese).

Edit TEXT below to change the wording, then run: python3 tools/banner.py
"""
import html
import os

W, H = 1280, 400
SANS = "Inter, 'Segoe UI', 'Helvetica Neue', Arial, sans-serif"
CJK = ("Inter, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', 'Noto Sans SC', 'Noto Sans CJK SC', "
       "'Source Han Sans SC', sans-serif")
MONO = "'JetBrains Mono', 'SFMono-Regular', Menlo, Consolas, monospace"

# title before the gradient part, gradient part, gradient x-range, subtitle lines, font, size, footer, letter-spacing
TEXT = {
    "en": ("Frontier-lab ", "LaTeX", (460, 680),
           ["LaTeX templates in the styles of DeepMind, Meta, Qwen, ERNIE and Kimi",
            "reports, ready for Overleaf. Plus the family tree behind them,",
            "traced through the LaTeX sources on arXiv."], SANS, 18, "TEMPLATES · VARIANTS · FAMILY TREE", 3),
    "zh": ("大厂同款", "论文模板", (335, 615),
           ["DeepMind、Meta、Qwen、ERNIE、Kimi 五种技术报告样式的 LaTeX 模板，",
            "一键导入 Overleaf；另附一份从 arXiv 源码查出来的模板族谱。"], CJK, 19, "模板 · 变体 · 族谱", 4),
}

PAPER, INK, GREY, LIGHT = "#F8F6F0", "#26241F", "#8F897C", "#C9C3B6"


def bars(items):
    return "".join(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{min(h / 2, 2):g}" fill="{c}"/>'
                   for x, y, w, h, c in items)


def text_lines(x, y0, step, widths, h, color):
    return [(x, y0 + i * step, w, h, color) for i, w in enumerate(widths)]


def page_deepmind(w, h):
    # logo left, date right, big left-aligned title, bold abstract, "Figure 1 |" caption
    items = [(16, 16, 40, 9, "#3F6A94"), (w - 50, 18, 34, 4, GREY),
             (16, 40, 134, 10, INK), (16, 55, 96, 10, INK), (16, 74, 76, 4, GREY)]
    items += text_lines(16, 88, 9, [156, 156, 150, 156, 142, 98], 4.2, "#4A463E")
    chart = [(30 + i * 30, 196 - hh, 18, hh, "#3F6A94") for i, hh in enumerate((18, 30, 24, 38, 30))]
    items += [(16, 212, 30, 4.5, INK), (49, 210.5, 1.6, 8, INK), (55, 212, 101, 4, GREY), (16, 221, 122, 4, GREY),
              (16, 238, 62, 3, LIGHT)]
    return (f'<rect x="16" y="150" width="{w - 32}" height="52" rx="3" fill="#E3EBF4"/>' + bars(chart)
            + bars(items))


def page_meta(w, h):
    # everything in a rounded grey box, Date / Correspondence rows, logo bottom right of the box
    items = [(24, 28, 112, 9, "#1C2B33"), (24, 42, 80, 9, "#1C2B33"), (24, 58, 90, 4, "#8A96A3")]
    items += text_lines(24, 70, 8, [128, 128, 120, 92], 3.6, "#6B7785")
    items += [(24, 107, 18, 4, "#1C2B33"), (46, 107, 46, 4, "#8A96A3"),
              (24, 116, 34, 4, "#1C2B33"), (62, 116, 52, 4, "#8A96A3"), (132, 120, 20, 8, "#7A5690"),
              (12, 154, 62, 6, "#1C2B33")]
    items += text_lines(12, 168, 8, [152, 152, 146, 152, 120, 152, 88], 3.4, "#A3ACB6")
    return f'<rect x="12" y="12" width="{w - 24}" height="128" rx="9" fill="#EDF0F4"/>' + bars(items)


def page_qwen(w, h):
    # logo left and grey date right over a rule, centred title and team, icon links, centred Abstract
    items = [(14, 14, 24, 10, "#4F6238"), (w - 44, 17, 30, 4, GREY), (14, 30, w - 28, 1, GREY),
             (28, 44, 120, 9, INK), (48, 58, 80, 9, INK), (44, 74, 88, 4, GREY),
             (60, 84.5, 5, 5, "#4F6238"), (68, 85, 44, 3.6, GREY), (60, 93.5, 5, 5, "#4F6238"), (68, 94, 52, 3.6, GREY),
             (70, 108, 36, 5, INK)]
    items += text_lines(26, 120, 8, [124, 124, 124, 124, 88], 3.6, "#6B6559")
    items += [(14, 170, 72, 6, INK)]
    items += text_lines(14, 184, 8, [148, 148, 140, 148, 104], 3.4, "#A9A397")
    return bars(items)


def page(cx, cy, w, h, angle, body):
    return (f'<g transform="translate({cx - w / 2:g} {cy - h / 2:g}) rotate({angle} {w / 2:g} {h / 2:g})" '
            f'filter="url(#shadow)"><rect width="{w}" height="{h}" rx="4" fill="{PAPER}"/>{body(w, h)}</g>')


def build(lang):
    head, grad, (gx1, gx2), lines, font, size, foot, foot_ls = TEXT[lang]
    title_font = SANS if lang == "en" else CJK
    tag_x, tag_y = 828, 349
    caret = tag_x + 93.6            # after "%%======== P" in a 13px monospace font
    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" role="img" '
        f'aria-label="Awesome Paper Template. {html.escape(" ".join(lines))}">',
        "<title>Awesome Paper Template</title>",
        "<defs>",
        '<linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#060a16"/>'
        '<stop offset="0.55" stop-color="#0c1530"/><stop offset="1" stop-color="#080d1f"/></linearGradient>',
        '<radialGradient id="glow" cx="0.77" cy="0.5" r="0.42"><stop offset="0" stop-color="#4f7cff" '
        'stop-opacity="0.30"/><stop offset="1" stop-color="#4f7cff" stop-opacity="0"/></radialGradient>',
        f'<linearGradient id="title" gradientUnits="userSpaceOnUse" x1="{gx1}" y1="0" x2="{gx2}" y2="0">'
        '<stop offset="0" stop-color="#67e8f9"/><stop offset="1" stop-color="#c4b5fd"/></linearGradient>',
        '<linearGradient id="rule" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#67e8f9"/>'
        '<stop offset="1" stop-color="#c4b5fd"/></linearGradient>',
        '<pattern id="dots" width="26" height="26" patternUnits="userSpaceOnUse"><circle cx="1.5" cy="1.5" r="1.1" '
        'fill="#ffffff" fill-opacity="0.07"/></pattern>',
        '<filter id="shadow" x="-30%" y="-30%" width="160%" height="160%"><feDropShadow dx="0" dy="12" '
        'stdDeviation="14" flood-color="#000000" flood-opacity="0.55"/></filter>',
        "</defs>",
        "<style>.fix{animation:blink 2.4s steps(1) infinite}@keyframes blink{0%{opacity:1}50%{opacity:0}}"
        "@media (prefers-reduced-motion:reduce){.fix{animation:none}}</style>",
        f'<rect width="{W}" height="{H}" fill="url(#bg)"/>',
        f'<rect width="{W}" height="{H}" fill="url(#dots)"/>',
        f'<rect width="{W}" height="{H}" fill="url(#glow)"/>',
        # motif: three report first pages and the line every DeepMind-derived class file carries
        page(866, 196, 176, 236, -11, page_meta),
        page(1116, 200, 176, 236, 10, page_qwen),
        page(990, 184, 188, 252, -2, page_deepmind),
        f'<rect x="{tag_x - 18}" y="{tag_y - 33}" width="420" height="50" rx="10" fill="#0f1830" fill-opacity="0.94" '
        'stroke="#3b4a6e" stroke-width="1"/>',
        f'<text x="{tag_x}" y="{tag_y}" font-family="{MONO}" font-size="13" fill="#6f7fa3" xml:space="preserve">'
        '%%======== <tspan fill="#fb7185" font-weight="700">Pckage</tspan> options and base class ========</text>',
        f'<path d="M{caret - 4:g},{tag_y + 8} L{caret:g},{tag_y + 2} L{caret + 4:g},{tag_y + 8}" fill="none" '
        'stroke="#fb7185" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="fix"/>',
        f'<text x="{caret:g}" y="{tag_y - 16}" font-family="{MONO}" font-size="12" font-weight="700" fill="#fb7185" '
        'text-anchor="middle" class="fix">a</text>',
        # text block
        f'<text x="88" y="104" font-family="{SANS}" font-size="14" font-weight="600" letter-spacing="4.5" '
        'fill="#7aa2ff">AWESOME PAPER TEMPLATE</text>',
        f'<text x="86" y="184" font-family="{title_font}" font-size="66" font-weight="700" letter-spacing="-1.2" '
        f'fill="#f4f6ff">{html.escape(head)}<tspan fill="url(#title)">{html.escape(grad)}</tspan></text>',
        *[f'<text x="88" y="{244 + 29 * i}" font-family="{font}" font-size="{size}" fill="#b9c5dd">'
          f'{html.escape(line)}</text>' for i, line in enumerate(lines)],
        f'<rect x="88" y="{268 + 29 * len(lines)}" width="44" height="2" fill="url(#rule)"/>',
        f'<text x="146" y="{274 + 29 * len(lines)}" font-family="{font}" font-size="12" letter-spacing="{foot_ls}" '
        f'fill="#6f7fa3">{html.escape(foot)}</text>',
        "</svg>",
    ]
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    for lang, name in (("en", "banner.svg"), ("zh", "banner.zh-CN.svg")):
        with open(os.path.join(root, "assets", name), "w", encoding="utf-8") as f:
            f.write(build(lang))
        print("wrote assets/" + name)
