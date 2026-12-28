# ernie-style

<p><a href="https://www.overleaf.com/docs?snip_uri=https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip&engine=pdflatex"><img alt="Open in Overleaf" src="https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=flat-square&labelColor=0b1020&logo=overleaf&logoColor=white"></a> <a href="https://github.com/sjy1203/awesome-paper-template/releases/latest/download/ernie-style.zip"><img alt="Download zip" src="https://img.shields.io/badge/download-zip-4f7cff?style=flat-square&labelColor=0b1020"></a> <img alt="license" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat-square&labelColor=0b1020"></p>

<table>
<tr>
<td align="center"><img src="../../gallery/ernie-style.png" alt="main.tex, first page" width="200"><br><sub><code>main.tex</code></sub></td>
<td align="center"><img src="../../gallery/ernie-style--report.png" alt="report.tex, first page" width="200"><br><sub><code>report.tex</code></sub></td>
</tr>
</table>

`ernie.cls` (personal edition, 2026-12-18): ERNIE technical reports and research papers, A4 single column, 11 pt body text, TeX Gyre Pagella by default (option `times` for Times). The report type has a standalone cover with an optional benchmark chart, a three-level serif contents page and back-references; the conference type starts on page 1. This is a personal optimisation of the ERNIE template; for the plain ERNIE 5.0 report cover see `variant-ernie.tex` in `qwen-style`. Colours, table marks, plot styles and contributor lists are in `ernie-kit.sty`, which also works inside ACL, ICLR and other conference templates. Licence: MIT. No ERNIE logo is included: put your own logo at `logos/ernie.pdf` (or `.png`), otherwise a `YOUR LOGO` box stands in for the wordmark. `tools/sync_paper.py` copies the shared class and style files into a research paper that uses this template.

`ernie.cls`（个人优化版，2026-12-18）：ERNIE 技术报告和研究论文的模板，A4 单栏、11 pt 正文，默认 10.3 pt TeX Gyre Pagella（`times` 选项切换为 Times）。`report` 类型有独立封面（可带榜单）、三级衬线目录和引用页码，`conference` 类型从第 1 页直接开始。本模板是在 ERNIE 模板基础上的个人优化版；只需要 ERNIE 5.0 报告的封面版式时，见 `qwen-style` 的 `variant-ernie.tex`。配色、表格标记、作图样式和贡献者名单在 `ernie-kit.sty`，后者也能在 ACL、ICLR 等会议模板里使用。许可：MIT。仓库不含 ERNIE 标识：把标识放成 `logos/ernie.pdf`（或 `.png`）就会使用它；没有时显示 YOUR LOGO 占位框。`tools/sync_paper.py` 可把公共的类文件和样式文件同步到使用本模板的研究论文。

## 使用指南

本模板用于英文技术报告和研究论文，采用 A4 单栏，正文为 10.3 pt TeX Gyre Pagella。复制 Overleaf 项目后，根据用途选择主文件，用 **pdfLaTeX** 编译。项目保留 `report.tex` 作为技术报告示例、`main.tex` 作为研究论文示例。

| 主文件 | 用途 | 本地编译 |
| --- | --- | --- |
| `report.tex` | 技术报告。独立封面、可选榜单、目录、正文，示例按团队署名 | `latexmk -pdf report.tex` |
| `main.tex` | 研究论文。正文从首页开始，示例按个人署名 | `latexmk -pdf main.tex` |
| `manual.tex` | 样式手册。每节演示一类组件 | `latexmk -pdf manual.tex` |

## 选择版式

| | `report`（类的默认模式） | `conference` |
| --- | --- | --- |
| 声明 | `\documentclass[report]{ernie}` 或 `\documentclass{ernie}` | `\documentclass[conference]{ernie}` |
| 首页 | 独立封面，封面计入页数但不印页码 | 紧凑标题区，摘要下方直接接正文 |
| 标识 | 标题以 ERNIE 开头时仅显示立方体图形，其他标题显示完整标识 | 保留完整 ERNIE 标识 |
| 目录 | 封面后自动生成三级目录 | 默认不生成 |
| 参考文献 | 每条注明被引用的页码 | 不注明 |

两种模式共用淡蓝色标题框、顶部红蓝细线和正文样式。摘要区域右下角的浅色几何底纹随标题框高度自动定位。主标题用 Source Sans 3 Bold，默认 22 pt，长标题自动缩至 20 或 19 pt。副标题用 Source Sans 3 Regular，字号为 15.5 pt。`toc`、`notoc`、`backrefs`、`nobackrefs` 可以分别控制目录和引用页码。

### 技术报告目录

目录沿用正文的衬线字体。一级标题为 10.8 pt 黑色粗体，二、三级标题分别为 10.3 pt 和 10 pt。下两级用灰色点线连接标题与页码。标题和页码都可以点击，长标题换行后与标题首字对齐。附录沿用 A、B 等编号。

- 默认显示三级。若只想在目录页展示两级，可在导言区加入 `\setcounter{tocdepth}{2}`。PDF 书签仍保留三级。
- 短稿可用 `\documentclass[report,notoc]{ernie}` 省去目录页，PDF 书签仍保留三级。研究论文默认不生成目录，使用 `\documentclass[conference,toc]{ernie}` 可以开启。
- 样式已内置在 `ernie.cls` 中。用过试排包的项目请移除 `\usepackage[mono]{ernie-contents}`。本地编译时运行 `latexmk -pdf report.tex`，让目录与正文页码同步。

### 填写示例

**技术报告**在 `report.tex` 中填写标题、团队、日期和摘要。首个英文冒号加空格分隔主副标题。封面省略分隔冒号，PDF 属性保留完整标题。

```tex
\documentclass[report]{ernie}
\title{ERNIE 5.0 Technical Report: Language benchmarks across five models}
\author{ERNIE Team, Baidu}
\ERNIEsetup{report-logo=auto, date={4 February 2026}, version={Template example}}
```

**研究论文**请在 `main.tex` 中修改标题、日期、摘要、PDF 主题及关键词。如已确认录用，可取消 `publication` 行的注释，填写会议和年份。将 `authors.tex` 中的示例作者和邮箱替换为真实信息。论文以四条序列演示填充开销。写新稿时保留 `titlepanel` 结构，替换其中的摘要和后续示例正文。

**向会议投稿时**，请用会议官方的模板（ACL 的 `acl.sty`、ICLR 的 `iclr2026_conference.sty` 等）。会议要求统一版式和匿名，本模板的首页不能用于投稿。在官方模板里加载 `\usepackage{ernie-kit}`（把 `ernie-kit.sty` 放进投稿项目），就能继续用本模板的配色、表格标记、作图样式和贡献者名单。它不改页面尺寸和字体：在 ACL 和 ICLR 2026 官方模板里测过，正文宽度、高度和页数都不变。

## 技术报告的封面榜单

`report.tex` 从 [ERNIE 5.0 Technical Report 表 2](https://arxiv.org/pdf/2602.04705v1#page=19) 的七类语言任务中各选一项。名次和分差按原表列出的五个模型计算，仅适用于这组模型及原评测设置。示例右上角的日期是原报告发布日期。

**替换数据**时，在 `\results` 中按行修改任务名、本模型得分和其他模型的得分。封面与正文表格共用这份数据。示例的四个对照分数依次对应正文的四列，增减对照模型时也要更新表头、列格式和正文说明。摘要、图注和结论需按新结果重写。

**只在封面展示**时，在导言区使用以下写法。去掉整个 `\ERNIEcoverbenchmarks` 调用即可隐藏榜单。研究论文模式自动忽略此命令。

```tex
\ERNIEcoverbenchmarks{ERNIE 5.0}{%
  \ERNIEbenchmark{SimpleQA}{74.01}{28.02,54.00,51.30,69.33}
  \ERNIEbenchmark{IFEval}{93.35}{91.87,89.50,94.10,92.24}
}{Ranks among five models in Table 2 of the ERNIE 5.0 Technical Report.}
```

- **Score** 为本模型得分。上方蓝条对应本模型，下方灰条对应该项得分最高的对照模型。每项至少填一个对照分数。
- **Gap** 为本模型得分减去最佳对照得分，保留两位小数。**Rank** 为严格高于本模型的个数加一。同分并列，分母为该行参与比较的模型总数。
- 同一张图使用统一的数值范围，分数越高越好。默认横轴从 0 到 100。千分制可写 `\ERNIEcoverbenchmarks[1000]`。按原始数值填写，省略百分号和千位分隔符。
- 榜单下方的说明建议写清来源、日期与比较范围。如果摘要和榜单无法在封面放下，模板会先收紧间距，再将榜单移至下一页。长榜单可挑选代表性项目放在封面，完整结果放在正文。

## 署名与合作标识

| 论文署名 | 在 `main.tex` 中保留一行 | 编辑文件 |
| --- | --- | --- |
| ERNIE 单机构 | `\input{authors}` | `authors.tex` |
| ERNIE 与合作机构 | `\input{authors-collaboration}` | `authors-collaboration.tex` |

技术报告的 `\author{ERNIE Team, Baidu}` 可直接使用团队署名。如需列出个人作者，用上表中的一行替换 `\author{...}` 即可。联合署名示例用 `Partner Institution` 占位。将它换成合作机构的正式英文名即可。机构按声明顺序编号，多重署名用半角逗号分隔。单机构会自动隐藏数字。

合作方标识可选。联合署名时，将标识上传为 `logos/partner-logo.pdf` 或 `logos/partner-logo.png`，首页右上角就会显示该标识。同时提供两种格式时优先使用 PDF。技术报告有合作方标识时，版本和日期移至署名下方。没有合作方标识时无需上传占位图。内页只显示论文题目。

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
| `report-logo` | 仅用于技术报告。`auto` 按标题开头的字面文本判断，`symbol` 只用立方体，`full` 保留完整字标。若标题以自定义命令起头，可直接指定 `symbol` 或 `full`。 |
| `running-title` | 内页居中显示完整标题，过长时优先取主标题。可指定短标题。 |
| `publication` | 研究论文在首页左下显示录用或发表说明，技术报告在摘要下方显示。留空不显示。 |
| `date`、`version` | 报告封面右上或论文首页右下显示版本和日期。按实际情况填写，留空不显示。 |
| `project-url`、`code-url` | 留空不显示。填写完整公开链接后，技术报告在摘要下方、研究论文在首页右下显示 Project page 和 Code。 |
| `series`、`paper-type` | 未填写 `publication` 时，在相同位置显示系列和类型。留空不显示。 |
| `motif` | 技术报告和研究论文在摘要区域右下角显示相同的几何底纹。`\ERNIEsetup{motif=false}` 可关闭装饰，保留淡蓝底色。 |
| `intern-note` | 可替换默认的 Work done during an internship at Baidu. |

## 字体与宏包

- 研究论文和技术报告的内页页眉统一使用 8.5 pt XCharter Roman，文字为深灰蓝 `#3F4B59`，下方为 0.4 pt 浅蓝细线 `#C8D7E8`。页眉过长时可用 `running-title` 指定短标题。未安装 XCharter 时，页眉沿用正文字体。
- 正文默认使用 TeX Gyre Pagella，字号 10.3 pt，基线距离 12.4 pt，段间距 4.4 pt。需要 Times 时可用 `\documentclass[report,times]{ernie}` 或 `\documentclass[conference,times]{ernie}`。两种选项均保留原有的封面字体和 newtx 数学字体。
- 模板已加载 amsmath、amsthm、booktabs、caption、float、natbib、hyperref 和 multicol，不必重复加载。定理环境可以直接用 `\newtheorem` 定义。
- 章节编号与正文左边缘对齐。一级、二级标题分别为 12.5 pt 和 10.8 pt 黑色粗体，图注与表题为 9.35 pt。正文链接用深蓝色 `#26476C`。
- 引用默认是作者–年份格式。要数字格式，在导言区写 `\setcitestyle{numbers,square}`。不要再写 `\usepackage[...]{natbib}`，否则会报 option clash。
- 链接颜色等设置用 `\hypersetup{...}` 修改，比如 `\hypersetup{hidelinks}`。不要再次加载 hyperref。
- 本仓库不带 ERNIE 标识。把标识放成 `logos/ernie.pdf`（矢量，优先）或 `logos/ernie.png`，首页左上和报告封面就会使用它；两个文件都没有时显示 YOUR LOGO 占位框。如要替换为矢量图，请保持原图的宽高比、留白和左侧立方体的位置，以便封面从中提取图形。

## 复用排版组件

- 一级表头用 `\thd{...}`，二级用 `\subhead{...}`，密集表格可用 `\smallhead{...}`。数字保留衬线体。
- 结果表格：`\best{...}` 标最好的分数（加粗），`\second{...}` 标第二（下划线），行首写 `\ernierow` 给本文模型那一行加底色，`\up{2.3}` 和 `\down{0.4}` 在分数后面标出相对基线的升降。其他重点行仍可用 `\rowcolor{pcoolL}` 或 `\rowcolor{pwarmL}`。
- 作图：加载 `pgfplots` 后，坐标轴选项里写 `ernie`（折线图）或 `ernie bars`（柱状图），配色、字号和网格就和正文一致。第一组数据用品牌蓝，其余模型用灰色。matplotlib 用 `plt.style.use("ernie.mplstyle")`，颜色顺序相同，默认图宽等于正文宽，并且嵌入 TrueType 字体，会议的格式检查不会因为 Type 3 字体报错。颜色名见样式手册第 3 节。
- 表题放在表格上方，图注放在插图下方。`\ERNIEcaption{主要发现。}{补充说明。}` 将第一句加粗，第二部分用常规字重。图表目录只列第一部分。第二部分可以留空 `{}`，也可以继续使用原生 `\caption`。
- 可将论文插图放入 `figures/`，通过 `\includegraphics[width=\linewidth]{figures/figure.pdf}` 插入。模板自带 `algorithm` 浮动体，有标题和横线样式。在导言区加载 `algorithm`（常配合 `algpseudocode`）时会自动套用这套样式；加载 `algorithm2e` 时保留它自己的环境。要让其他宏包定义 `algorithm`，写 `\documentclass[noalgorithm]{ernie}`。
- 贡献者名单使用黑色衬线粗体作分组标题。用 `\ERNIEcontributorgroup{Core Contributors}{Name One, Name Two, ...}` 按角色分组，组内按姓（名字的最后一个词）自动排序；加 `[nosort]` 保持原顺序。`\ERNIEcontributors[3]` 按三栏排出所有分组。
- `contributions` 提供带阿拉伯数字编号的短列表。`appendixguide` 采用黑色衬线体，每行三列，`\appentry{标签}{短标题}` 自动填入小节号、页码和链接。用 `&` 分列，末行不足三列时留空相应单元格。
- 已加载 `natbib`。如果使用 BibTeX，请添加 `references.bib`，启用 `main.tex` 末尾的 `\bibliographystyle{plainnat}` 和 `\bibliography{references}`，以 `\citet{key}` 或 `\citep{key}` 引用文献。手写 `thebibliography` 时，条目之间要空一行，否则“被引用页码”无法识别条目结尾。

## 带结构标签的 PDF

去掉 `main.tex` 或 `report.tex` 第一行 `\DocumentMetadata{...}` 前面的 `%`，生成的 PDF 会带上文档结构和语言标记，屏幕阅读器可以按标题、段落和表格朗读。摘要区域的几何底纹仅作装饰，不参与朗读。不同 TeX 环境对标签的支持有差异，发布前请用目标环境编译并检查日志、目录和阅读顺序。

## 维护模板

- 版式在 `ernie.cls` 中维护；配色、表格标记、作图样式和贡献者名单在 `ernie-kit.sty`，后者也提供图表说明命令，可在会议模板中单独使用。matplotlib 样式在 `ernie.mplstyle`。标题、元数据和个别设置放在所选主文件的导言区，署名放在对应的作者文件中。
- 修改样式后，在本地运行 `python3 tools/check.py`。它会在临时目录里按 31 种配置各编译一次（两种文档类型、两种字体、联合署名、多标识与空白页脚字段、定理、algorithm2e、标题换行、长摘要、榜单并列名次与自定义量程、数字引用、两级和三级目录分页、图表目录与图注、带标签 PDF、样式手册、会议模板里单独用 `ernie-kit.sty` 等），有错误、溢出的行或未解析的引用就报 FAIL。再打开 `manual.tex` 的 PDF 看一遍首页标识与邮箱、内页页眉、表格底色和附录跳转。论文示例默认保留 `\input{authors}`。

### 让研究论文跟随模板更新

通用样式在本模板维护。研究论文使用 `\documentclass[conference]{ernie}`，项目内保留相同的 `ernie.cls` 和 `ernie-kit.sty`。模板目录里放了 `logos/ernie.pdf` 或 `logos/ernie.png` 时，标识也一同同步；没有时不改动论文里的标识。这样论文项目和 arXiv 源码包都能独立编译。作者、合作机构标识和单张表的列间距由论文项目维护。

**首次迁移**时，将旧的 `\documentclass[11pt,a4paper]{article}` 和 `\usepackage{ernie}` 两行替换成 `\documentclass[conference]{ernie}`。如需保留旧样式中的论文专属命令，先将它们移到论文导言区，再移除 `ernie.sty`。技术报告使用 `\documentclass[report]{ernie}`。

**后续更新**时，先拉取两个项目的最新版本。在模板项目根目录运行以下命令，将 `../paper` 换成研究论文的本地目录。

```sh
python3 tools/sync_paper.py ../paper --check
python3 tools/sync_paper.py ../paper --apply
```

第一条命令只比较文件，有差异时列出文件名并返回 1。第二条会用模板中的版本覆盖有差异的公共文件，保留论文正文、参考文献、插图和合作方标识。工具只操作本地目录，不提交或推送。同步后，在论文目录运行 `latexmk -pdf main.tex`，检查分页和宽表，再提交论文项目。

## 从 Overleaf 导出 arXiv 投稿包

1. 在论文项目中选择对应的主文件和 pdfLaTeX。保留主文件中的 `\pdfoutput=1` 和 `\usepackage{ernie-kit}`，方便 arXiv 的文件扫描器识别编译方式和本地样式。
2. 插图使用相对项目根目录的完整路径，如 `\includegraphics{figures/result.pdf}`。为让扫描器识别合作方标识，使用下面的 `partner-logos` 写法，替换原有的 `partner-logo` 设置或自动探测代码。只有一个标识时删除间距和第二张图。没有合作方时省略这项设置。

```tex
\ERNIEsetup{partner-logos={%
  \includegraphics[height=23.6pt]{logos/partner-a.png}\hspace{13pt}%
  \includegraphics[height=23.6pt]{logos/partner-b.png}}}
```

3. 在 Overleaf 中从头编译，检查首页、页眉和引用。选择 **Submit → arXiv → Download project ZIP with submission files**。使用 BibTeX 时，导出包会带有编译得到的 `.bbl`，无需手动添加。
4. 在 arXiv 的 **Review Files** 页面核对主文件、样式、图片及参考文献。若同时包含 `.bib` 和 `.bbl`，可以保留 `.bbl` 来使用 Overleaf 的参考文献，或让 arXiv 从完整的 `.bib` 重建。查看 arXiv 生成的 PDF，确认所有插图和引用正常。

## 发布前核对

检查姓名顺序、机构、角色、邮箱、日期和外链。长摘要或大团队请查看首页标题区是否完整，必要时缩短摘要或页眉。清除示例数据和未使用的合作方文件，重新编译并检查交叉引用。
