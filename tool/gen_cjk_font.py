#!/usr/bin/env python3
"""Subset the Noto Sans CJK SC font to the glyphs Funme actually renders.

The Flutter web engine (CanvasKit) has no system font access: every glyph that
is not in a bundled font is downloaded from `fonts.gstatic.com` at runtime,
which is unreachable for many players. Bundling a full CJK font would add tens
of megabytes, so this tool keeps only the characters that appear in the app's
Dart sources and ARB catalogs (plus printable ASCII and a few punctuation
marks that are composed at runtime).

Usage:

    python3 tool/gen_cjk_font.py path/to/NotoSansCJKsc-Regular.otf --out assets/fonts/FunmeSans-Regular.otf
    python3 tool/gen_cjk_font.py path/to/NotoSansCJKsc-Bold.otf    --out assets/fonts/FunmeSans-Bold.otf

The source font is Noto Sans CJK SC (SIL Open Font License 1.1); download it
from https://github.com/googlefonts/noto-cjk/raw/main/Sans/OTF/
SimplifiedChinese/NotoSansCJKsc-Bold.otf. Requires `fonttools`.

Run this again whenever new UI copy is added, otherwise the new characters fall
back to the network font.
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE_GLOBS = ("lib/**/*.dart", "lib/**/*.arb")

# Printable ASCII covers digits, Latin copy and the date/score strings that are
# formatted at runtime. The extra punctuation is composed outside the catalogs
# (breadcrumbs, math signs, records UI) and would otherwise hit the network.
EXTRA = "！？：；，。、（）【】《》“”‘’…—·～￥×÷±≤≥≠→←↑↓✓✕★☆●○◆◇▶⌫⚡"


def collect_characters() -> str:
    chars: set[str] = {chr(c) for c in range(0x20, 0x7F)}
    chars.update(EXTRA)
    files = sorted(p for pattern in SOURCE_GLOBS for p in ROOT.glob(pattern))
    if not files:
        sys.exit(f"no sources matched {SOURCE_GLOBS} under {ROOT}")
    for path in files:
        chars.update(path.read_text(encoding="utf-8"))
    # Drop control characters and anything the font cannot possibly contain.
    return "".join(sorted(c for c in chars if ord(c) >= 0x20 and ord(c) != 0x7F))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path, help="NotoSansCJKsc-Bold.otf")
    parser.add_argument("--out", type=Path, default=ROOT / "assets/fonts/FunmeSans-Bold.otf")
    parser.add_argument("--text-file", type=Path,
                        default=ROOT / "assets/fonts/charset.txt",
                        help="character set the subset is built from; committed so "
                             "test/core/font_coverage_test.dart can guard it")
    args = parser.parse_args()

    text = collect_characters()
    args.text_file.parent.mkdir(parents=True, exist_ok=True)
    args.text_file.write_text(text, encoding="utf-8")

    if shutil.which("pyftsubset") is None:
        sys.exit("pyftsubset not found; install fonttools (python3 -m pip install fonttools)")
    args.out.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        "pyftsubset",
        str(args.source),
        f"--text-file={args.text_file}",
        f"--output-file={args.out}",
        "--layout-features=kern,liga",
        "--name-IDs=1,2,3,4,5,6",
        "--drop-tables+=DSIG",
        "--no-hinting",
        "--desubroutinize",
        "--recommended-glyphs",
        "--notdef-outline",
    ]
    subprocess.run(cmd, check=True)

    size = args.out.stat().st_size
    shown = args.out.resolve().relative_to(ROOT) if args.out.is_absolute() else args.out
    print(f"{len(text)} characters -> {shown} ({size / 1024:.0f} KB)")


if __name__ == "__main__":
    main()
