# 下载某家的原始类文件

**简体中文** · [English](get-originals.md)

1. 打开论文的 arXiv 页面，点 **TeX Source**（在 “Access Paper” 下面），或者直接下载
   `https://arxiv.org/src/<arXiv 编号>`。下载到的是 `.tar.gz`（有时是单个 gzip 压缩的 `.tex`）。
2. 解压，在主 `.tex` 旁边找 `.cls` 和 `.sty` 文件。类文件开头三十行一般会写它基于什么。
3. 也可以用脚本：

   ```bash
   python3 tools/whose_template.py 2412.19437 2504.13914
   ```

   脚本把 `.tex/.cls/.sty` 存到 `arxiv_src/<编号>/`，列出样式文件和开头的注释，并报告找到的“指纹”
   （DeepMind 的错字、Meta 的宏、Qwen 的页眉等）。

注意：

- 对 arXiv 客气一点：一次下一个，间隔几秒（脚本会等 3 秒）。
- 有的报告在 arXiv 上只有 PDF（比如 Cohere 的 Command A），有的根本不在 arXiv 上（文心 4.5、openPangu-2.0），
  这时只能比对 PDF。
- 复用任何文件之前先看许可声明，见 [rules.zh-CN.md](rules.zh-CN.md)。
