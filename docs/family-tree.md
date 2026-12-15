# Family tree of LLM report templates

**English** · [简体中文](family-tree.zh-CN.md) · As of 2026-12-12

Most arXiv papers are uploaded as LaTeX source, and `https://arxiv.org/src/<id>` returns it,
including the lab's `.cls` / `.sty` files. We downloaded the sources of 50+ LLM papers and technical reports and
compared their class files line by line. An edge below means "this file was edited from that file".
Unless marked *page only*, each edge is backed by shared code, shared comments or shared mistakes in
the files themselves. Only NVIDIA names its source in the class header (Microsoft's class mentions Qwen in a comment);
the rest is inferred from the code.

**How lines are counted.** Split a file into lines, strip leading and trailing whitespace, drop empty
lines, keep comments, and take the set of distinct lines. "Shares N lines" means the size of the
intersection of two such sets.

## 1. The DeepMind class

| Lab | Papers checked (arXiv) | File | Evidence |
|---|---|---|---|
| DeepMind | Acme 2006.00979 (2020), Gopher 2112.11446, Chinchilla 2203.15556 | `deepmind.cls` v0.31 | Header: "Basic style file for DeepMind open-access papers, internal reports, and unpublished papers", "v0.1, December 2018 - Initial version for testing", licence CC BY-SA 4.0. The 2020 copy has no `options and base class` banner; Gopher's (2021) has it, misspelled `Pckage` |
| Google DeepMind | Gemma 3 2503.19786, Gemma 4 2607.02770, RecurrentGemma 2404.07839 | `googledeepmind.cls` v0.4 | "v0.4, Sept 2023 - Update to Google DeepMind unit"; Gemma 3 and Gemma 4 ship the same file (same MD5) |
| Google | Gemini 2.5 2507.06261 | `google.cls` v0.5 | "v0.5, March 2025 - Allow for more logos"; options `google` / `gdm` / `gr`; the first version whose banner spells `Package` correctly |
| DeepSeek | DeepSeek LLM 2401.02954, V3 2412.19437, V4 2606.19348, R1 2501.12948 | `deepseek.cls` (from the 2021–22 `deepmind.cls`) | Same comments as the DeepMind class (`% no versioning; versioning does not work well with arxiv.`, the `Pckage` typo); LLM, V3 and V4 are byte-identical, R1 differs by one character; Palatino (`mathpazo`) instead of Charter; an unprinted running head `DeepSeek LLM: Scaling Open-Source Language Models with Longtermism`; DeepSeek LLM's `main.tex` keeps `% \renewcommand{\today}{2021-12-08}`, the date line of Gopher's `main.tex` |
| NVIDIA | Nemotron-H 2504.03624, Nemotron Nano 2 2508.14444 | `nvidiatechreport.cls` (from the 2023+ `googledeepmind.cls`) | Header: "modified from Arxiv RecurrentGemma Tech report", "based on Google DeepMind's style file", "v0.5, Aug 2024 - Modified for unofficial NVIDIA Tech Report", CC BY-SA 4.0 lines kept; Latin Modern; title in `OliveGreen` |
| MiniMax | MiniMax-M1 2506.13585 (M4 2612.11484: same page, *page only*) | `minimax.cls` (from the 2023+ `googledeepmind.cls`) | Header removed, comments and typo kept; the `address` option still prints `Google DeepMind, 5 New Street Square, London EC4A 3TW` |

**Second generation, edited from DeepSeek's copy.** DeepSeek's file has 40 lines that appear in none
of the five DeepMind versions above. How many of those 40 lines each file contains:

| Lab | Paper (arXiv) | File | DeepSeek-only lines | Other evidence |
|---|---|---|---|---|
| Xiaomi MiMo | MiMo 2505.07608, MiMo-V2.6 2610.11959 | `xiaomi.cls` | 18 | `Xiaomi, Confidential. Internal Only.`; XCharter again; caption format `{\textbf{#1 #2}} #3` from Meta's class |
| Kuaishou KwaiKAT | KAT-V1 2507.08297, KAT-Coder-V2.5 2607.05471 | `kwaipilot.cls` | 32 | Unprinted running head `kwaipilot LLM: Scaling Open-Source Language Models with Longtermism` |
| StepFun | Step 3.5 Flash 2602.10604 | `step3p5_turbo_2026.cls` | 26 | `\ProvidesClass{openreasonerzero}`, copyright `Open Reasoner Zero`: the class of Open-Reasoner-Zero (StepFun and Tsinghua, arXiv 2503.24290, 2025-03) |
| MiniMax | (for comparison) | `minimax.cls` | 0 | edited from the DeepMind class directly |
| NVIDIA | (for comparison) | `nvidiatechreport.cls` | 1 | the one shared line is a commented `% \RequirePackage{XCharter}` |

## 2. The Meta class

| Lab | Papers checked (arXiv) | File | Evidence |
|---|---|---|---|
| Meta FAIR / MSL | Llama 3 2407.21783, V-JEPA 2 2506.09985 | `fairmeta.cls` | Header: "A new style for FAIR pre-prints", "Version: 1.1"; colours `metablue 0064E0`, `metabg F1F4F7`, `metafg 1C2B33`; headings in the bundled Optimistic font; logo top left in Llama 3, bottom right in most other Meta papers from July 2024 on; `\date` and `\correspondence` built on `\metadata`. Meta publishes an MIT copy without the font in [facebookresearch/metapaired](https://github.com/facebookresearch/metapaired) |
| ByteDance Seed | Seed1.5-Thinking 2504.13914, DAPO 2503.14476 | `bytedance_seed.cls` (v0.9.4 per its readme) | Meta's `\addtolist`, `\nm`, TTF loading via `\pdfmapline`; `\metadata` renamed `\checkdata`; first line is DeepMind's `%%======== Pckage options and base class ========`; bundles the ByteSans font; Chinese readme: "citation使用“[1]” ,而不是“ Li etal , 2025”, 和其他大厂模板对齐。" |
| Tsinghua College of AI | survey 2605.09965v1 | `bytedance_seed.cls` (not renamed) | Ships Seed's class, fonts and `seed_logo.png`; v3 switched to `tmlr.sty`. The GitHub template JiazheWei/PRLab-template (Nanjing University) says it is a fork of this file |
| Ai2 | OLMo 2 2501.00656, Tülu 3 2411.15124, Olmo 3 2512.13961 | `ai2style/ai2.cls` | Header "A style for AI2 pre-prints", "Version: 1.1" in Meta's layout; Meta's font line kept as a comment `% % \pdfmapline{+optimistic ...}`; `ai2foreground 1C2B33` = Meta's `metafg`; Manrope font (OFL) |
| Hugging Face (multimodal team) | SmolVLM 2504.05299, FineVision 2510.17269 | `hfstyle/hf.cls` | `ai2.cls` with names swapped: links still use `ai2accent`; a colour named `hfyellow` is defined as `000000` |
| Ant Group (Ling) | Ling 2.0 2510.22115, Ling & Ring 2.6 2606.15079 | `gtech.cls` | `\definecolor{gtechblue}{HTML}{0064E0}`, Meta's background `F1F4F7` left as a comment and replaced by `e6f6ff`; logo anchored `south east`, as in most Meta papers since mid-2024. The panel is there from Ring-lite (2506.14731, 2025-06); March 2025 reports (2503.05139, 2503.17793) used a different layout (*page only*) |

## 3. Qwen's edited COLM style

COLM is the Conference on Language Modeling. Its official 2024 style file is at
[COLM-org/Template](https://github.com/COLM-org/Template) (branch `2024`). Qwen's
`colm2024_conference.sty` has 89 lines that are not in the official file (logo and grey ISO date in
the header, A4 geometry, `datetime2`, icon-link macros, the anonymous-author block commented out).

| Lab | Paper (arXiv) | Of Qwen's 89 lines | Other evidence |
|---|---|---|---|
| Qwen | Qwen2.5 2412.15115, Qwen3 2505.09388, Qwen3.5-Omni 2604.15804 | 89 | main file is still called `colm2024_conference.tex` |
| Tongyi | Tongyi DeepResearch 2510.24701 | 82 | adds a purple outlined abstract box |
| rednote hi lab | dots.llm1 2506.05767 | 82 | a commented-out line still loads `./logo/qwen-logo.pdf`, identical to line 109 of Qwen's files |
| Kuaishou Keye | Keye-VL 2.0 2606.10651 | 78 | logo and links swapped |
| Tencent Hunyuan | Hunyuan-A13B 2609.27284 | 65 | the 2024 Hunyuan-Large report used NeurIPS 2023 instead |
| Baidu ERNIE | ERNIE 5.0 2602.04705 | 61 | title area is a Meta-style `tcolorbox` panel, macro also named `\mymaketitle`; red and blue band on top |
| Microsoft AI Frontiers | Phi-4-reasoning-vision 2603.03975 | 12 | `aifrontiers.sty`: 86 of its 90 lines are in Qwen's file (74 from the COLM original, 12 Qwen edits); the separate `aifrontiers.cls` (dated 2025/05/15, v2.0) says `% Fonts similar to Qwen/Palatino look` |

Two ERNIE templates come with this repository: `qwen-style/variant-ernie.tex` reproduces the ERNIE 5.0 report cover (a two-colour band over a rounded panel) on `qwenstyle.cls`, and `templates/ernie-style` is a personal-optimised ERNIE template. Neither is the class file from the ERNIE 5.0 arXiv source above.

## 4. Open-source preprint templates

[kourgeorge/arxiv-style](https://github.com/kourgeorge/arxiv-style) is a NeurIPS-derived preprint
style (MIT, about 1.6k stars). Its tell is the `A Preprint` line under the title.

| Lab | Paper (arXiv) | What changed |
|---|---|---|
| Kimi | k1.5 2501.12599, K2 2507.20534 (K3 2607.24653 *page only*) | `\headeright` and `\undertitle` set to Technical Report; logo before the title; blue links |
| Meituan LongCat | LongCat-Flash-Thinking-2601 2601.16725 | `longcat_style.sty`: the two thick title rules replaced by a logo and a 1 pt rule (`% 左上角图片和横线`) |
| Huawei Pangu | Pangu Ultra 2504.07866 | Pangu logo added to the header; the July 2026 openPangu-2.0 report uses a NeurIPS-like page (*page only*) |

Baichuan-M3 (2602.06570) uses another community template,
[ElegantLaTeX/ElegantPaper](https://github.com/ElegantLaTeX/ElegantPaper) (LPPL 1.3c, about 1.5k stars).

## 5. Official conference styles, used as is

| Lab | Paper (arXiv) | Style |
|---|---|---|
| Zhipu GLM | GLM-4.5 2508.06471 (GLM-5 2602.15763 *page only*) | `neurips_2023` `[preprint]` |
| Tencent Hunyuan (2024) | Hunyuan-Large 2411.02265 | `neurips_2023` `[preprint]` |
| Mistral | Magistral 2506.10910, Ministral 3 2601.08584 | `neurips_2025` `[preprint]`; the same banner image (46,095 bytes, same MD5) in four reports from 2024-10 to 2026-03 |
| Hugging Face (SmolLM team) | SmolLM2 2502.02737 | `icml2025`, with an `arxiv` option the authors added (the official kit has none) |
| Anthropic (arXiv papers) | Alignment faking 2412.14093 | `iclr2024_conference`, links in `#B86046` |

## 6. No fixed LaTeX brand class

| Lab | What we found |
|---|---|
| OpenAI | gpt-oss model card 2508.10925 is a plain `article`, and so is the GPT-5.5 system card (2026-04); from the GPT-5.6 system card (2026-07-09) on, cards have an OpenAI Sans cover and PDF metadata `LaTeX via Pandoc` |
| Anthropic system cards | exported from Google Docs (PDF producer `Skia/PDF m155 Google Docs Renderer`), Lora and Poppins fonts |
| Apple | AFM Tech Report 2025 2507.13575: layout written inline in `main.tex` (Helvetica headings, 124 pt side margins) |
| Cohere | its own `cohere.cls`, header "code by E. A. Farina latex.guru" (Tiny Aya 2603.11510) |
| Google Research | Titans 2501.00663: the authors' own Libertine layout, not the DeepMind class |

## 7. Universities

Of 28 first pages from 21 university and institute teams (mostly 2025–26): 14 use a conference
style, 7 a lab-branded style, 5 look like an industry lab's report, 2 something else. Looking like a
lab is a page comparison; none of these groups says where its template came from. Examples: SJTU
GAIR's OctoThinker (DeepMind-like), Fudan OpenMOSS's MOSS-VL (Seed-like accent colour), NYU's
Cambrian-S (DeepSeek-like). In 2026 several university labs published templates on GitHub that state
their source: DeepMind-based (CUHK-Shenzhen, Mila, NC State, University of Hull), Meta-based (UT Austin,
NJU LINK, a Princeton lab), Seed-based (NJU PRLab).

## Check a paper yourself

```bash
python3 tools/whose_template.py <arxiv-id>
```

It downloads the source, lists the style files with their first comment lines, and reports the
fingerprints above. Corrections are welcome: open an issue with the arXiv ID and the lines.
