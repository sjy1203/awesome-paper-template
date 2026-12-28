#!/usr/bin/env python3
"""Compile the template in every supported configuration and report errors and layout warnings.

    python3 tools/check.py            # all cases
    python3 tools/check.py amsthm     # cases whose name contains "amsthm"

Needs TeX Live with latexmk. Each case is built in a temporary copy of the project, so the project
folder stays clean. Exit status 1 if any case has an error, an overfull box or an unresolved reference.
"""
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FILES = ["ernie.cls", "ernie-kit.sty", "ernie.mplstyle"] + sorted(p.name for p in ROOT.glob("*.tex"))
OPTIONAL_DIRS = ["logos", "figures"]  # copied when present; this repository ships neither
CLASS = r"\\documentclass(?:\[[^\]\n]*\])?\{ernie\}"


def write_png(path):
    """Write a 1x1 white PNG where a case needs a graphic this repository does not ship."""
    def chunk(tag, data):
        return (struct.pack(">I", len(data)) + tag + data
                + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff))
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(b"\x89PNG\r\n\x1a\n"
                     + chunk(b"IHDR", struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0))
                     + chunk(b"IDAT", zlib.compress(b"\x00\xff\xff\xff"))
                     + chunk(b"IEND", b""))


def active(pattern, transform):
    """Only edit a command that starts a line, never an example inside a comment."""
    command = re.compile(r"^[ \t]*" + pattern, re.M)

    def edit(s):
        result, count = command.subn(lambda m: transform(m.group()), s)
        assert count == 1, f"case setup: expected one active {pattern}, found {count}"
        return result
    return edit


def documentclass(options=""):
    opts = f"[{options}]" if options else ""
    return active(CLASS, lambda _: r"\documentclass" + opts + "{ernie}")


def preamble(text):
    """Add lines right after the active class declaration."""
    return active(CLASS + r"[^\n]*", lambda line: line + "\n" + text)


def title(text):
    return active(r"\\title\{.*\}", lambda _: r"\title{" + text + "}")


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


# Exercise ties, zero scores, an alternate axis and different comparison sets.
SCORES = r"""\ERNIEcoverbenchmarks[1000]{Model A}{%
  \ERNIEbenchmark{Tie}{890.50}{810,890.50,782}
  \ERNIEbenchmark{Second place}{702.25}{1000,590.40}
  \ERNIEbenchmark{Lower bound}{0}{1000}
  \ERNIEbenchmark{Upper bound}{1000}{0}
}{Scores in a test comparison.}"""
ONE_PAGE = replace(r"\end{titlepanel}", r"""\end{titlepanel}
\ifnum\value{page}=2\else\errmessage{Expected a one-page cover}\fi""")


# The third level should fill a second contents page. Hiding it should restore one page.
TOC_SAMPLE = r"""\end{titlepanel}
\section{Evaluation}\label{sample-start}
\subsection{Benchmark results}
\subsubsection{Comparing several models on long sequences with a shared evaluation protocol and a fixed inference budget}
""" + "".join(r"\subsubsection{Task " + str(i) + "}\n" for i in range(1, 46)) + r"""
\appendix
\section{Scoring rules}
\end{document}"""


def contents_case(depth):
    return chain(documentclass("report"), preamble(r"\setcounter{tocdepth}{2}" if depth == 2 else ""),
                 lambda s: s.split(r"\end{titlepanel}", 1)[0] + TOC_SAMPLE)


# A decimal in the lead must not end it early. Details stay out of the lists.
CAPTION_SAMPLE = r"""\clearpage
\begin{figure}[H]
\centering\rule{40pt}{8pt}
\ERNIEcaption{Padding drops to 12.5\% in the sorted batch.}{Supplementary details.}
\label{fig:test-caption}
\end{figure}
\begin{table}[H]
\ERNIEcaption{Empty detail test.}{}
\centering\begin{tabular}{lr}Tokens & 14\end{tabular}
\end{table}
See Figure~\ref{fig:test-caption}.
\listoffigures
\listoftables
\end{document}"""


# Apply each configuration to the active class regardless of the example selected in main.tex.
CASES = [
    ("report", "main.tex", documentclass()),
    ("conference", "main.tex", documentclass("conference")),
    ("pagella", "main.tex", documentclass("report,pagella")),
    ("times", "main.tex", documentclass("report,times")),
    ("conference-toc-backrefs", "main.tex", documentclass("conference,toc,backrefs")),
    ("joint-authors", "main.tex", chain(documentclass("conference"),
        active(r"\\input\{authors(?:-collaboration)?\}", lambda _: r"\input{authors-collaboration}"))),
    ("conference-explicit-logos", "main.tex", chain(documentclass("conference"), preamble(r"""
\ERNIEsetup{partner-logos={%
  \includegraphics[height=12pt]{logos/ernie.png}\hspace{8pt}%
  \includegraphics[height=12pt]{logos/ernie.png}}}
\makeatletter
\AtBeginDocument{%
  \ifdim\wd\erniepartnerbox>0pt\else\errmessage{Partner logos missing}\fi
  \ifx\ernieshort\@empty\else\errmessage{Unexpected running title override}\fi
  \ifx\ernieproject\@empty\else\errmessage{Unexpected project link}\fi
  \ifx\erniecode\@empty\else\errmessage{Unexpected code link}\fi
  \ifx\ernieversion\@empty\else\errmessage{Unexpected version}\fi}
\makeatother"""))),
    ("report-notoc", "main.tex", documentclass("report,notoc")),
    ("report-full-logo", "main.tex", chain(documentclass("report"),
        preamble(r"\ERNIEsetup{report-logo=full,motif=false}"))),
    ("report-joint", "main.tex", chain(documentclass("report"),
        active(r"\\input\{authors(?:-collaboration)?\}", lambda _: r"\input{authors-collaboration}"),
        preamble(r"\ERNIEsetup{version={v1.0},date={4 February 2026}}"))),
    ("report-short-title", "main.tex", chain(documentclass("report"), title("ERNIE 5.0"))),
    ("report-long-title", "main.tex", chain(documentclass("report"),
        title("ERNIE Models for Efficient Multimodal Reasoning Across Languages and Long Contexts: "
              "Pretraining, post-training and evaluation"))),
    ("report-long-abstract", "main.tex", chain(documentclass("report,notoc"),
        title("ERNIE Models for Efficient Multimodal Reasoning Across Languages and Long Contexts: "
              "Pretraining, post-training and evaluation"),
        replace(r"\end{abstract}", "Pairing sequences of similar length reduces the number of padding positions. " * 24
                + r"\end{abstract}"),
        ONE_PAGE)),
    ("report-other-title", "main.tex", chain(documentclass("report"),
        title("Sequence Batching: Measuring padding costs"))),
    ("amsthm", "main.tex", chain(preamble("\\usepackage{amsthm}\n\\newtheorem{theorem}{Theorem}"),
        replace("\\end{document}",
                "\\begin{theorem}Sorting never increases padding.\\end{theorem}\n\\begin{proof}By exchange.\\end{proof}\n"
                "\\end{document}"))),
    ("algorithm2e", "main.tex", preamble("\\usepackage[ruled]{algorithm2e}")),
    ("algorithm-algpseudocode", "main.tex", preamble("\\usepackage{algorithm}\n\\usepackage{algpseudocode}")),
    ("noalgorithm", "main.tex", chain(documentclass("noalgorithm"), preamble("\\usepackage{algorithm}"))),
    ("title-line-break", "main.tex", chain(documentclass("report"),
        title(r"ERNIE Research Paper Template:\\ A worked example of sequence batching"))),
    ("numeric-citations", "main.tex", preamble("\\setcitestyle{numbers,square}")),
    ("common-packages", "main.tex", preamble("\\usepackage{cleveref}\n\\usepackage{subcaption}\n\\usepackage{enumitem}\n"
                                              "\\usepackage{siunitx}\n\\usepackage{multirow}\n\\usepackage{listings}")),
    ("tagged-pdf", "main.tex", chain(documentclass("report"), replace("% \\DocumentMetadata{", "\\DocumentMetadata{"))),
    ("report-score-scale", "main.tex", chain(documentclass("report,notoc"), preamble(SCORES), ONE_PAGE)),
    ("report-score-long", "report.tex", chain(documentclass("report,notoc"),
        replace(r"\end{abstract}", "We compare all five models on a common set of language tasks. " * 14
                + r"\end{abstract}"), ONE_PAGE)),
    ("report-score-tagged", "report.tex", replace("% \\DocumentMetadata{", "\\DocumentMetadata{")),
    ("manual", "manual.tex", None),
    ("caption-lists", "main.tex", replace(r"\end{document}", CAPTION_SAMPLE)),
    ("toc-three-levels", "report.tex", contents_case(3)),
    ("toc-two-levels", "report.tex", contents_case(2)),
]
CASES.append(("report-example", "report.tex", None))

# ernie-kit.sty on its own, as inside a conference template
KIT_ONLY = r"""\documentclass{article}
\usepackage{booktabs}
\usepackage{pgfplots}
\pgfplotsset{compat=1.18}
\usepackage{ernie-kit}
\begin{document}
\begin{table}
\ERNIEcaption{Example scores.}{Higher scores are better.}
\begin{tabular}{lrr}\toprule \thd{Model} & \thd{A} & \thd{B}\\ \midrule
Model A & 74.0 & \second{60.4}\\ \ernierow ERNIE-X & \best{78.3}\,\up{5.2} & \best{63.8}\,\down{0.4}\\ \bottomrule\end{tabular}
\end{table}

\begin{tikzpicture}\begin{axis}[ernie bars, symbolic x coords={A,B}]
\addplot coordinates {(A,78.3) (B,63.8)};\addplot coordinates {(A,74.0) (B,60.4)};\end{axis}\end{tikzpicture}

\ERNIEcontributorgroup{Contributors}{Grace Hopper, Alan Turing, Ada Lovelace}
\ERNIEcontributors[2]
\end{document}
"""
PROBLEMS = re.compile(r"^(!.*|pdfTeX warning: .*pop empty color page stack.*|LaTeX Warning: Label .*multiply defined.*|"
                      r"Overfull \\[hv]box.*|LaTeX Warning: (Reference|Citation|Hyper reference).*undefined.*|"
                      r"Package natbib Warning: Citation.*undefined.*|LaTeX Font Warning: Font shape.*undefined.*)$", re.M)


def run(name, main, edit, workdir):
    d = workdir / name
    d.mkdir()
    for f in FILES:
        shutil.copy(ROOT / f, d / f)
    for name_dir in OPTIONAL_DIRS:
        if (ROOT / name_dir).is_dir():
            shutil.copytree(ROOT / name_dir, d / name_dir)
    if name == "conference-explicit-logos" and not (d / "logos/ernie.png").exists():
        write_png(d / "logos/ernie.png")  # the case's explicit logo; this repository ships none
    if name == "kit-only":
        (d / main).write_text(KIT_ONLY)
    elif edit:
        (d / main).write_text(edit((d / main).read_text()))
    r = subprocess.run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error", main],
                       cwd=d, capture_output=True, text=True, timeout=600)
    log_file = d / Path(main).with_suffix(".log")
    log = log_file.read_text(errors="replace") if log_file.exists() else ""
    problems = sorted(set(m.group(0)[:120] for m in PROBLEMS.finditer(log)))
    if name in ("toc-three-levels", "toc-two-levels"):
        aux = d / Path(main).with_suffix(".aux")
        expected = "4" if name == "toc-three-levels" else "3"
        if not aux.exists() or (r"\newlabel{sample-start}{{1}{" + expected + "}") not in aux.read_text():
            problems.append(f"Expected the first section on page {expected}")
    if name == "caption-lists":
        for suffix, lead in ((".lof", "in the sorted batch."), (".lot", "Empty detail test.")):
            path = d / Path(main).with_suffix(suffix)
            entries = path.read_text() if path.exists() else ""
            if lead not in entries or "Supplementary details" in entries:
                problems.append(f"Expected only the caption lead in {suffix}")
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
