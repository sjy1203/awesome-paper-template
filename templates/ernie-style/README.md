# ernie-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/ernie-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/ernie-style--conference.png" alt="variant-conference.tex, first page" width="200"><br><sub><code>variant-conference.tex</code></sub></td>
<td align="center"><img src="../../gallery/ernie-style--collaboration.png" alt="variant-collaboration.tex, first page" width="200"><br><sub><code>variant-collaboration.tex</code></sub></td>
</tr>
</table>

`ernie.cls` (personal edition): ERNIE technical reports and research papers, A4 single column, 11 pt.
This is a personal optimisation of the ERNIE template; for the plain ERNIE 5.0 report cover see `variant-ernie.tex` in `qwen-style`.
Two document types: `report` (default: cover page, contents page, back-references) and `conference` (text starts on page 1, no contents page). Times body text (option `pagella` for Palatino). Colours, table marks, plot styles and contributor lists are in `ernie-kit.sty`, which also works inside ACL, ICLR and other conference templates. Licence: MIT. No ERNIE logo is included: put your own logo at `logos/ernie.pdf` (or `.png`), otherwise a `YOUR LOGO` box is shown.

`ernie.cls`（个人优化版）：ERNIE 技术报告和研究论文的模板，A4 单栏、11 pt 正文。本模板是在 ERNIE 模板基础上的个人优化版；只需要 ERNIE 5.0 报告的封面版式时，见 `qwen-style` 的 `variant-ernie.tex`。`report` 类型（默认）有封面、目录和引用页码，`conference` 类型从第 1 页直接开始。配色、表格标记、作图样式和贡献者名单在 `ernie-kit.sty`，后者也能在 ACL、ICLR 等会议模板里使用。许可：MIT。仓库不含 ERNIE 标识：把标识放成 `logos/ernie.pdf`（或 `.png`）就会显示，没有时显示 YOUR LOGO 占位框。

## 使用指南

本模板用于英文技术报告和研究论文，A4 单栏、11 pt 正文。示例 `main.tex` 用四条序列演示图表、公式、算法和附录的排版方式，所有数字均由示例直接算出。`manual.tex` 是样式手册，每页演示一个组件，编译时把它设为主文件即可。`variant-conference.tex` 是会议论文类型（`conference`）的示例，`variant-collaboration.tex` 是联合署名的示例。

## 从示例开始

1. 在 Overleaf 中复制 ERNIE-Template 项目，或用源码 ZIP 新建项目。在副本中选择 `main.tex` 为主文件，使用 **pdfLaTeX** 编译。本地可在项目根目录运行 `latexmk -pdf main.tex`。
2. 在 `main.tex` 第一行选择文档类型：技术报告用 `\documentclass{ernie}`，论文用 `\documentclass[conference]{ernie}`，见下一节。
3. 在 `main.tex` 中填写标题、日期、摘要、PDF 主题和关键词。首页左下角默认留空。确认录用后，可取消 `publication` 行的注释，填写会议名称和年份。
4. 选择下面一种署名方式，替换示例姓名和 `example.org` 地址。
5. 保留 `titlepanel`，用论文正文替换其后示例，按需删除演示用的 `\clearpage` 和绘图用的 `\usepackage{tikz}`。文献和附录示例见文末。

## 技术报告与会议论文

| | `report`（默认） | `conference` |
| --- | --- | --- |
| 用途 | 技术报告、模型报告 | 研究论文，以及 ACL、ICLR 等会议论文的 arXiv 版 |
| 首页 | 标题区单独成页作封面 | 标题区之后直接接正文 |
| 目录 | 封面后自动插入一页目录 | 没有 |
| 参考文献 | 每条后面注明在第几页被引用 | 不注明 |

两种类型的排版、字体和组件完全一样。`toc`、`notoc`、`backrefs`、`nobackrefs` 可以单独开关目录和引用页码，比如 `\documentclass[conference,toc]{ernie}`。

**向会议投稿时**，请用会议官方的模板（ACL 的 `acl.sty`、ICLR 的 `iclr2026_conference.sty` 等）。会议要求统一版式和匿名，本模板的首页不能用于投稿。在官方模板里加载 `\usepackage{ernie-kit}`（把 `ernie-kit.sty` 放进投稿项目），就能继续用本模板的配色、表格标记、作图样式和贡献者名单。它不改页面尺寸和字体：在 ACL 和 ICLR 2026 官方模板里测过，正文宽度、高度和页数都不变。

## 署名与合作标识

| 论文署名 | 在 `main.tex` 中保留一行 | 编辑文件 |
| --- | --- | --- |
| ERNIE 单机构 | `\input{authors}` | `authors.tex` |
| ERNIE 与合作机构 | `\input{authors-collaboration}` | `authors-collaboration.tex` |

联合署名示例用 `Partner Institution` 占位。将它换成合作机构的正式英文名即可。机构按声明顺序编号，多重署名用半角逗号分隔。单机构会自动隐藏数字。

合作方标识可选。联合署名时，将标识上传为 `logos/partner-logo.pdf` 或 `logos/partner-logo.png`，首页右上角就会显示该标识。同时提供两种格式时优先使用 PDF。没有标识时，首页只显示 ERNIE。内页只显示论文题目。

```tex
\ERNIEaffiliation{ERNIE Team, Baidu}
\ERNIEaffiliation{Partner Institution}
\ERNIEauthor[lead=lead@example.org]{First Author}{1}
\ERNIEauthor[intern]{Second Author}{2}
\ERNIEauthor{Third Author}{1,2}
\ERNIEauthor[corresponding=contact@example.org]{Last Author}{2}
```

`lead` 标记项目负责人，`corresponding` 标记通讯作者。省略等号和邮箱时只显示角色。`intern` 会生成 ‡ 并合并相同的实习说明。实习生的机构编号仍按实际署名填写。作者按填写顺序排版，每行最多四位，过宽时会自动减少列数。

## 标题与首页

```tex
\title{Paper Title: A descriptive subtitle}
\ERNIEsetup{
  running-title={Paper Title},
  date={December 2026},
  subject={Research topic},
  keywords={keyword one, keyword two}
}
```

标题会依宽度调整字号。第一个英文冒号加空格将主副标题分开，没有副标题时直接写 `\title{Paper Title}`。需要手动换行时可以写 `\\`，页眉和 PDF 属性里会换成空格。标题和作者会自动写入 PDF 属性。`\ERNIEsetup` 可以多次调用，以下参数按需添加。

| 参数 | 默认行为 |
| --- | --- |
| `running-title` | 内页居中显示完整标题，过长时优先取主标题。可指定短标题。 |
| `publication` | 在首页左下显示录用或发表说明。未填写时默认留空。 |
| `date`、`version` | 留空不显示。按实际发布月份和版本号手动填写。 |
| `project-url`、`code-url` | 留空不显示。填写完整公开链接后，首页右下显示 Project page 和 Code。 |
| `series`、`paper-type` | 未填写 `publication` 时，在首页左下显示系列和类型，如 `ERNIE Technical Report` 和 `Preprint`。留空不显示。 |
| `motif` | 默认开启浅色几何底纹，`\ERNIEsetup{motif=false}` 可关闭。 |
| `intern-note` | 可替换默认的 Work done during an internship at Baidu. |

## 字体与宏包

- 正文默认用 Times，标题、图表标签和署名用 Source Sans。11 pt 正文每行约 104 个字符，和多数大模型技术报告相当（文心 5.0 约 102，Qwen3 约 100，Llama 3 约 105）。想用 Palatino，写 `\documentclass[pagella]{ernie}`，每行约 94 个字符。
- 模板已加载 amsmath、amsthm、booktabs、caption、float、natbib、hyperref 和 multicol，不必重复加载。定理环境可以直接用 `\newtheorem` 定义。
- 章节编号挂在左边距里，标题和正文从同一条竖线开始。
- 引用默认是作者–年份格式。要数字格式，在导言区写 `\setcitestyle{numbers,square}`。不要再写 `\usepackage[...]{natbib}`，否则会报 option clash。
- 链接颜色等设置用 `\hypersetup{...}` 修改，比如 `\hypersetup{hidelinks}`。不要再次加载 hyperref。
- 模板不带 ERNIE 标识。把标识放成 `logos/ernie.pdf`（矢量，优先）或 `logos/ernie.png`，首页左上角就会显示，红色色带的长短也随之对齐；两个文件都没有时显示 YOUR LOGO 占位框。

## 复用排版组件

- 一级表头用 `\thd{...}`，二级用 `\subhead{...}`，密集表格可用 `\smallhead{...}`。数字保留衬线体。
- 结果表格：`\best{...}` 标最好的分数（加粗），`\second{...}` 标第二（下划线），行首写 `\ernierow` 给本文模型那一行加底色，`\up{2.3}` 和 `\down{0.4}` 在分数后面标出相对基线的升降。其他重点行仍可用 `\rowcolor{pcoolL}` 或 `\rowcolor{pwarmL}`。
- 作图：加载 `pgfplots` 后，坐标轴选项里写 `ernie`（折线图）或 `ernie bars`（柱状图），配色、字号和网格就和正文一致。第一组数据用品牌蓝，其余模型用灰色。matplotlib 用 `plt.style.use("ernie.mplstyle")`，颜色顺序相同，默认图宽等于正文宽，并且嵌入 TrueType 字体，会议的格式检查不会因为 Type 3 字体报错。颜色名见样式手册第 3 页。
- 表题在表格上方，图注在插图下方。可将论文插图放入 `figures/`，通过 `\includegraphics[width=\linewidth]{figure.pdf}` 插入。模板自带 `algorithm` 浮动体，有标题和横线样式。在导言区加载 `algorithm`（常配合 `algpseudocode`）时会自动套用这套样式；加载 `algorithm2e` 时保留它自己的环境。要让其他宏包定义 `algorithm`，写 `\documentclass[noalgorithm]{ernie}`。
- 贡献者名单：`\ERNIEcontributorgroup{Core Contributors}{Name One, Name Two, ...}` 按角色分组，组内按姓（名字的最后一个词）自动排序；加 `[nosort]` 保持原顺序。`\ERNIEcontributors[3]` 按三栏排出所有分组。
- `contributions` 提供带圈序号的短列表。`appendixguide` 每行三列，`\appentry{标签}{短标题}` 自动填入小节号、页码和链接。用 `&` 分列，末行不足三列时留空相应单元格。
- 已加载 `natbib`。如果使用 BibTeX，请添加 `references.bib`，启用 `main.tex` 末尾的 `\bibliographystyle{plainnat}` 和 `\bibliography{references}`，以 `\citet{key}` 或 `\citep{key}` 引用文献。手写 `thebibliography` 时，条目之间要空一行，否则“被引用页码”无法识别条目结尾。

## 带结构标签的 PDF

去掉 `main.tex` 第一行 `\DocumentMetadata{...}` 前面的 `%`，生成的 PDF 会带上文档结构和语言标记，屏幕阅读器可以按标题、段落和表格朗读。这需要 TeX Live 2025（Overleaf 现在的版本）。部分宏包的标签支持还在开发中，日志里会有十几条 tagpdf 警告，PDF 本身完整。上传 arXiv 前，先确认 arXiv 当前的 TeX 版本能编译这一行；不能的话重新加上 `%`。

## 维护模板

- 版式在 `ernie.cls` 中维护；配色、表格标记、作图样式和贡献者名单在 `ernie-kit.sty`，后者也给会议模板用。matplotlib 样式在 `ernie.mplstyle`。单篇论文的标题、元数据和个别设置放在副本的 `main.tex`，署名放在对应的作者文件中。
- 修改样式后，在本地运行 `python3 tools/check.py`。它会在临时目录里按 15 种配置各编译一次（两种文档类型、两种字体、联合署名、定理、algorithm2e、标题换行、数字引用、带标签 PDF、样式手册、会议模板里单独用 `ernie-kit.sty` 等），有错误、溢出的行或未解析的引用就报 FAIL。再打开 `manual.tex` 的 PDF 看一遍首页标识与邮箱、内页页眉、表格底色和附录跳转。模板项目默认保留 `\input{authors}`。
- 已复制的论文项目独立维护。需要同步新版样式时，在论文副本中比较并合并 `ernie.cls` 和 `ernie-kit.sty` 的变化，保留原文和作者设置，重新检查分页。
- 从 v1（`ernie.sty`）升级：把 `\documentclass[11pt,a4paper]{article}` 和 `\usepackage{ernie}` 两行换成 `\documentclass{ernie}`，复制 `ernie.cls` 和 `ernie-kit.sty`，删掉旧的 `ernie.sty`。原来的 `\usepackage[times]{ernie}` 不用再写，Times 已是默认。

## 发布前核对

检查姓名顺序、机构、角色、邮箱、日期和外链。投 arXiv 时保留 `main.tex` 第一行的 `\pdfoutput=1`，并把生成的 `main.bbl` 一起上传，因为 arXiv 不运行 BibTeX。长摘要或大团队请查看首页标题区是否完整，必要时缩短摘要或页眉。清除示例数据和未使用的合作方文件，重新编译并检查交叉引用。
