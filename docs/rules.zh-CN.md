# 用大厂样式之前

**简体中文** · [English](rules.md) · 引文核对于 2026-12-12

## 1. 投会议要用会议的样式文件

大厂样式只适合 arXiv 预印本和技术报告。投稿必须用会议自己的样式文件，并且匿名。

- NeurIPS 2026（[handbook](https://neurips.cc/Conferences/2026/MainTrackHandbook)）："You must format
  your submission using the LaTeX style file for that year. This includes a "preprint" option for
  non-anonymous preprints posted online. This is the only template we will accept …"
- ICLR 2027（[author guide](https://iclr.cc/Conferences/2027/AuthorGuidelines)）："Any paper where
  author identity is revealed in either the main text or the supplementary material will be desk rejected."
- ICML 2027（[instructions](https://icml.cc/Conferences/2027/AuthorInstructions)）："All submissions
  must be anonymized and follow the required format; otherwise, they will automatically be rejected."
- ACL（[formatting guide](https://acl-org.github.io/ACLPUB/formatting.html)）："No extra visual content
  (images, annotations, or other flair) may be added to the title box."

有些会议的样式带非匿名的预印本选项，可以直接发 arXiv：NeurIPS 的 `[preprint]`，COLM 从 2025 年起、ICML 从 2026 年起也有。
ICLR 只有给录用论文用的 `\iclrfinalcopy`，想用 ICLR 样式发预印本，需要自己删掉页眉那句。

## 2. logo 是商标

类文件上的许可只管代码，不管公司商标。CC BY 4.0 第 2(b)(2) 条："Patent and trademark rights are not
licensed under this Public License." 各家品牌规范也写得很明白：

- Google："Don’t imitate Google’s logo or visual identity (distinctive color combinations, graphic designs, product icons, or imagery associated with Google)."（[品牌规范](https://about.google/brand-resource-center/guidance)）
- NVIDIA："Do not mimic or imitate NVIDIA branding and visual style in your communication, even if you’re a partner or sponsored by NVIDIA."
  （[logo 使用规范](https://www.nvidia.com/en-us/about-nvidia/legal-info/logo-brand-usage/)）

只放自己单位的 logo，并按单位的品牌规范来。本仓库不含任何公司 logo，示例里画的是一个“YOUR LOGO”占位框。

## 3. 品牌字体

为了让 arXiv 能编译，有的源码把公司自己的字体一起打包上传了，字体文件里写着各自的声明：

- Meta 的 Optimistic："Copyright 2019-2021 Facebook. All rights reserved. This font may not be altered
  in any way without prior permission from Facebook."
- 字节的 ByteSans："Copyright © 2020 ByteDance GIP UED. All rights reserved."

不要把它们拷进自己的模板。TeX Live 自带的开源字体就能做出类似的效果：XCharter（DeepMind）、Palatino 克隆
`mathpazo` / `tgpagella` / `newpx`（DeepSeek、Qwen）、Latin Modern（NVIDIA，以及 Meta 的正文）、无衬线标题用
Inter 或 Source Sans。Ai2 就是把 Meta 的字体换成了开源的 Manrope。

## 4. 原始类文件的许可

| 文件 | 文件里写的许可 |
|---|---|
| DeepMind `deepmind.cls` / `googledeepmind.cls` / `google.cls` | CC BY-SA 4.0 |
| NVIDIA `nvidiatechreport.cls` | 保留了 DeepMind 的 CC BY-SA 4.0 声明，另加 NVIDIA 版权行 |
| Meta 在 facebookresearch/metapaired 里的 `fairmeta.cls` | MIT |
| kourgeorge `arxiv.sty` | MIT |
| ElegantPaper | LPPL 1.3c |
| DeepSeek、字节 Seed、MiniMax、小米、Ai2、Qwen 改过的 COLM 文件等 | 没有写 |

能下载到不等于可以随便用，没写许可的文件默认不授权复用。想要某家的样子，就从写明许可的文件出发（本仓库就是这么做的），
或者自己写。

## 5. 把残留清理干净

在已发表的报告里见过的：

- 选项里留着别家的名字和地址（MiniMax 的类文件里有 `Google DeepMind, 5 New Street Square, London EC4A 3TW`）
- 页眉里是另一篇论文的标题（`... Scaling Open-Source Language Models with Longtermism`）
- 模板默认值：`A Preprint`、`arXiv Template`（kourgeorge），`DOI:000000/11111`（PRIMEarxiv）
- 页眉日期用 `\today`，印出来的是编译那天：arXiv 会重新编译，7 月提交的报告可能显示 9 月的日期。日期请自己写死。
