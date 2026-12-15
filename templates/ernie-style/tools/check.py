#!/usr/bin/env python3
"""Compile the template in every supported configuration and report errors and layout warnings.

    python3 tools/check.py            # all cases
    python3 tools/check.py amsthm     # cases whose name contains "amsthm"

Needs TeX Live with latexmk. Each case is built in a temporary copy of the project, so the project
folder stays clean. Exit status 1 if any case has an error, an overfull box or an unresolved reference.
"""
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FILES = ["ernie.cls", "ernie-kit.sty", "ernie.mplstyle", "main.tex", "manual.tex", "variant-conference.tex",
         "variant-collaboration.tex", "authors.tex", "authors-collaboration.tex"]
TITLE = "\\title{ERNIE Research Paper Template: A worked example of sequence batching}"


def preamble(text):
    """Add lines right after \\documentclass."""
    return lambda s: re.sub(r"(\\documentclass(\[[^\]]*\])?\{ernie\}\n)", lambda m: m.group(1) + text + "\n", s, count=1)


def replace(old, new):
    def edit(s):
        assert old in s, f"case setup: {old[:40]!r} not found"
        return s.replace(old, new, 1)
    return edit


def chain(*edits):
    def edit(s):
        for e in edits:
            s = e(s)
        return s
    return edit


CASES = [
    ("report", "main.tex", None),
    ("conference", "main.tex", replace("\\documentclass{ernie}", "\\documentclass[conference]{ernie}")),
    ("pagella", "main.tex", replace("\\documentclass{ernie}", "\\documentclass[pagella]{ernie}")),
    ("conference-toc-backrefs", "main.tex", replace("\\documentclass{ernie}", "\\documentclass[conference,toc,backrefs]{ernie}")),
    ("joint-authors", "main.tex", replace("\\input{authors}", "\\input{authors-collaboration}")),
    ("amsthm", "main.tex", chain(preamble("\\usepackage{amsthm}\n\\newtheorem{theorem}{Theorem}"),
        replace("\\subsection{Interpreting the counts}",
                "\\begin{theorem}Sorting never increases padding.\\end{theorem}\n\\begin{proof}By exchange.\\end{proof}\n"
                "\\subsection{Interpreting the counts}"))),
    ("algorithm2e", "main.tex", preamble("\\usepackage[ruled]{algorithm2e}")),
    ("algorithm-algpseudocode", "main.tex", preamble("\\usepackage{algorithm}\n\\usepackage{algpseudocode}")),
    ("noalgorithm", "main.tex", chain(replace("\\documentclass{ernie}", "\\documentclass[noalgorithm]{ernie}"),
                                     preamble("\\usepackage{algorithm}"))),
    ("title-line-break", "main.tex", replace(TITLE, TITLE.replace("Template: A", "Template:\\\\ A"))),
    ("numeric-citations", "main.tex", preamble("\\setcitestyle{numbers,square}")),
    ("common-packages", "main.tex", preamble("\\usepackage{cleveref}\n\\usepackage{subcaption}\n\\usepackage{enumitem}\n"
                                              "\\usepackage{siunitx}\n\\usepackage{multirow}\n\\usepackage{listings}")),
    ("tagged-pdf", "main.tex", replace("% \\DocumentMetadata{", "\\DocumentMetadata{")),
    ("manual", "manual.tex", None),
]
# ernie-kit.sty on its own, as inside a conference template
KIT_ONLY = r"""\documentclass{article}
\usepackage{booktabs}
\usepackage{pgfplots}
\pgfplotsset{compat=1.18}
\usepackage{ernie-kit}
\begin{document}
\begin{tabular}{lrr}\toprule \thd{Model} & \thd{A} & \thd{B}\\ \midrule
Model A & 74.0 & \second{60.4}\\ \ernierow ERNIE-X & \best{78.3}\,\up{5.2} & \best{63.8}\,\down{0.4}\\ \bottomrule\end{tabular}

\begin{tikzpicture}\begin{axis}[ernie bars, symbolic x coords={A,B}]
\addplot coordinates {(A,78.3) (B,63.8)};\addplot coordinates {(A,74.0) (B,60.4)};\end{axis}\end{tikzpicture}

\ERNIEcontributorgroup{Contributors}{Grace Hopper, Alan Turing, Ada Lovelace}
\ERNIEcontributors[2]
\end{document}
"""
PROBLEMS = re.compile(r"^(!.*|Overfull \\[hv]box.*|LaTeX Warning: (Reference|Citation|Hyper reference).*undefined.*|"
                      r"Package natbib Warning: Citation.*undefined.*|LaTeX Font Warning: Font shape.*undefined.*)$", re.M)


def run(name, main, edit, workdir):
    d = workdir / name
    d.mkdir()
    for f in FILES:
        src = ROOT / f
        (shutil.copytree if src.is_dir() else shutil.copy)(src, d / f)
    if (ROOT / "logos").is_dir():
        shutil.copytree(ROOT / "logos", d / "logos")
    if name == "kit-only":
        (d / main).write_text(KIT_ONLY)
    elif edit:
        (d / main).write_text(edit((d / main).read_text()))
    r = subprocess.run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error", main],
                       cwd=d, capture_output=True, text=True, timeout=600)
    log_file = d / Path(main).with_suffix(".log")
    log = log_file.read_text(errors="replace") if log_file.exists() else ""
    problems = sorted(set(m.group(0)[:120] for m in PROBLEMS.finditer(log)))
    tags = log.count("Package tagpdf Warning")
    ok = r.returncode == 0 and not problems
    note = f"  ({tags} tagging warnings)" if tags else ""
    print(f"{'OK  ' if ok else 'FAIL'} {name}{note}")
    for p in problems[:5]:
        print("       " + p)
    return ok


def main():
    pattern = sys.argv[1] if len(sys.argv) > 1 else ""
    cases = CASES + [("kit-only", "kit.tex", None)]
    with tempfile.TemporaryDirectory(prefix="ernie-check-") as tmp:
        results = [run(n, m, e, Path(tmp)) for n, m, e in cases if pattern in n]
    print(f"{sum(results)}/{len(results)} cases passed")
    sys.exit(0 if all(results) else 1)


if __name__ == "__main__":
    main()
