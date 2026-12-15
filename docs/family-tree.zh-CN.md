# 大模型技术报告模板族谱

**简体中文** · [English](family-tree.md) · 信息截至 2026-12-12

arXiv 上的论文大多是以 LaTeX 源码上传的，访问 `https://arxiv.org/src/<编号>` 就能下载，里面包括各家的
`.cls` / `.sty` 文件。我们下载了 50 多篇大模型论文和技术报告的源码，把类文件逐行对比。下文的“A → B”表示“B 的文件是在
A 的文件上改出来的”。除了标注“只看了页面”的条目，每条关系都有文件里相同的代码、相同的注释或相同的错误作证据。
只有 NVIDIA 在类文件开头写明了来源（微软的类文件在注释里提到 Qwen），其余都是从代码推断的。

**行数怎么算：** 把文件按行切开，去掉首尾空白和空行，注释行保留，取不重复的行。“有 N 行相同”指两个文件的行集合的交集大小。

## 1. DeepMind 的类文件

| 机构 | 核对过的论文（arXiv） | 文件 | 证据 |
|---|---|---|---|
| DeepMind | Acme 2006.00979（2020）、Gopher 2112.11446、Chinchilla 2203.15556 | `deepmind.cls` v0.31 | 文件头：“Basic style file for DeepMind open-access papers, internal reports, and unpublished papers”、“v0.1, December 2018 - Initial version for testing”，许可 CC BY-SA 4.0。2020 年那份还没有 `options and base class` 这行注释，2021 年 Gopher 那份有了，拼成了 `Pckage` |
| Google DeepMind | Gemma 3 2503.19786、Gemma 4 2607.02770、RecurrentGemma 2404.07839 | `googledeepmind.cls` v0.4 | “v0.4, Sept 2023 - Update to Google DeepMind unit”；Gemma 3 和 Gemma 4 的文件完全相同（MD5 一致） |
| Google | Gemini 2.5 2507.06261 | `google.cls` v0.5 | “v0.5, March 2025 - Allow for more logos”；选项 `google` / `gdm` / `gr`；这一版把那行注释改成了 `Package` |
| DeepSeek | DeepSeek LLM 2401.02954、V3 2412.19437、V4 2606.19348、R1 2501.12948 | `deepseek.cls`（来自 2021–22 年的 `deepmind.cls`） | 注释和 DeepMind 的一样（`% no versioning; versioning does not work well with arxiv.`、`Pckage` 错字）；LLM、V3、V4 三份逐字节相同，R1 差一个字符；正文字体从 Charter 换成 Palatino（`mathpazo`）；留着一行不打印的页眉 `DeepSeek LLM: Scaling Open-Source Language Models with Longtermism`；DeepSeek LLM 的 `main.tex` 里还有 `% \renewcommand{\today}{2021-12-08}`，这是 Gopher 的 `main.tex` 里的日期行 |
| NVIDIA | Nemotron-H 2504.03624、Nemotron Nano 2 2508.14444 | `nvidiatechreport.cls`（来自 2023 年后的 `googledeepmind.cls`） | 文件头写着“modified from Arxiv RecurrentGemma Tech report”“based on Google DeepMind's style file”“v0.5, Aug 2024 - Modified for unofficial NVIDIA Tech Report”，保留了 CC BY-SA 4.0 声明；Latin Modern 字体；标题用 `OliveGreen` |
| MiniMax | MiniMax-M1 2506.13585（M4 2612.11484 页面一样，只看了页面） | `minimax.cls`（来自 2023 年后的 `googledeepmind.cls`） | 删了文件头，注释和错字都在；`address` 选项印出来的还是 `Google DeepMind, 5 New Street Square, London EC4A 3TW` |

**第二代：在 DeepSeek 版上改。** DeepSeek 的文件里有 40 行，在上面 5 个 DeepMind 版本里都没有。各家文件含其中几行：

| 机构 | 论文（arXiv） | 文件 | DeepSeek 独有的行 | 其他证据 |
|---|---|---|---|---|
| 小米 MiMo | MiMo 2505.07608、MiMo-V2.6 2610.11959 | `xiaomi.cls` | 18 | `Xiaomi, Confidential. Internal Only.`；字体换回 XCharter；图注格式 `{\textbf{#1 #2}} #3` 来自 Meta 的类文件 |
| 快手 KwaiKAT | KAT-V1 2507.08297、KAT-Coder-V2.5 2607.05471 | `kwaipilot.cls` | 32 | 不打印的页眉写着 `kwaipilot LLM: Scaling Open-Source Language Models with Longtermism` |
| 阶跃 | Step 3.5 Flash 2602.10604 | `step3p5_turbo_2026.cls` | 26 | `\ProvidesClass{openreasonerzero}`，版权行写 `Open Reasoner Zero`：来自阶跃和清华 2025 年 3 月的 Open-Reasoner-Zero 项目（arXiv 2503.24290） |
| MiniMax | （对照） | `minimax.cls` | 0 | 直接从 DeepMind 版改 |
| NVIDIA | （对照） | `nvidiatechreport.cls` | 1 | 唯一相同的是一行注释掉的 `% \RequirePackage{XCharter}` |

## 2. Meta 的类文件

| 机构 | 核对过的论文（arXiv） | 文件 | 证据 |
|---|---|---|---|
| Meta FAIR / MSL | Llama 3 2407.21783、V-JEPA 2 2506.09985 | `fairmeta.cls` | 文件头：“A new style for FAIR pre-prints”“Version: 1.1”；颜色 `metablue 0064E0`、`metabg F1F4F7`、`metafg 1C2B33`；标题用打包在源码里的 Optimistic 字体；logo 在 Llama 3 里放左上，2024 年 7 月以后的其他 Meta 论文多放右下；`\date`、`\correspondence` 建在 `\metadata` 上。Meta 在 [facebookresearch/metapaired](https://github.com/facebookresearch/metapaired) 里公开了一份不带字体的 MIT 版本 |
| 字节 Seed | Seed1.5-Thinking 2504.13914、DAPO 2503.14476 | `bytedance_seed.cls`（readme 写 v0.9.4） | 用的是 Meta 的 `\addtolist`、`\nm` 和 `\pdfmapline` 加载 TTF 字体的写法，`\metadata` 改名为 `\checkdata`；第一行是 DeepMind 的 `%%======== Pckage options and base class ========`；打包了 ByteSans 字体；中文 readme 写着“citation使用“[1]” ,而不是“ Li etal , 2025”, 和其他大厂模板对齐。” |
| 清华 AI 学院 | 综述 2605.09965v1 | `bytedance_seed.cls`（未改名） | 带着 Seed 的类文件、字体和 `seed_logo.png`；v3 改用了 `tmlr.sty`。GitHub 上南京大学的 JiazheWei/PRLab-template 注明是从这份文件 fork 的 |
| Ai2 | OLMo 2 2501.00656、Tülu 3 2411.15124、Olmo 3 2512.13961 | `ai2style/ai2.cls` | 文件头 “A style for AI2 pre-prints”“Version: 1.1”，格式和 Meta 的一样；Meta 的字体那行留成了注释 `% % \pdfmapline{+optimistic ...}`；`ai2foreground 1C2B33` 就是 Meta 的 `metafg`；字体换成开源的 Manrope |
| Hugging Face（多模态团队） | SmolVLM 2504.05299、FineVision 2510.17269 | `hfstyle/hf.cls` | 把 `ai2.cls` 改了名：链接色还叫 `ai2accent`；叫 `hfyellow` 的颜色定义成了 `000000` |
| 蚂蚁百灵 | Ling 2.0 2510.22115、Ling & Ring 2.6 2606.15079 | `gtech.cls` | `\definecolor{gtechblue}{HTML}{0064E0}`；Meta 的底色 `F1F4F7` 留成注释，换成 `e6f6ff`；logo 放在右下（`south east`），和 2024 年年中以后多数 Meta 论文一样。从 2025 年 6 月的 Ring-lite（2506.14731）起就是这个框，3 月的两篇（2503.05139、2503.17793）还是另一种样式（只看了页面） |

## 3. Qwen 改过的 COLM 模板

COLM 是语言模型方向的学术会议（Conference on Language Modeling），官方 2024 样式文件在
[COLM-org/Template](https://github.com/COLM-org/Template)（`2024` 分支）。Qwen 的 `colm2024_conference.sty`
里有 89 行是官方文件里没有的（页眉的 logo 和灰色 ISO 日期、A4 版心、`datetime2`、图标链接宏，匿名作者那段被注释掉）。

| 机构 | 论文（arXiv） | 含 Qwen 那 89 行中的几行 | 其他证据 |
|---|---|---|---|
| Qwen | Qwen2.5 2412.15115、Qwen3 2505.09388、Qwen3.5-Omni 2604.15804 | 89 | 主文件还叫 `colm2024_conference.tex` |
| 通义 | Tongyi DeepResearch 2510.24701 | 82 | 加了紫色描边的摘要框 |
| 小红书 hi lab | dots.llm1 2506.05767 | 82 | 有一行注释掉的代码还在加载 `./logo/qwen-logo.pdf`，和 Qwen 文件的第 109 行一模一样 |
| 快手 Keye | Keye-VL 2.0 2606.10651 | 78 | 换了 logo 和链接 |
| 腾讯混元 | Hunyuan-A13B 2609.27284 | 65 | 2024 年的 Hunyuan-Large 用的是 NeurIPS 2023 样式 |
| 百度文心 | ERNIE 5.0 2602.04705 | 61 | 标题区是 Meta 式的 `tcolorbox` 圆角框，宏名同样叫 `\mymaketitle`；顶上加了红蓝色带 |
| 微软 AI Frontiers | Phi-4-reasoning-vision 2603.03975 | 12 | `aifrontiers.sty` 的 90 行里 86 行在 Qwen 的文件里（74 行来自 COLM 原版，12 行是 Qwen 的改动）；另写的 `aifrontiers.cls`（文件里写的是 2025/05/15 的 v2.0）注释写着 `% Fonts similar to Qwen/Palatino look` |

本仓库带两个 ERNIE 模板：`qwen-style/variant-ernie.tex` 在 `qwenstyle.cls` 上复刻了 ERNIE 5.0 报告的封面（色带加圆角面板），`templates/ernie-style` 是个人优化版的 ERNIE 模板。两者都不是上面 ERNIE 5.0 arXiv 源码里的那份类文件。

## 4. 开源预印本模板

[kourgeorge/arxiv-style](https://github.com/kourgeorge/arxiv-style) 是从 NeurIPS 样式改出来的预印本模板
（MIT 许可，约 1.6k 星），标志是标题下面那行 `A Preprint`。

| 机构 | 论文（arXiv） | 改了什么 |
|---|---|---|
| Kimi | k1.5 2501.12599、K2 2507.20534（K3 2607.24653 只看了页面） | `\headeright` 和 `\undertitle` 改成 Technical Report；标题前加 logo；链接改成蓝色 |
| 美团 LongCat | LongCat-Flash-Thinking-2601 2601.16725 | `longcat_style.sty`：标题上下两条粗线换成 logo 加一条 1pt 细线（注释写着 `% 左上角图片和横线`） |
| 华为盘古 | Pangu Ultra 2504.07866 | 页眉加了盘古 logo；2026 年 7 月的 openPangu-2.0 报告换成了 NeurIPS 式页面（只看了页面） |

百川 Baichuan-M3（2602.06570）用的是另一个社区模板
[ElegantLaTeX/ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper)（LPPL 1.3c，约 1.5k 星）。

## 5. 直接用会议官方样式

| 机构 | 论文（arXiv） | 样式 |
|---|---|---|
| 智谱 GLM | GLM-4.5 2508.06471（GLM-5 2602.15763 只看了页面） | `neurips_2023` `[preprint]` |
| 腾讯混元（2024） | Hunyuan-Large 2411.02265 | `neurips_2023` `[preprint]` |
| Mistral | Magistral 2506.10910、Ministral 3 2601.08584 | `neurips_2025` `[preprint]`；2024-10 到 2026-03 的四篇报告用同一张横幅图（46,095 字节，MD5 相同） |
| Hugging Face（SmolLM 团队） | SmolLM2 2502.02737 | `icml2025`，作者自己加了个 `arxiv` 选项（官方版没有） |
| Anthropic（arXiv 论文） | Alignment faking 2412.14093 | `iclr2024_conference`，链接色 `#B86046` |

## 6. 没有固定 LaTeX 品牌模板的

| 机构 | 查到的情况 |
|---|---|
| OpenAI | gpt-oss 模型卡 2508.10925 和 GPT-5.5 系统卡（2026-04）都是默认 `article`；从 GPT-5.6 系统卡（2026-07-09）起改用 OpenAI Sans 大字封面，PDF 属性写着 `LaTeX via Pandoc` |
| Anthropic 系统卡 | 从 Google Docs 导出（PDF 生成器 `Skia/PDF m155 Google Docs Renderer`），字体 Lora 和 Poppins |
| 苹果 | AFM Tech Report 2025 2507.13575：版式直接写在 `main.tex` 导言区（Helvetica 标题，左右页边距各 124pt） |
| Cohere | 有自己的 `cohere.cls`，文件头写着 “code by E. A. Farina latex.guru”（Tiny Aya 2603.11510） |
| Google Research | Titans 2501.00663：作者自己的 Libertine 版式，不是 DeepMind 的类文件 |

## 7. 高校

看了 21 个高校和研究机构团队的 28 份论文首页（多为 2025–26 年）：14 份用会议样式，7 份用实验室自己的品牌样式，
5 份长得像某家大厂的报告，2 份是其他情况。“像谁”是比对页面得出的，这些实验室都没说过模板来源。例子：上交 GAIR 的
OctoThinker（像 DeepMind）、复旦 OpenMOSS 的 MOSS-VL（强调色和字节 Seed 相同）、纽约大学的 Cambrian-S（像 DeepSeek）。
2026 年 GitHub 上出现了一批写明来源的高校实验室模板：照 DeepMind 的有港中深、Mila、NC State、英国赫尔大学；
照 Meta 的有 UT Austin、南大 LINK、普林斯顿的一个实验室；照字节 Seed 的有南大 PRLab。

## 自己查一篇

```bash
python3 tools/whose_template.py <arXiv 编号>
```

脚本会下载源码，列出样式文件和它们开头的注释，并报告上面这些“指纹”。发现错误欢迎提 issue，附上 arXiv 编号和对应的代码行。
