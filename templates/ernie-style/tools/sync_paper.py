#!/usr/bin/env python3
"""Compare or update the shared ERNIE files of a local research paper."""

import argparse
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOGOS = ("logos/ernie.pdf", "logos/ernie.png")


def check_entry(paper):
    if paper == ROOT:
        raise ValueError("Choose a paper directory separate from the template.")
    preamble = (paper / "main.tex").read_text(encoding="utf-8")
    preamble = re.sub(r"(?<!\\)%[^\n]*", "", preamble).split(r"\begin{document}", 1)[0]
    decl = re.search(r"\\documentclass\s*\[([^\]]*)\]\s*\{ernie\}", preamble)
    options = set(map(str.strip, decl[1].split(","))) if decl else set()
    if "conference" not in options or "report" in options:
        raise ValueError(r"Use \documentclass[conference]{ernie} in main.tex first.")
    if (paper / "ernie.sty").exists() or re.search(
        r"\\usepackage\s*(?:\[[^\]]*\]\s*)?\{ernie\}", preamble
    ):
        raise ValueError("Remove the legacy ernie.sty and its import after migrating the paper.")


def sync(paper, apply):
    check_entry(paper)
    # This repository ships no logo; the paper's own logos stay untouched unless the template has one.
    logos = [name for name in LOGOS if (ROOT / name).is_file()]
    if logos and (paper / "logos").is_symlink():
        raise ValueError("The paper's logos directory is a symlink.")
    for name in LOGOS:
        if logos and name not in logos and (paper / name).exists():
            raise ValueError(f"Review the extra logo {name} in the paper before syncing.")

    changed = []
    for name in ["ernie.cls", "ernie-kit.sty", *logos]:
        src, dst = ROOT / name, paper / name
        if dst.is_symlink() or (dst.exists() and not dst.is_file()):
            raise ValueError(f"Expected a regular file for {name}.")
        contents = src.read_bytes()
        if not dst.exists() or dst.read_bytes() != contents:
            changed.append(name)

    if changed and not apply:
        print("Missing or different files:", ", ".join(changed))
        return 1
    for name in changed:
        dst = paper / name
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / name, dst)
        if dst.read_bytes() != (ROOT / name).read_bytes():
            raise OSError(f"Verification failed for {name}.")
        print("Updated", name)
    print("OK  Research paper uses the same class and style kit" + (" and logo." if logos else "."))
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("paper", type=Path, help="Paper directory containing main.tex")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="Check without writing (default)")
    mode.add_argument("--apply", action="store_true", help="Replace only shared template files")
    args = parser.parse_args()
    try:
        return sync(args.paper.resolve(), args.apply)
    except (OSError, ValueError) as exc:
        print(f"Cannot sync paper. {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
