# meta-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/meta-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/meta-style--llama3.png" alt="variant-llama3.tex, first page" width="200"><br><sub><code>variant-llama3.tex</code></sub></td>
<td align="center"><img src="../../gallery/meta-style--seed.png" alt="variant-seed.tex, first page" width="200"><br><sub><code>variant-seed.tex</code></sub></td>
</tr>
</table>

`metastyle.cls`: the layout of Meta FAIR / MSL reports (Llama), based on Meta's MIT-licensed
`fairmeta.cls` (facebookresearch/metapaired). Meta's logo and its Optimistic font are not included;
Inter is used for the sans parts. Licence: MIT.

Meta FAIR / MSL 报告（Llama）的版式，基于 Meta 以 MIT 许可公开的 `fairmeta.cls`。不含 Meta 的 logo 和
Optimistic 字体，无衬线部分用开源的 Inter。许可：MIT。

| File | Look |
|---|---|
| `main.tex` | Meta: everything in a rounded grey box, logo bottom right (most Meta papers since mid-2024), `Date:` / `Correspondence:` rows |
| `variant-llama3.tex` | Llama 3: `logotopleft`, logo above the title |
| `variant-seed.tex` | ByteDance Seed 2025: `outline`, title between two rules, abstract in an outlined box |

Class options / 类选项: `logotopleft`, `outline`, `serifbold`, `twocolumn`.
Commands / 命令: `\title`, `\author[1]{...}`, `\affiliation[1]{...}`, `\contribution[*]{...}`,
`\abstract{...}`, `\date{...}`, `\correspondence{...}`, `\metadata[Key]{value}`, `\logo{...}`,
`\beginappendix`. Colours / 颜色: `msaccent`, `msbg`, `msfg`, `msboxbg`.

Build / 编译: `latexmk -pdf main.tex` (pdfLaTeX + BibTeX).
