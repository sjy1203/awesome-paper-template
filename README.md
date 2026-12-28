<p align="center"><img src="assets/banner.svg" alt="Awesome Paper Template: LaTeX templates in the styles of LLM technical reports" width="100%"></p>

<h1 align="center">Awesome Paper Template</h1>

<p align="center">Overleaf-ready LaTeX templates in the styles of LLM lab technical reports, and a family tree, traced through arXiv source files, of which lab adapted whose class file.</p>

<p align="center"><img alt="templates: 5" src="https://img.shields.io/badge/templates-5-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="variants: 8" src="https://img.shields.io/badge/variants-8-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="arXiv sources checked: 50+" src="https://img.shields.io/badge/arXiv%20sources%20checked-50%2B-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="as of: 2026-12-12" src="https://img.shields.io/badge/as%20of-2026--12--12-4f7cff?style=flat-square&labelColor=0b1020"> <a href="#templates"><img alt="Overleaf: one click" src="https://img.shields.io/badge/Overleaf-one%20click-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="#license"><img alt="license: MIT | CC BY-SA 4.0" src="https://img.shields.io/badge/license-MIT%20%7C%20CC%20BY--SA%204.0-8b5cf6?style=flat-square&labelColor=0b1020"></a> <a href="https://github.com/sjy1203/awesome-paper-template/actions/workflows/build.yml"><img alt="build" src="https://github.com/sjy1203/awesome-paper-template/actions/workflows/build.yml/badge.svg"></a></p>

<p align="center"><b>English</b> · <a href="README.zh-CN.md">简体中文</a></p>

<p align="center"><a href="#family-tree">Family tree</a> · <a href="#templates">Templates</a> · <a href="#other-labs">Other labs</a> · <a href="#quick-start">Quick start</a> · <a href="#customise">Customise</a> · <a href="#mix-and-match">Mix and match</a> · <a href="#check-a-paper-yourself">Check a paper</a> · <a href="#before-you-use-a-lab-look">Before you use</a> · <a href="#related-templates">Related</a></p>

## Family tree

<img src="assets/family-tree.png" alt="Family tree of LLM report class files, 2018 to 2026: the DeepMind class, the Meta FAIR class, Qwen's edited COLM style and arxiv-style, with the labs that adapted each" width="100%">

Many LLM reports look alike because they are built from the same few class files. DeepMind's report
class (first version 2018) has carried a misspelled comment, `%%======== Pckage options and base class ========`,
since at least the Gopher paper (2021). The same typo turns up in the class files of DeepSeek, NVIDIA,
MiniMax, Xiaomi, Kuaishou KwaiKAT, StepFun and ByteDance Seed. Google's own 2025 version (`google.cls`)
spells it correctly; the copies still don't.

<sub>One row per lab's class or style file, placed at the arXiv reports whose LaTeX source we checked and dated by the month in the arXiv ID. Evidence for every row and branch (file names, shared lines, arXiv IDs) is in <a href="docs/family-tree.md">docs/family-tree.md</a>; redraw the figure with <code>python3 tools/family_tree.py</code>. Facts as of 2026-12-12.</sub>

## Templates

<table>
<tr>
<td align="center" valign="top" width="20%"><a href="templates/deepmind-style"><img src="gallery/deepmind-style.png" alt="deepmind-style, first page" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/meta-style"><img src="gallery/meta-style.png" alt="meta-style, first page" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/qwen-style"><img src="gallery/qwen-style.png" alt="qwen-style, first page" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/ernie-style"><img src="gallery/ernie-style.png" alt="ernie-style, first page" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/arxiv-style"><img src="gallery/arxiv-style.png" alt="arxiv-style, first page" width="200"></a></td>
</tr>
<tr>
<td align="center" valign="top"><b><a href="templates/deepmind-style">deepmind-style</a></b><br><sub>DeepMind · DeepSeek · NVIDIA</sub><br><sub>CC BY-SA 4.0</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip">zip</a> · <a href="templates/deepmind-style">files</a></sub></td>
<td align="center" valign="top"><b><a href="templates/meta-style">meta-style</a></b><br><sub>Meta · Llama 3 · Seed</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip">zip</a> · <a href="templates/meta-style">files</a></sub></td>
<td align="center" valign="top"><b><a href="templates/qwen-style">qwen-style</a></b><br><sub>Qwen · Tongyi · ERNIE 5.0</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip">zip</a> · <a href="templates/qwen-style">files</a></sub></td>
<td align="center" valign="top"><b><a href="templates/ernie-style">ernie-style</a></b><br><sub>ERNIE personal edition · 2026-12-18 · report · conference</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip">zip</a> · <a href="templates/ernie-style">files</a></sub></td>
<td align="center" valign="top"><b><a href="templates/arxiv-style">arxiv-style</a></b><br><sub>Kimi · LongCat</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip">zip</a> · <a href="templates/arxiv-style">files</a></sub></td>
</tr>
</table>

<sub>Each folder has <code>main.tex</code>, the class or style file and its <code>LICENSE</code>; the first four also share the same <code>content.tex</code> (sample sections) and <code>references.bib</code>. <code>ernie-style</code> is a full class with two document types (report, conference), example documents (<code>report.tex</code> with a benchmark chart on the cover, <code>main.tex</code>), a style manual (<code>manual.tex</code>), <code>ernie-kit.sty</code> (colours, table marks, plot styles, contributor lists) and a matplotlib style. All previews are in <a href="gallery">gallery/</a>.</sub>

### Variants

| Preview | Variant | How it differs |
|:---:|---|---|
| <img src="gallery/deepmind-style--deepseek.png" alt="DeepSeek, first page" width="84"> | **DeepSeek**<br><sub>in deepmind-style</sub> | `variant-deepseek.tex`: options `palatino, centertitle, abstractheading`; no date |
| <img src="gallery/deepmind-style--nvidia.png" alt="NVIDIA, first page" width="84"> | **NVIDIA**<br><sub>in deepmind-style</sub> | `variant-nvidia.tex`: options `lmodern, plainabstract`, `\titlecolor{OliveGreen}` |
| <img src="gallery/meta-style--llama3.png" alt="Llama 3, first page" width="84"> | **Llama 3**<br><sub>in meta-style</sub> | `variant-llama3.tex`: option `logotopleft` (logo above the title) |
| <img src="gallery/meta-style--seed.png" alt="ByteDance Seed (2025), first page" width="84"> | **ByteDance Seed (2025)**<br><sub>in meta-style</sub> | `variant-seed.tex`: option `outline`: title between two rules, abstract in an outlined box |
| <img src="gallery/qwen-style--tongyi.png" alt="Tongyi, first page" width="84"> | **Tongyi**<br><sub>in qwen-style</sub> | `variant-tongyi.tex`: option `abstractbox` |
| <img src="gallery/qwen-style--ernie.png" alt="ERNIE 5.0, first page" width="84"> | **ERNIE 5.0**<br><sub>in qwen-style</sub> | `variant-ernie.tex`: option `titlepanel`: a red and blue band over one pale rounded panel that holds the logo, title, team, abstract and date; the report starts on page 2 |
| <img src="gallery/ernie-style--report.png" alt="ERNIE technical report, first page" width="84"> | **ERNIE technical report**<br><sub>in ernie-style</sub> | `report.tex`: the `report` type: standalone cover with the ERNIE symbol, optional benchmark comparison under the abstract, contents page and back-references (the research-paper example is `main.tex`) |
| <img src="gallery/arxiv-style--longcat.png" alt="Meituan LongCat, first page" width="84"> | **Meituan LongCat**<br><sub>in arxiv-style</sub> | `variant-longcat.tex`: thick title rules replaced by a logo and a thin rule |

### Other labs

Every other lab in the family tree, and where to start for its look. Their own class files are in the
arXiv sources of the reports listed in [docs/family-tree.md](docs/family-tree.md) (`https://arxiv.org/src/<id>`;
ERNIE 5.0's `colm2024_conference.sty`, for example, is in `arxiv.org/src/2602.04705`). Most of those files carry no
licence, so read them for reference and build on the clean versions here.

| Lab | Start from | Then change |
|---|---|---|
| MiniMax | `deepmind-style`<br>`main.tex` | options `logo, copyright`; `\organization{...}` prints the "© 2026 ... All rights reserved" line |
| Xiaomi MiMo | `deepmind-style`<br>`main.tex` | option `logo`; `\captionsetup{labelfont=bf, labelsep=space}` for a bold `Figure 1` with no separator |
| Kuaishou KwaiKAT | `deepmind-style`<br>`variant-deepseek.tex` | option `logo` |
| StepFun | `deepmind-style`<br>`variant-deepseek.tex` | option `logo`; `\captionsetup{labelsep=colon}` for `Figure 1:` |
| Ant Group Ling | `meta-style`<br>`main.tex` | `\definecolor{msbg}{HTML}{E6F6FF}`; the model name in `\textcolor{msaccent}{...}`; `Date`, `Code` and `Model` rows with `\metadata[...]{...}` |
| Ai2 (OLMo, Tülu) | `meta-style`<br>`variant-seed.tex` | `\definecolor{msboxbg}{HTML}{FAF2E9}` for the cream abstract box; Ai2 has no rules around the title and uses Manrope |
| Hugging Face (SmolVLM, FineVision) | `meta-style`<br>`variant-seed.tex` | as for Ai2, with `\definecolor{msboxbg}{HTML}{FFFFB7}` |
| Tsinghua College of AI, NJU PRLab | `meta-style`<br>`variant-seed.tex` | both use ByteDance Seed's class |
| Tencent Hunyuan | `qwen-style`<br>`main.tex` | your logo in `\logo{...}` |
| Kuaishou Keye | `qwen-style`<br>`main.tex` | your logo; a spelled-out date, `\reportdate{June 10, 2026}` |
| rednote dots.llm1 | `qwen-style`<br>`main.tex` | your logo; the model name in bold monospace, `\title{\texttt{\textbf{dots.llm1}} Technical Report}` |
| Microsoft AI Frontiers | `qwen-style`<br>`variant-tongyi.tex` | a pale-blue box, `\colorlet{qsboxbg}{blue!6}` and `\colorlet{qsaccent}{blue!40}`; US Letter, `\geometry{letterpaper}` |
| Baidu ERNIE 5.0 | `qwen-style`<br>`variant-ernie.tex` | the ERNIE 5.0 report cover look: your logo and colours (`qspanel`, `qsbandleft`, `qsbandright`); the full personal edition is `ernie-style` |
| Huawei Pangu (2025) | `arxiv-style`<br>`main.tex` | `\renewcommand{\headeright}{Technical Report}`, your logo in `\lhead{...}` and `\thispagestyle{fancy}` after `\maketitle`; no title bars: `\renewcommand\@toptitlebar{}` and `\renewcommand\@bottomtitlebar{}` inside `\makeatletter` |
| Zhipu GLM, Mistral, Tencent Hunyuan (2024), 01.AI | the official NeurIPS style with `[preprint]` | not in this repository; Mistral adds a banner image under the title |
| Hugging Face SmolLM2 | the official ICML style | ICML 2026 has a `preprint` option; SmolLM2 added its own `arxiv` option to the 2025 kit |
| Anthropic (arXiv papers) | the official ICLR style | ICLR has no preprint option, so remove the venue header; links in `#B86046` |
| Baichuan | [ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper) (LPPL 1.3c) | orange accent colour |
| Cohere, OpenAI, Apple, Anthropic system cards | none | Cohere's `cohere.cls` comes without a licence (its 2025 version bundles brand fonts); OpenAI, Apple and Anthropic do not use a brand LaTeX class |

## What this repository adds

- Five layouts that LLM labs use on arXiv and eight variants, rebuilt as clean class files: no company logo, no brand font.
- Every file names its source and licence; [NOTICE.md](NOTICE.md) collects the attributions.
- pdfLaTeX with fonts that ship with TeX Live, so one source compiles on Overleaf, on your machine and on arXiv.
- In the first four templates the text lives in `content.tex`. Switching to another look changes only the preamble, and the parts can be mixed.
- The family tree is built from the class files themselves, with the shared lines and arXiv IDs behind every branch.
- `tools/whose_template.py` fingerprints any arXiv paper; CI compiles every template and variant and attaches the zips to each release.

## Quick start

**Overleaf, one click.** Use an *Open in Overleaf* button above. Overleaf imports the zip from the latest
GitHub release and compiles it with pdfLaTeX. To try a variant, open the project menu and set *Main
document* to `variant-*.tex`.

**Overleaf, manual.** Download `<template>.zip` from [Releases](https://github.com/sjy1203/awesome-paper-template/releases)
(or zip a folder yourself), then *New Project → Upload Project*.

**Locally.**

```bash
cd templates/deepmind-style
latexmk -pdf main.tex
```

TeX Live 2023 or newer. Every template uses pdfLaTeX and fonts that ship with TeX Live, so the same
source compiles on arXiv. arXiv does not run BibTeX: upload the generated `main.bbl` with your sources.
`python3 tools/build.py` compiles every template and variant, checks the logs for errors, undefined
references, missing fonts and overfull boxes, writes the previews and packs `dist/*.zip`.

## Customise

| What | deepmind-style | meta-style | qwen-style | arxiv-style |
|---|---|---|---|---|
| Logo | `\logofile{...}`, option `logo` | `\logo{...}` | `\logo{...}` | in `\title{...}` |
| Organisation | `\organization`, `\orgaddress` | `\affiliation[1]` | `\team`, `\affiliation` | `\author{...}` |
| Date | `\renewcommand{\today}{...}` | `\date{...}` | `\reportdate{...}` | `\date{...}` |
| Colours | `\titlecolor{...}` | `msaccent`, `msbg`, `msfg`, `msboxbg` | `qsaccent`, `qsboxbg`, `qspanel`, `qsbandleft`, `qsbandright` | `\definecolor` |
| Links, contacts | `\correspondingauthor`, `\paperurl` | `\correspondence`, `\metadata[Code]` | `\addlink` | in the abstract |

The README in each template folder gives the full commands and options; qwen-style also has the
link colours `qslink` and `qsgray`.

`ernie-style` (personal edition, 2026-12-18) is a class of its own with two document types, `report` and `conference`
(see its [README](templates/ernie-style/README.md)):

| What | ernie-style |
|---|---|
| Logo | `logos/ernie.pdf` or `.png`; a YOUR LOGO box is shown when neither is present |
| Organisation | `\ERNIEaffiliation{...}` in `authors.tex` |
| Date | `\ERNIEsetup{date={December 2026}}` |
| Colours | `Deep`, `Accent`, `Azure`, `Vermilion`, `Cobalt` (in `ernie-kit.sty`) |
| Metadata rows | `\ERNIEauthor[lead=..., corresponding=...]{Name}{1}`, `\ERNIEsetup{project-url=..., code-url=...}` |
| Report cover | `\ERNIEsetup{date={4 February 2026}, version={v1}, report-logo=auto}`; `\ERNIEcoverbenchmarks{Model}{\ERNIEbenchmark{Task}{score}{peers}}{note}` adds the benchmark chart under the abstract |
| Title panel motif | a faint geometric motif in the lower right of the abstract panel, the same on report covers and paper first pages; `\ERNIEsetup{motif=false}` keeps the plain blue panel |
| Body, contents, captions | Pagella 10.3 pt by default (`times` for Times); three-level serif contents page (`\setcounter{tocdepth}{2}` for two levels); `\ERNIEcaption{lead}{detail}` bolds the first sentence of a caption, and the lists of figures and tables list only that |
| Keep a paper in sync | `python3 tools/sync_paper.py ../paper --check` lists differences in `ernie.cls` and `ernie-kit.sty`; `--apply` copies them over and leaves the text, figures and logos alone |
| Partner logos for arXiv | `\ERNIEsetup{partner-logos={\includegraphics[...]{logos/partner-a.png}\hspace{13pt}\includegraphics[...]{logos/partner-b.png}}}` writes the graphics into the manuscript, so the arXiv scanner keeps them; `partner-logo` still takes a single file name |

Write the date yourself. Templates that print `\today` show the day the PDF was compiled, and arXiv
recompiles: one report on arXiv shows a September date on a paper submitted in July.

## Mix and match

The looks are built from a few parts, and labs combine them:

| Part | Where it comes from | How to get it in any template |
|---|---|---|
| `Figure 1 \| caption` | DeepMind class | `\DeclareCaptionLabelSeparator{pipe}{ $\vert$ }` and `\captionsetup{labelsep=pipe}` |
| Bold `Figure 1` with no separator | Meta class | `\captionsetup{labelfont={sf,bf}, labelsep=space}` |
| Rounded title box | Meta class (`\mymaketitle` with `tcolorbox`) | copy `\ms@filledbox` from `metastyle.cls` |
| Logo left + ISO date right + grey rule | DeepMind class; also Qwen's header | `fancyhdr` first-page style, see `qwenstyle.cls` |
| `Date:` / `Correspondence:` rows | Meta class (`\metadata`) | the `\addtolist` macros in `metastyle.cls` |

Real examples of mixing: ByteDance Seed's class takes Meta's macros and keeps DeepMind's first line;
Xiaomi's class is DeepSeek's copy of the DeepMind class with Meta's bold caption label; Baidu ERNIE 5.0
puts a Meta-style title panel on top of Qwen's COLM file. See [docs/family-tree.md](docs/family-tree.md).

## Check a paper yourself

```bash
python3 tools/whose_template.py 2506.13585
#   [DeepMind] DeepMind banner typo 'Pckage options and base class'  <- minimax.cls
```

The script downloads the arXiv source, lists the style files with their first comment lines and reports
the fingerprints used in the family tree. To read a lab's original class file yourself, see
[docs/get-originals.md](docs/get-originals.md).

Also seen in the sources: official conference styles (Zhipu GLM and Mistral on NeurIPS, Hugging Face
SmolLM2 on ICML, Anthropic's arXiv papers on ICLR), and no brand class file of their own at OpenAI,
Anthropic (system cards) and Apple.

## Before you use a lab look

- **Submissions:** conferences require their own style file and anonymity (NeurIPS: "This is the only
  template we will accept"). Use these templates for arXiv preprints and technical reports.
- **Logos:** only your own institution's, following its brand rules. A CC or MIT licence on a class
  file does not cover the company's trademarks.
- **Fonts:** Meta's Optimistic and ByteDance's ByteSans are shipped inside some arXiv sources with
  "All rights reserved" notices. These templates use open fonts (XCharter, Palatino clones, Latin
  Modern, Inter).
- **Leftovers:** delete other labs' names, addresses and copyright lines, and template defaults such
  as `A Preprint`, `arXiv Template` or `DOI:000000/11111`.

Details and sources: [docs/rules.md](docs/rules.md).

## Related templates

Other open templates for the same kind of report. Read each licence before reusing one.

- [kourgeorge/arxiv-style](https://github.com/kourgeorge/arxiv-style): the NeurIPS-derived preprint style behind the Kimi, Meituan LongCat and Huawei Pangu reports (MIT).
- [facebookresearch/metapaired](https://github.com/facebookresearch/metapaired): Meta's MIT copy of `fairmeta.cls`, without the Optimistic font.
- [ElegantLaTeX/ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper): the template of the Baichuan-M3 report (LPPL 1.3c).
- [SOMEAIDI/preprint-clean-elegant-technical-report-template](https://github.com/SOMEAIDI/preprint-clean-elegant-technical-report-template): a DeepMind-style report with the logos removed (CC BY-SA 4.0).
- [wanghao9610/arXivTeX](https://github.com/wanghao9610/arXivTeX): a Meta-style title panel, with an Overleaf link (MIT).
- [ShenzheZhu/industry-tech-report-template](https://github.com/ShenzheZhu/industry-tech-report-template): derived from ByteDance Seed's class; the README says MIT, but the repository has no licence file.
- [The-FinAI/arxiv-template](https://github.com/The-FinAI/arxiv-template): a generic lab-style header (MIT, logo excluded).

## Contributing

Corrections and new labs are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Citation

If this repository helps your work, please cite it. GitHub can also export the reference from [CITATION.cff](CITATION.cff).

```bibtex
@misc{awesome-paper-template,
  title        = {Awesome Paper Template: LaTeX Templates and a Family Tree of LLM Technical Reports},
  author       = {Shang, Junyuan},
  year         = {2026},
  howpublished = {\url{https://github.com/sjy1203/awesome-paper-template}}
}
```

## License

| Path | License | Source |
|---|---|---|
| `templates/deepmind-style/` | CC BY-SA 4.0 | adapted from DeepMind's `googledeepmind.cls`; derivatives keep the attribution and the same licence |
| `templates/meta-style/` | MIT | based on Meta's `fairmeta.cls`, Copyright Meta Platforms, Inc. and affiliates |
| `templates/arxiv-style/` | MIT | George Kour's arxiv-style, Copyright 2020 George Kour |
| `templates/ernie-style/` | MIT | written for this repository (the ERNIE template) |
| `templates/qwen-style/`, `tools/`, `.github/` | MIT | written for this repository |
| `docs/`, `assets/`, `gallery/`, the READMEs | CC BY 4.0 | written for this repository |

Each template folder carries its own `LICENSE`, and [NOTICE.md](NOTICE.md) lists the attributions. This
project is not affiliated with any company named here: the names only describe where a layout comes
from, and no logos or brand fonts are included.
