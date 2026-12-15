# arxiv-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/arxiv-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/arxiv-style--longcat.png" alt="variant-longcat.tex, first page" width="200"><br><sub><code>variant-longcat.tex</code></sub></td>
</tr>
</table>

George Kour's [arxiv-style](https://github.com/kourgeorge/arxiv-style) (MIT), set up as a technical
report the way Kimi does it. `arxiv.sty` is the unmodified upstream file.

George Kour 的开源模板 arxiv-style（MIT），按 Kimi 的做法改成技术报告。`arxiv.sty` 是上游原文件，没有改动。

| File | Look |
|---|---|
| `main.tex` | Kimi: thick rules around the title, `Technical Report of ...` under it, small logo before the title, blue links |
| `variant-longcat.tex` | Meituan LongCat: the title rules replaced by a logo and a thin rule |

The three lines that turn the preprint style into a report / 把预印本样式改成报告的三行：

```latex
\renewcommand{\headeright}{Technical Report}
\renewcommand{\undertitle}{Technical Report of Your Model}
\renewcommand{\shorttitle}{Your Model}
```

Build / 编译: `latexmk -pdf main.tex` (pdfLaTeX + BibTeX).
