<p align="center"><img src="assets/banner.zh-CN.svg" alt="Awesome Paper Template：大模型技术报告风格的 LaTeX 模板" width="100%"></p>

<h1 align="center">Awesome Paper Template</h1>

<p align="center">大模型技术报告风格的 LaTeX 模板，可以一键导入 Overleaf；另附一份从 arXiv 源码里查出来的模板族谱：哪家的模板是照着哪家的类文件改的。</p>

<p align="center"><img alt="模板: 5" src="https://img.shields.io/badge/%E6%A8%A1%E6%9D%BF-5-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="变体: 8" src="https://img.shields.io/badge/%E5%8F%98%E4%BD%93-8-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="查过的 arXiv 源码: 50+" src="https://img.shields.io/badge/%E6%9F%A5%E8%BF%87%E7%9A%84%20arXiv%20%E6%BA%90%E7%A0%81-50%2B-4f7cff?style=flat-square&labelColor=0b1020"> <img alt="信息截至: 2026-12-12" src="https://img.shields.io/badge/%E4%BF%A1%E6%81%AF%E6%88%AA%E8%87%B3-2026--12--12-4f7cff?style=flat-square&labelColor=0b1020"> <a href="#模板一览"><img alt="Overleaf: 一键导入" src="https://img.shields.io/badge/Overleaf-%E4%B8%80%E9%94%AE%E5%AF%BC%E5%85%A5-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="#许可证"><img alt="许可: MIT | CC BY-SA 4.0" src="https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF-MIT%20%7C%20CC%20BY--SA%204.0-8b5cf6?style=flat-square&labelColor=0b1020"></a> <a href="https://github.com/sjy1203/awesome-paper-template/actions/workflows/build.yml"><img alt="build" src="https://github.com/sjy1203/awesome-paper-template/actions/workflows/build.yml/badge.svg"></a></p>

<p align="center"><b>简体中文</b> · <a href="README.md">English</a></p>

<p align="center"><a href="#模板族谱">族谱</a> · <a href="#模板一览">模板</a> · <a href="#其他各家">其他各家</a> · <a href="#快速开始">快速开始</a> · <a href="#怎么改成自己的">改成自己的</a> · <a href="#零件拼装">零件拼装</a> · <a href="#自己查一篇论文">自己查一篇</a> · <a href="#用大厂样式之前">使用须知</a> · <a href="#相关模板">相关模板</a></p>

## 模板族谱

<img src="assets/family-tree.zh-CN.png" alt="大模型技术报告模板族谱（2018–2026）：DeepMind 类文件、Meta FAIR 类文件、Qwen 改的 COLM 样式、arxiv-style，以及照着它们改的各家" width="100%">

很多大模型技术报告长得像，是因为它们用的是同几个类文件。DeepMind 的报告类文件（2018 年出第一版）里有一行拼错的注释
`%%======== Pckage options and base class ========`，最晚在 2021 年的 Gopher 源码里就有了。这个错字也出现在
DeepSeek、NVIDIA、MiniMax、小米、快手 KwaiKAT、阶跃和字节 Seed 的类文件里。Google 自己 2025 年的新版（`google.cls`）
已经改对，各家的副本还留着。

<sub>每行是一家机构的类文件或样式文件，标在查过 LaTeX 源码的 arXiv 报告上，时间取 arXiv 编号里的年月。每一行、每条分支的证据（文件名、相同的代码行、arXiv 编号）见 <a href="docs/family-tree.zh-CN.md">docs/family-tree.zh-CN.md</a>；运行 <code>python3 tools/family_tree.py</code> 可以重画这张图。信息截至 2026-12-12。</sub>

## 模板一览

<table>
<tr>
<td align="center" valign="top" width="20%"><a href="templates/deepmind-style"><img src="gallery/deepmind-style.png" alt="deepmind-style, 首页" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/meta-style"><img src="gallery/meta-style.png" alt="meta-style, 首页" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/qwen-style"><img src="gallery/qwen-style.png" alt="qwen-style, 首页" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/ernie-style"><img src="gallery/ernie-style.png" alt="ernie-style, 首页" width="200"></a></td>
<td align="center" valign="top" width="20%"><a href="templates/arxiv-style"><img src="gallery/arxiv-style.png" alt="arxiv-style, 首页" width="200"></a></td>
</tr>
<tr>
<td align="center" valign="top"><b><a href="templates/deepmind-style">deepmind-style</a></b><br><sub>DeepMind · DeepSeek · NVIDIA</sub><br><sub>CC BY-SA 4.0</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip&engine=pdflatex"><img alt="在 Overleaf 打开" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/deepmind-style.zip">zip</a> · <a href="templates/deepmind-style">文件</a></sub></td>
<td align="center" valign="top"><b><a href="templates/meta-style">meta-style</a></b><br><sub>Meta · Llama 3 · 字节 Seed</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip&engine=pdflatex"><img alt="在 Overleaf 打开" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/meta-style.zip">zip</a> · <a href="templates/meta-style">文件</a></sub></td>
<td align="center" valign="top"><b><a href="templates/qwen-style">qwen-style</a></b><br><sub>Qwen · 通义 · ERNIE 5.0</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip&engine=pdflatex"><img alt="在 Overleaf 打开" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/qwen-style.zip">zip</a> · <a href="templates/qwen-style">文件</a></sub></td>
<td align="center" valign="top"><b><a href="templates/ernie-style">ernie-style</a></b><br><sub>ERNIE 个人优化版 · 2026-12-18 · 技术报告 · 会议论文</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip&engine=pdflatex"><img alt="在 Overleaf 打开" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip">zip</a> · <a href="templates/ernie-style">文件</a></sub></td>
<td align="center" valign="top"><b><a href="templates/arxiv-style">arxiv-style</a></b><br><sub>Kimi · 美团 LongCat</sub><br><sub>MIT</sub><br><br><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip&engine=pdflatex"><img alt="在 Overleaf 打开" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a><br><sub><a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/arxiv-style.zip">zip</a> · <a href="templates/arxiv-style">文件</a></sub></td>
</tr>
</table>

<sub>每个文件夹里有 <code>main.tex</code>、类文件或样式文件和它的 <code>LICENSE</code>；前四个模板还各有 <code>content.tex</code>（示例正文）和 <code>references.bib</code>。<code>ernie-style</code> 是一套完整的类文件，有两种文档类型（技术报告、会议论文）、示例文档（封面带榜单的 <code>report.tex</code> 和研究论文 <code>main.tex</code>）、样式手册 <code>manual.tex</code>、<code>ernie-kit.sty</code>（配色、表格标记、作图样式、贡献者名单）和 matplotlib 样式。所有预览图在 <a href="gallery">gallery/</a>。</sub>

### 变体

| 预览 | 变体 | 区别 |
|:---:|---|---|
| <img src="gallery/deepmind-style--deepseek.png" alt="DeepSeek 变体首页" width="84"> | **DeepSeek**<br><sub>属于 deepmind-style</sub> | `variant-deepseek.tex`：选项 `palatino, centertitle, abstractheading`，不印日期 |
| <img src="gallery/deepmind-style--nvidia.png" alt="NVIDIA 变体首页" width="84"> | **NVIDIA**<br><sub>属于 deepmind-style</sub> | `variant-nvidia.tex`：选项 `lmodern, plainabstract`，加 `\titlecolor{OliveGreen}` |
| <img src="gallery/meta-style--llama3.png" alt="Llama 3 变体首页" width="84"> | **Llama 3**<br><sub>属于 meta-style</sub> | `variant-llama3.tex`：选项 `logotopleft`（logo 放在标题上方） |
| <img src="gallery/meta-style--seed.png" alt="字节 Seed（2025） 变体首页" width="84"> | **字节 Seed（2025）**<br><sub>属于 meta-style</sub> | `variant-seed.tex`：选项 `outline`：标题夹在两条线中间，摘要放进描边框 |
| <img src="gallery/qwen-style--tongyi.png" alt="通义 变体首页" width="84"> | **通义**<br><sub>属于 qwen-style</sub> | `variant-tongyi.tex`：选项 `abstractbox` |
| <img src="gallery/qwen-style--ernie.png" alt="ERNIE 5.0 变体首页" width="84"> | **ERNIE 5.0**<br><sub>属于 qwen-style</sub> | `variant-ernie.tex`：选项 `titlepanel`：顶上一条红蓝色带，下面一个浅色圆角框装下 logo、标题、团队、摘要和日期，正文从第 2 页开始 |
| <img src="gallery/ernie-style--report.png" alt="ERNIE 技术报告 首页" width="84"> | **ERNIE 技术报告**<br><sub>属于 ernie-style</sub> | `report.tex`：`report` 类型：独立封面，标题以 ERNIE 开头时只显示立方体，摘要下可选榜单对比，封面后有目录，文末有引用页码（研究论文示例是 `main.tex`） |
| <img src="gallery/arxiv-style--longcat.png" alt="美团 LongCat 变体首页" width="84"> | **美团 LongCat**<br><sub>属于 arxiv-style</sub> | `variant-longcat.tex`：标题上下的粗线换成 logo 加一条细线 |

### 其他各家

族谱里的其他机构，以及想要它们的样子该从哪里改起。各家自己的类文件在 [docs/family-tree.zh-CN.md](docs/family-tree.zh-CN.md)
所列报告的 arXiv 源码里（`https://arxiv.org/src/<编号>`；比如文心 5.0 的 `colm2024_conference.sty` 在 `arxiv.org/src/2602.04705`）。
这些文件大多没有许可，可以拿来参考，要用请在这里的干净版本上改。

| 机构 | 从哪个文件开始 | 再改什么 |
|---|---|---|
| MiniMax | `deepmind-style`<br>`main.tex` | 选项 `logo, copyright`；`\organization{...}` 会印出“© 2026 ... All rights reserved” |
| 小米 MiMo | `deepmind-style`<br>`main.tex` | 选项 `logo`；`\captionsetup{labelfont=bf, labelsep=space}`，图注变成加粗的 `Figure 1`、不加分隔符 |
| 快手 KwaiKAT | `deepmind-style`<br>`variant-deepseek.tex` | 选项 `logo` |
| 阶跃星辰 | `deepmind-style`<br>`variant-deepseek.tex` | 选项 `logo`；`\captionsetup{labelsep=colon}`，图注变成 `Figure 1:` |
| 蚂蚁百灵 | `meta-style`<br>`main.tex` | `\definecolor{msbg}{HTML}{E6F6FF}`；模型名用 `\textcolor{msaccent}{...}`；用 `\metadata[...]{...}` 写 `Date`、`Code`、`Model` 几行 |
| Ai2（OLMo、Tülu） | `meta-style`<br>`variant-seed.tex` | `\definecolor{msboxbg}{HTML}{FAF2E9}`，摘要框填成米色；Ai2 的标题上下没有线，字体用 Manrope |
| Hugging Face（SmolVLM、FineVision） | `meta-style`<br>`variant-seed.tex` | 同 Ai2，改成 `\definecolor{msboxbg}{HTML}{FFFFB7}` |
| 清华 AI 学院、南大 PRLab | `meta-style`<br>`variant-seed.tex` | 两家用的都是字节 Seed 的类文件 |
| 腾讯混元 | `qwen-style`<br>`main.tex` | 在 `\logo{...}` 里换成自己的 logo |
| 快手 Keye | `qwen-style`<br>`main.tex` | 换 logo；日期写成英文月份，`\reportdate{June 10, 2026}` |
| 小红书 dots.llm1 | `qwen-style`<br>`main.tex` | 换 logo；模型名用加粗等宽字，`\title{\texttt{\textbf{dots.llm1}} Technical Report}` |
| 微软 AI Frontiers | `qwen-style`<br>`variant-tongyi.tex` | 浅蓝色摘要框：`\colorlet{qsboxbg}{blue!6}`、`\colorlet{qsaccent}{blue!40}`；US Letter 纸张，`\geometry{letterpaper}` |
| 百度文心 ERNIE 5.0 | `qwen-style`<br>`variant-ernie.tex` | ERNIE 5.0 报告的封面版式；换成自己的 logo 和颜色（`qspanel`、`qsbandleft`、`qsbandright`）；完整个人优化版见 `ernie-style` |
| 华为盘古（2025） | `arxiv-style`<br>`main.tex` | `\renewcommand{\headeright}{Technical Report}`，logo 放进 `\lhead{...}`，`\maketitle` 后加 `\thispagestyle{fancy}`；去掉标题上下的粗线：在 `\makeatletter` 里 `\renewcommand\@toptitlebar{}`、`\renewcommand\@bottomtitlebar{}` |
| 智谱 GLM、Mistral、腾讯混元（2024）、零一万物 | NeurIPS 官方样式加 `[preprint]` | 不在本仓库里；Mistral 在标题下面加了一张横幅图 |
| Hugging Face SmolLM2 | ICML 官方样式 | ICML 2026 自带 `preprint` 选项；SmolLM2 是在 2025 版里自己加了 `arxiv` 选项 |
| Anthropic（arXiv 论文） | ICLR 官方样式 | ICLR 没有 preprint 选项，要自己删掉会议页眉；链接颜色 `#B86046` |
| 百川 | [ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper)（LPPL 1.3c） | 主色改成橙色 |
| Cohere、OpenAI、苹果、Anthropic 系统卡 | 没有 | Cohere 的 `cohere.cls` 没有许可（2025 版还打包了品牌字体）；OpenAI、苹果和 Anthropic 都不用品牌 LaTeX 类文件 |

## 这个仓库提供什么

- 大厂在 arXiv 上常用的五种版式和八个变体，整理成干净的类文件：不含公司 logo，不用品牌字体。
- 每个文件都写明来源和许可，署名信息汇总在 [NOTICE.md](NOTICE.md)。
- 只用 pdfLaTeX 和 TeX Live 自带的字体，同一份源码在 Overleaf、本地和 arXiv 上都能编译。
- 前四个模板的正文都放在 `content.tex`，换一种样式只改导言区，各家的零件也可以混着用。
- 族谱直接来自类文件本身，每条分支背后都有相同的代码行和 arXiv 编号。
- `tools/whose_template.py` 可以查任意一篇 arXiv 论文用的模板；CI 会编译所有模板和变体，并把 zip 挂到每个 Release 上。

## 快速开始

**Overleaf 一键打开：** 点上面的“在 Overleaf 打开”按钮。Overleaf 会从最新的 GitHub Release 导入 zip，用 pdfLaTeX 编译。
想换成某个变体：项目菜单里把 *Main document* 改成对应的 `variant-*.tex`。

**Overleaf 手动导入：** 从 [Releases](https://github.com/sjy1203/awesome-paper-template/releases) 下载
`<模板名>.zip`（或自己把文件夹打成 zip），然后 *New Project → Upload Project*。

**本地编译：**

```bash
cd templates/deepmind-style
latexmk -pdf main.tex
```

需要 TeX Live 2023 或更新版本。所有模板都用 pdfLaTeX 和 TeX Live 自带的字体，同一份源码在 arXiv 上也能编译。arXiv 不运行 BibTeX，上传时请把生成的 `main.bbl` 一起传上去。
`python3 tools/build.py` 会编译所有模板和变体，检查日志里的错误、未定义引用、缺字体和溢出的行，生成预览图，
并把 `dist/*.zip` 打包好。

## 怎么改成自己的

| 想改的 | deepmind-style | meta-style | qwen-style | arxiv-style |
|---|---|---|---|---|
| logo | `\logofile{...}`，加类选项 `logo` | `\logo{...}` | `\logo{...}` | 写进 `\title{...}` |
| 单位 | `\organization`、`\orgaddress` | `\affiliation[1]` | `\team`、`\affiliation` | `\author{...}` |
| 日期 | `\renewcommand{\today}{...}` | `\date{...}` | `\reportdate{...}` | `\date{...}` |
| 颜色 | `\titlecolor{...}` | `msaccent`、`msbg`、`msfg`、`msboxbg` | `qsaccent`、`qsboxbg`、`qspanel`、`qsbandleft`、`qsbandright` | `\definecolor` |
| 链接、通讯作者 | `\correspondingauthor`、`\paperurl` | `\correspondence`、`\metadata[Code]` | `\addlink` | 写在摘要里 |

每个模板文件夹的 README 里有完整的命令和选项；qwen-style 还有链接颜色 `qslink`、`qsgray`。

`ernie-style`（个人优化版，2026-12-18）是一套单独的类文件，有 `report` 和 `conference` 两种文档类型（见它的 [README](templates/ernie-style/README.md)）：

| 想改的 | ernie-style |
|---|---|
| logo | `logos/ernie.pdf` 或 `.png`；两个都没有时显示 YOUR LOGO 占位框 |
| 单位 | `\ERNIEaffiliation{...}`（写在 `authors.tex`） |
| 日期 | `\ERNIEsetup{date={December 2026}}` |
| 颜色 | `Deep`、`Accent`、`Azure`、`Vermilion`、`Cobalt`（在 `ernie-kit.sty`） |
| 链接、通讯作者 | `\ERNIEauthor[lead=..., corresponding=...]{Name}{1}`、`\ERNIEsetup{project-url=..., code-url=...}` |
| 报告封面 | `\ERNIEsetup{date={4 February 2026}, version={v1}, report-logo=auto}`；`\ERNIEcoverbenchmarks{Model}{\ERNIEbenchmark{Task}{score}{peers}}{note}` 在摘要下加榜单 |
| 标题框底纹 | 摘要区域右下角的浅色几何底纹，报告封面和论文首页相同；`\ERNIEsetup{motif=false}` 只保留淡蓝底色 |
| 正文、目录、图注 | 默认 10.3 pt Pagella（`times` 换成 Times）；三级衬线目录（`\setcounter{tocdepth}{2}` 改为两级）；`\ERNIEcaption{主要发现。}{补充说明。}` 加粗图注第一句，图表目录只列这一句 |
| 论文跟随更新 | `python3 tools/sync_paper.py ../paper --check` 列出 `ernie.cls`、`ernie-kit.sty` 的差异，`--apply` 覆盖这两个文件，正文、插图和标识不动 |
| 合作方标识与 arXiv | `\ERNIEsetup{partner-logos={\includegraphics[...]{logos/partner-a.png}\hspace{13pt}\includegraphics[...]{logos/partner-b.png}}}` 把图形直接写进正文，arXiv 扫描器不会漏掉；`partner-logo` 仍接受单个文件名 |

日期请自己写死。用 `\today` 的模板印出来的是 PDF 编译那天，而 arXiv 会重新编译：有篇报告 7 月提交，
arXiv 上的 PDF 页眉却是 9 月的日期。

## 零件拼装

这些样子由几个零件组成，各家也常常混着用：

| 零件 | 来自 | 怎么加到任意模板里 |
|---|---|---|
| `Figure 1 \| 图注` | DeepMind 类文件 | `\DeclareCaptionLabelSeparator{pipe}{ $\vert$ }` 加 `\captionsetup{labelsep=pipe}` |
| 加粗的 `Figure 1`、不加分隔符 | Meta 类文件 | `\captionsetup{labelfont={sf,bf}, labelsep=space}` |
| 圆角标题框 | Meta 类文件（`tcolorbox` 写的 `\mymaketitle`） | 从 `metastyle.cls` 复制 `\ms@filledbox` |
| logo 左、ISO 日期右、下面一条灰线 | DeepMind 类文件，Qwen 的页眉也是这样 | 用 `fancyhdr` 的首页样式，参考 `qwenstyle.cls` |
| `Date:` / `Correspondence:` 几行 | Meta 类文件（`\metadata`） | 用 `metastyle.cls` 里的 `\addtolist` 系列宏 |

真实的混用例子：字节 Seed 的类文件用的是 Meta 的宏，第一行却是 DeepMind 的那句注释；小米的类文件是 DeepSeek
版的 DeepMind 类文件，图注换成了 Meta 的加粗写法；百度文心 5.0 在 Qwen 改过的 COLM 文件上加了 Meta 式标题框。
详见 [docs/family-tree.zh-CN.md](docs/family-tree.zh-CN.md)。

## 自己查一篇论文

```bash
python3 tools/whose_template.py 2506.13585
#   [DeepMind] DeepMind banner typo 'Pckage options and base class'  <- minimax.cls
```

脚本会下载 arXiv 源码，列出样式文件和它们开头的注释，并报告族谱里用到的那些特征。想自己读某家的原始类文件，
见 [docs/get-originals.zh-CN.md](docs/get-originals.zh-CN.md)。

源码里还能看到：直接用会议官方样式的（智谱 GLM 和 Mistral 用 NeurIPS，Hugging Face SmolLM2 用 ICML，
Anthropic 的 arXiv 论文用 ICLR），以及没有自己品牌类文件的 OpenAI、Anthropic（系统卡）和苹果。

## 用大厂样式之前

- **投稿：** 会议要求用官方样式文件并且匿名（NeurIPS 的原话是 "This is the only template we will accept"）。
  这里的模板适合 arXiv 预印本和技术报告。
- **logo：** 只放自己单位的，并遵守单位的品牌规范。类文件的 CC 或 MIT 许可不包括公司商标。
- **字体：** 有的 arXiv 源码里打包了 Meta 的 Optimistic、字节的 ByteSans，字体文件写着 All rights reserved。
  这里的模板只用开源字体（XCharter、Palatino 克隆、Latin Modern、Inter）。
- **残留：** 删掉别家的名字、地址、版权行，以及模板默认文字，比如 `A Preprint`、`arXiv Template`、
  `DOI:000000/11111`。

细节和出处见 [docs/rules.zh-CN.md](docs/rules.zh-CN.md)。

## 相关模板

同类报告的其他开源模板。拿来用之前请先看各自的许可。

- [kourgeorge/arxiv-style](https://github.com/kourgeorge/arxiv-style)：从 NeurIPS 样式改来的预印本模板，Kimi、美团 LongCat、华为盘古的报告都用过（MIT）。
- [facebookresearch/metapaired](https://github.com/facebookresearch/metapaired)：Meta 以 MIT 公开的 `fairmeta.cls`，不含 Optimistic 字体。
- [ElegantLaTeX/ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper)：百川 Baichuan-M3 报告用的模板（LPPL 1.3c）。
- [SOMEAIDI/preprint-clean-elegant-technical-report-template](https://github.com/SOMEAIDI/preprint-clean-elegant-technical-report-template)：DeepMind 式报告，删掉了所有 logo（CC BY-SA 4.0）。
- [wanghao9610/arXivTeX](https://github.com/wanghao9610/arXivTeX)：Meta 式标题框，带 Overleaf 链接（MIT）。
- [ShenzheZhu/industry-tech-report-template](https://github.com/ShenzheZhu/industry-tech-report-template)：改自字节 Seed 的类文件；README 写的是 MIT，但仓库里没有许可文件。
- [The-FinAI/arxiv-template](https://github.com/The-FinAI/arxiv-template)：通用的“大厂头卡”样式（MIT，logo 除外）。

## 参与贡献

欢迎指正和补充新的机构，见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 引用

如果这个仓库对你有帮助，欢迎引用。GitHub 也可以从 [CITATION.cff](CITATION.cff) 导出引用格式。

```bibtex
@misc{awesome-paper-template,
  title        = {Awesome Paper Template: LaTeX Templates and a Family Tree of LLM Technical Reports},
  author       = {Shang, Junyuan},
  year         = {2026},
  howpublished = {\url{https://github.com/sjy1203/awesome-paper-template}}
}
```

## 许可证

| 路径 | 许可 | 来源 |
|---|---|---|
| `templates/deepmind-style/` | CC BY-SA 4.0 | 改自 DeepMind 的 `googledeepmind.cls`，衍生作品需保留署名并沿用同一许可 |
| `templates/meta-style/` | MIT | 基于 Meta 的 `fairmeta.cls`，版权归 Meta Platforms, Inc. 及其关联公司 |
| `templates/arxiv-style/` | MIT | George Kour 的 arxiv-style，Copyright 2020 George Kour |
| `templates/ernie-style/` | MIT | 为本仓库编写（ERNIE 模板） |
| `templates/qwen-style/`、`tools/`、`.github/` | MIT | 为本仓库编写 |
| `docs/`、`assets/`、`gallery/`、README | CC BY 4.0 | 为本仓库编写 |

每个模板文件夹里都有自己的 `LICENSE`，署名信息见 [NOTICE.md](NOTICE.md)。本仓库与文中提到的任何公司都没有关系：
公司名只用来说明版式的来源，各家的 logo 和品牌字体都不包含在内。
