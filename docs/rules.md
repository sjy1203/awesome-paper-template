# Before you use a lab's look

**English** · [简体中文](rules.zh-CN.md) · Quotes checked 2026-12-12

## 1. Conference submissions need the conference's style file

Lab templates are for arXiv preprints and technical reports. Submissions have to use the venue's own
style file and be anonymous.

- NeurIPS 2026 ([handbook](https://neurips.cc/Conferences/2026/MainTrackHandbook)): "You must format
  your submission using the LaTeX style file for that year. This includes a "preprint" option for
  non-anonymous preprints posted online. This is the only template we will accept …"
- ICLR 2027 ([author guide](https://iclr.cc/Conferences/2027/AuthorGuidelines)): "Any paper where
  author identity is revealed in either the main text or the supplementary material will be desk rejected."
- ICML 2027 ([instructions](https://icml.cc/Conferences/2027/AuthorInstructions)): "All submissions
  must be anonymized and follow the required format; otherwise, they will automatically be rejected."
- ACL ([formatting guide](https://acl-org.github.io/ACLPUB/formatting.html)): "No extra visual content
  (images, annotations, or other flair) may be added to the title box."

Some venue styles have a non-anonymous preprint option you can use on arXiv: NeurIPS `[preprint]`,
COLM from 2025 and ICML from 2026. ICLR only has `\iclrfinalcopy` for accepted papers, so for an ICLR-style
preprint you remove the header line yourself.

## 2. Logos are trademarks

A licence on a class file covers the code, not the company's marks. CC BY 4.0 §2(b)(2): "Patent and
trademark rights are not licensed under this Public License." Brand rules are explicit:

- Google: "Don’t imitate Google’s logo or visual identity (distinctive color combinations, graphic designs, product icons, or imagery associated with Google)." ([brand guidance](https://about.google/brand-resource-center/guidance))
- NVIDIA: "Do not mimic or imitate NVIDIA branding and visual style in your communication, even if you’re a partner or sponsored by NVIDIA."
  ([logo and brand usage](https://www.nvidia.com/en-us/about-nvidia/legal-info/logo-brand-usage/))

Use your own institution's logo, following its brand guidelines. This repository includes no company
logo; the samples draw a "YOUR LOGO" placeholder.

## 3. Brand fonts

Some arXiv sources ship a company's own font so that arXiv can compile the paper. The files carry
their own notices:

- Meta's Optimistic: "Copyright 2019-2021 Facebook. All rights reserved. This font may not be altered
  in any way without prior permission from Facebook."
- ByteDance's ByteSans: "Copyright © 2020 ByteDance GIP UED. All rights reserved."

Do not copy them into your template. Open fonts that ship with TeX Live give the same kind of look:
XCharter (DeepMind), Palatino clones `mathpazo` / `tgpagella` / `newpx` (DeepSeek, Qwen), Latin Modern
(NVIDIA, Meta's body text), Inter or Source Sans for a sans title. Ai2 replaced Meta's font with the
open-source Manrope.

## 4. Licences of the original class files

| File | Licence stated in the file |
|---|---|
| DeepMind `deepmind.cls` / `googledeepmind.cls` / `google.cls` | CC BY-SA 4.0 |
| NVIDIA `nvidiatechreport.cls` | DeepMind's CC BY-SA 4.0 lines kept, plus an NVIDIA copyright line |
| Meta `fairmeta.cls` in facebookresearch/metapaired | MIT |
| kourgeorge `arxiv.sty` | MIT |
| ElegantPaper | LPPL 1.3c |
| DeepSeek, ByteDance Seed, MiniMax, Xiaomi, Ai2, Qwen's edited COLM file, and others | none stated |

A file with no licence is not free to reuse just because it is downloadable. If you want a lab's look,
start from one of the licensed files (as this repository does) or write your own.

## 5. Clean out the leftovers

Things we found in published reports:

- other labs' names and addresses left in options (`Google DeepMind, 5 New Street Square, London EC4A 3TW` in MiniMax's class)
- running heads with another paper's title (`... Scaling Open-Source Language Models with Longtermism`)
- template defaults: `A Preprint`, `arXiv Template` (kourgeorge), `DOI:000000/11111` (PRIMEarxiv)
- a header date made with `\today`, which shows the compile date: arXiv recompiles, so a report
  submitted in July can show a September date. Write the date yourself.
