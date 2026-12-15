# deepmind-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-CC%20BY--SA%204.0-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/deepmind-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/deepmind-style--deepseek.png" alt="variant-deepseek.tex, first page" width="200"><br><sub><code>variant-deepseek.tex</code></sub></td>
<td align="center"><img src="../../gallery/deepmind-style--nvidia.png" alt="variant-nvidia.tex, first page" width="200"><br><sub><code>variant-nvidia.tex</code></sub></td>
</tr>
</table>

`dmstyle.cls`: the layout of Google DeepMind's reports (Gemma, Gemini), adapted from DeepMind's
`googledeepmind.cls` v0.4 with the logo and brand text removed. Licence: CC BY-SA 4.0.

DeepMind 报告（Gemma、Gemini）的版式，改自 DeepMind 的 `googledeepmind.cls` v0.4，去掉了 logo 和品牌文字。许可：CC BY-SA 4.0。

| File | Look |
|---|---|
| `main.tex` | DeepMind: logo left, ISO date right, big left-aligned Charter title, bold abstract, `Figure 1 \|` captions, copyright line |
| `variant-deepseek.tex` | DeepSeek: `palatino, centertitle, abstractheading`, no date |
| `variant-nvidia.tex` | NVIDIA: `lmodern, plainabstract`, `\titlecolor{OliveGreen}` |

Class options / 类选项: `logo`, `twocolumn`, `copyright`, `address`, `internal`, `nonumbering`,
`palatino` or `lmodern`, `centertitle`, `abstractheading`, `plainabstract`.
Commands / 命令: `\organization`, `\orgaddress`, `\logofile`, `\logowidth`, `\titlecolor`,
`\correspondingauthor`, `\paperurl`, `\reportnumber`, `\keywords`, `\renewcommand{\today}{YYYY-MM-DD}`.

Build / 编译: `latexmk -pdf main.tex` (pdfLaTeX + BibTeX).
