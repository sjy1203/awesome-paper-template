# Get a lab's original class file

**English** · [简体中文](get-originals.zh-CN.md)

1. Open the paper's arXiv page and click **TeX Source** (under "Access Paper"), or download
   `https://arxiv.org/src/<arxiv-id>` directly. You get a `.tar.gz` (sometimes a single gzipped `.tex`).
2. Unpack it and look for `.cls` and `.sty` files next to the main `.tex`. The first 30 lines of a class
   file usually say what it is based on.
3. Or let the script do it:

   ```bash
   python3 tools/whose_template.py 2412.19437 2504.13914
   ```

   It saves the `.tex/.cls/.sty` files to `arxiv_src/<id>/`, prints the style files with their first
   comment lines, and lists the fingerprints it finds (DeepMind typo, Meta macros, Qwen header, ...).

Notes:

- Be polite to arXiv: one download at a time, a few seconds apart (the script waits 3 s).
- Some reports are PDF-only on arXiv (for example Cohere's Command A) or not on arXiv at all
  (ERNIE 4.5, openPangu-2.0); then only the PDF can be compared.
- Read the licence lines before reusing anything. See [rules.md](rules.md).
