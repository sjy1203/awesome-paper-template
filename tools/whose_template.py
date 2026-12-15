#!/usr/bin/env python3
"""Guess which template family an arXiv paper's LaTeX source comes from.

Usage:
    python3 tools/whose_template.py 2412.19437 [2504.13914 ...]
    python3 tools/whose_template.py path/to/unpacked_source_dir

Downloads https://arxiv.org/src/<id> (one request per paper, 3 s apart), lists the .cls/.sty files,
prints their first comment lines, and reports the fingerprints found. The files stay in
./arxiv_src/<id>/ for you to read. Licences differ per paper: check before reusing anything.
"""
import gzip
import io
import re
import sys
import tarfile
import time
import urllib.request
from pathlib import Path

FINGERPRINTS = [
    # (family, label, pattern)
    ("DeepMind", "DeepMind banner typo 'Pckage options and base class'", r"Pckage options and base class"),
    ("DeepMind", "DeepMind class comment 'no versioning; versioning does not work well with arxiv'",
     r"no versioning; versioning does not work well with arxiv"),
    ("DeepMind", "pipe caption separator (Figure 1 | ...)", r"DeclareCaptionLabelSeparator\{pipe\}"),
    ("DeepMind > DeepSeek", "line added in DeepSeek's copy ('% cite is blue')", r"allcolors=blue\]\{hyperref\}\s*% cite is blue"),
    ("DeepMind > DeepSeek", "DeepSeek's abstract font line", r"\\newcommand\{\\absfont\}\{\\linespread\{1\.2\}\\fontsize\{11\}\{12\}\\selectfont\}"),
    ("DeepMind > DeepSeek", "leftover DeepSeek LLM running head", r"Scaling Open-Source Language Models with Longtermism"),
    ("Meta", "Meta FAIR class header", r"A new style for FAIR pre-prints"),
    ("Meta", "Meta list macro \\addtolist", r"\\renewcommand\\addtolist\[5\]\[\]"),
    ("Meta", "Meta Date/Correspondence metadata macros", r"\\newcommand\\correspondence\[1\]"),
    ("Meta", "Meta brand font Optimistic", r"[Oo]ptimistic"),
    ("Meta > Ai2", "Ai2 class header", r"A style for AI2 pre-prints"),
    ("COLM", "COLM / NeurIPS-derived style header", r"Adapted by Hugo Larochelle from the NIPS stylefile"),
    ("COLM > Qwen", "Qwen's grey date header", r"\\rhead\{\\textcolor\[HTML\]\{4D4D4D\}"),
    ("COLM > Qwen", "Qwen logo file", r"qwen-logo"),
    ("arxiv-style", "kourgeorge/arxiv-style 'A Preprint' macros", r"\\newcommand\{\\headeright\}\{A Preprint\}"),
    ("NeurIPS", "NeurIPS style file", r"neurips_20\d\d"),
    ("ICML", "ICML style file", r"icml20\d\d"),
    ("ICLR", "ICLR style file", r"iclr20\d\d_conference"),
    ("ElegantPaper", "ElegantLaTeX ElegantPaper class", r"ElegantLaTeX Paper class"),
]


def fetch(arxiv_id, dest):
    dest.mkdir(parents=True, exist_ok=True)
    req = urllib.request.Request(f"https://arxiv.org/src/{arxiv_id}",
                                 headers={"User-Agent": "awesome-paper-template whose_template.py"})
    data = urllib.request.urlopen(req, timeout=300).read()
    try:
        with tarfile.open(fileobj=io.BytesIO(data)) as tar:
            for m in tar.getmembers():
                if m.isfile() and Path(m.name).suffix in {".tex", ".cls", ".sty"}:
                    out = dest / m.name.replace("/", "__")
                    out.write_bytes(tar.extractfile(m).read())
    except tarfile.ReadError:  # a single gzipped .tex file, or a PDF-only submission
        try:
            (dest / "main.tex").write_bytes(gzip.decompress(data))
        except OSError:
            print(f"  {arxiv_id}: no TeX source (PDF-only submission?)")
    time.sleep(3)
    return dest


def scan(folder):
    files = sorted(p for p in folder.rglob("*") if p.suffix in {".tex", ".cls", ".sty"})
    styles = [p for p in files if p.suffix in {".cls", ".sty"}]
    print(f"  style files: {', '.join(p.name for p in styles) or 'none'}")
    for p in styles:
        head = [l.strip() for l in p.read_text(errors="ignore").splitlines()[:40] if l.strip().startswith("%")]
        head = [l for l in head if len(l.strip("% ")) > 3][:4]
        if head:
            print(f"  {p.name}: " + " / ".join(head))
    hits = {}
    for p in files:
        text = p.read_text(errors="ignore")
        for fam, label, pat in FINGERPRINTS:
            if re.search(pat, text) or re.search(pat, p.name):
                hits.setdefault((fam, label), set()).add(p.name)
    if not hits:
        print("  no known fingerprint found")
    for (fam, label), names in sorted(hits.items()):
        print(f"  [{fam}] {label}  <- {', '.join(sorted(names))}")
    fams = {fam.split(" > ")[0] for fam, _ in hits}
    if fams:
        print(f"  => families: {', '.join(sorted(fams))}")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    for arg in sys.argv[1:]:
        print(arg)
        path = Path(arg)
        folder = path if path.is_dir() else fetch(arg, Path("arxiv_src") / arg)
        scan(folder)


if __name__ == "__main__":
    main()
