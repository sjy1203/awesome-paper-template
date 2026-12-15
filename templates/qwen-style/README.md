# qwen-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/qwen-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/qwen-style--tongyi.png" alt="variant-tongyi.tex, first page" width="200"><br><sub><code>variant-tongyi.tex</code></sub></td>
<td align="center"><img src="../../gallery/qwen-style--ernie.png" alt="variant-ernie.tex, first page" width="200"><br><sub><code>variant-ernie.tex</code></sub></td>
</tr>
</table>

`qwenstyle.cls`: the layout of Qwen's technical reports (built on a modified COLM 2024 style),
written from scratch for this repository. Licence: MIT.

Qwen 技术报告的版式（Qwen 的报告基于改过的 COLM 2024 样式），本仓库从零写的。许可：MIT。

| File | Look |
|---|---|
| `main.tex` | Qwen: A4, Palatino, logo left and grey ISO date right over a grey rule, centred title and team, icon links, centred `Abstract` |
| `variant-tongyi.tex` | Tongyi: `abstractbox`, abstract in an outlined box with a coloured label |
| `variant-ernie.tex` | ERNIE 5.0: `titlepanel`, a two-colour band over one pale rounded panel with the logo, title, team, abstract and date; the report starts on page 2 |

Class options / 类选项: `abstractbox`, `titlepanel`.
Commands / 命令: `\logo{...}`, `\team{...}`, `\affiliation{...}`, `\reportdate{YYYY-MM-DD}`,
`\addlink{\faGithub}{GitHub}{url}` (icons from `fontawesome5`). Colours / 颜色: `qsaccent`, `qslink`, `qsgray`, `qsboxbg` (fill of the abstractbox box), `qspanel`, `qsbandleft`, `qsbandright` (titlepanel).

Build / 编译: `latexmk -pdf main.tex` (pdfLaTeX + BibTeX).
