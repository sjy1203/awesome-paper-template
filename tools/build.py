#!/usr/bin/env python3
"""Compile every template, check the logs, render gallery previews and pack Overleaf-ready zips.

Usage: python3 tools/build.py [template ...]
Needs: TeX Live (pdflatex, bibtex, latexmk). PyMuPDF (pip install pymupdf) for the previews.
Builds main.tex and every variant-*.tex in each template folder, plus any extra examples named in EXTRA_TEX.
Outputs: gallery/<template>[--<variant>].png (page 1) and -p2.png (page 2), dist/<template>.zip
"""
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEMPLATES = ROOT / "templates"
SOURCE_SUFFIXES = {".tex", ".cls", ".sty", ".mplstyle", ".bib", ".bst", ".pdf", ".png", ".jpg", ".md"}
# more top-level examples to compile for the previews (they render as gallery/<template>--<stem>.png)
EXTRA_TEX = {"ernie-style": ["report.tex"]}


def sources(folder):
    for f in sorted(folder.iterdir()):
        built = f.suffix == ".pdf" and (f.stem == "main" or f.stem.startswith("variant-"))
        if f.is_file() and (f.suffix in SOURCE_SUFFIXES or f.name == "LICENSE") and not built:
            yield f


def build(name):
    src = TEMPLATES / name
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        for f in sources(src):
            shutil.copy(f, work / f.name)
        problems = []
        for tex in sorted(work.glob("*.tex")):
            if tex.name == "main.tex" or tex.name.startswith("variant-") or tex.name in EXTRA_TEX.get(name, []):
                problems += [f"{tex.stem}: {p}" for p in compile_one(work, tex.stem, name)]
        pack(src, name)
    return problems


def compile_one(work, stem, name):
    cmd = ["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error", f"{stem}.tex"]
    res = subprocess.run(cmd, cwd=work, capture_output=True, text=True)
    logf = work / f"{stem}.log"
    log = logf.read_text(errors="ignore") if logf.exists() else ""
    problems = []
    if res.returncode != 0:
        problems.append(f"latexmk exit {res.returncode}")
    problems += sorted(set(re.findall(r"^! .*$", log, re.M)))
    if re.search(r"There were undefined (references|citations)", log):
        problems.append("undefined references or citations")
    problems += sorted(set(re.findall(r"LaTeX Font Warning: .*", log)))
    overfull = len(re.findall(r"^Overfull \\hbox", log, re.M))
    if overfull:
        problems.append(f"{overfull} overfull hbox")
    pdf = work / f"{stem}.pdf"
    if pdf.exists():
        render(pdf, name if stem == "main" else f"{name}--{stem.removeprefix('variant-')}")
    return problems


def render(pdf, name):
    try:
        import pymupdf
    except ImportError:
        print("  (pymupdf not installed: previews skipped)")
        return
    out = ROOT / "gallery"
    out.mkdir(exist_ok=True)
    doc = pymupdf.open(pdf)
    doc[0].get_pixmap(dpi=130).save(out / f"{name}.png")
    if doc.page_count > 1:
        doc[1].get_pixmap(dpi=130).save(out / f"{name}-p2.png")


def pack(src, name):
    out = ROOT / "dist"
    out.mkdir(exist_ok=True)
    with zipfile.ZipFile(out / f"{name}.zip", "w", zipfile.ZIP_DEFLATED) as z:
        for f in sources(src):
            z.write(f, f.name)  # files at the zip root, so Overleaf finds main.tex


def main():
    names = sys.argv[1:] or sorted(p.name for p in TEMPLATES.iterdir() if (p / "main.tex").exists())
    failed = False
    for name in names:
        problems = build(name)
        print(f"{name}: {'OK' if not problems else '; '.join(problems)}")
        failed |= any("exit" in p or ": !" in p for p in problems)
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
