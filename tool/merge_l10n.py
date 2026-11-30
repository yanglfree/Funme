#!/usr/bin/env python3
"""Merge localization fragments into the ARB files.

Fragments live in tool/l10n_fragments/*.json and use this shape:

    {
      "keyName": {
        "en": "English text",
        "zh": "简体中文",
        "description": "optional metadata",
        "placeholders": {"count": {"type": "int"}}
      }
    }

English is the template locale; Simplified Chinese is the anchor translation.
Other locales keep their existing translations and fall back to English for new
keys, which are listed in tool/l10n_fragments/missing_<locale>.txt.
"""

from __future__ import annotations

import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
L10N = ROOT / "lib" / "l10n"
FRAGMENTS = ROOT / "tool" / "l10n_fragments"
LOCALES = ["en", "zh", "zh_Hant", "ja", "ko"]
ANCHORS = {"en", "zh"}
METADATA_KEYS = ("description", "placeholders", "context")


def load_fragments() -> dict[str, dict]:
    merged: dict[str, dict] = {}
    origin: dict[str, str] = {}
    for path in sorted(FRAGMENTS.glob("*.json")):
        data = json.loads(path.read_text())
        if not isinstance(data, dict):
            sys.exit(f"{path}: expected a JSON object")
        for key, value in data.items():
            if key.startswith("@") or key == "@@locale":
                sys.exit(f"{path}: do not put ARB metadata keys in fragments: {key}")
            if key in merged:
                sys.exit(f"duplicate key {key!r} in {origin[key]} and {path}")
            if not isinstance(value, dict) or "en" not in value or "zh" not in value:
                sys.exit(f"{path}: {key!r} needs both en and zh values")
            merged[key] = value
            origin[key] = str(path)
    return merged


def arb_entry(key: str, value: dict, locale: str) -> tuple[str, object, dict | None]:
    text = value[locale]
    meta = {k: value[k] for k in METADATA_KEYS if k in value}
    return key, text, meta or None


def write_template(merged: dict[str, dict]) -> None:
    for locale in ANCHORS:
        out: dict[str, object] = {"@@locale": locale}
        for key, value in merged.items():
            _, text, meta = arb_entry(key, value, locale)
            out[key] = text
            if meta:
                out["@" + key] = meta
        (L10N / f"app_{locale}.arb").write_text(
            json.dumps(out, ensure_ascii=False, indent=2) + "\n"
        )


def write_translation(merged: dict[str, dict], locale: str) -> None:
    path = L10N / f"app_{locale}.arb"
    existing: dict = {}
    if path.exists():
        existing = json.loads(path.read_text())
    out: dict[str, object] = {"@@locale": locale}
    missing: list[str] = []
    for key, value in merged.items():
        if key in existing and isinstance(existing[key], str):
            out[key] = existing[key]
        else:
            out[key] = value["en"]
            missing.append(key)
    path.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n")
    report = FRAGMENTS / f"missing_{locale}.txt"
    if missing:
        report.write_text("\n".join(missing) + "\n")
        print(f"{locale}: {len(missing)} untranslated keys -> {report.name}")
    elif report.exists():
        report.unlink()
    print(f"{locale}: {len(merged) - len(missing)}/{len(merged)} translated")


def main() -> None:
    merged = load_fragments()
    if not merged:
        sys.exit("no fragments found")
    write_template(merged)
    for locale in LOCALES:
        if locale not in ANCHORS:
            write_translation(merged, locale)
    print(f"merged {len(merged)} keys into {len(LOCALES)} locales")


if __name__ == "__main__":
    main()
