# Contributing

English · [简体中文](#参与贡献)

Corrections and additions are welcome through issues and pull requests.

- **Correct the family tree**: open an issue with the arXiv ID and the lines of the class file that show the problem.
- **Add a lab**: give the arXiv ID, the style file name and the lines that show where the file came from. Add the row to
  `docs/family-tree.md` and `docs/family-tree.zh-CN.md`. If it belongs in the figure, add it to `FAMILIES` in
  `tools/family_tree.py` and run `python3 tools/family_tree.py` (needs Playwright with Chromium and the fonts Inter,
  Noto Sans SC and JetBrains Mono).
- **Add a template or variant**: put it under `templates/`, keep the sample text in `content.tex`, and make
  `python3 tools/build.py` pass (needs TeX Live and `pip install pymupdf`). Commit the regenerated previews in
  `gallery/` with it.

Rules:

- Only public sources: arXiv source files, official repositories and published PDFs.
- No company logos and no proprietary fonts in a template. Every file states its licence, and a file derived from
  another keeps the licence of its source.
- English and Chinese pages say the same thing.
- The banner text is in `tools/banner.py`; edit it there and run `python3 tools/banner.py`.

## 参与贡献

欢迎通过 issue 和 pull request 指正或补充。

- **纠正族谱**：开 issue，附 arXiv 编号和类文件里能说明问题的那几行。
- **补充机构**：给出 arXiv 编号、样式文件名，以及能说明文件来源的那几行。在 `docs/family-tree.md` 和
  `docs/family-tree.zh-CN.md` 里各加一行。如果要画进族谱图，把它加进 `tools/family_tree.py` 的 `FAMILIES`，再运行
  `python3 tools/family_tree.py`（需要 Playwright 和 Chromium，以及 Inter、Noto Sans SC、JetBrains Mono 三种字体）。
- **新增模板或变体**：放在 `templates/` 下，示例正文写在 `content.tex`，确保 `python3 tools/build.py` 通过（需要
  TeX Live 和 `pip install pymupdf`），把重新生成的 `gallery/` 预览图一起提交。

规则：

- 只用公开来源：arXiv 源码、官方仓库和公开发布的 PDF。
- 模板里不放公司 logo，不用有版权的字体。每个文件写明许可，改自别人的文件沿用原来的许可。
- 中英文页面内容一致。
- 横幅上的文字在 `tools/banner.py` 里，改完运行 `python3 tools/banner.py`。
