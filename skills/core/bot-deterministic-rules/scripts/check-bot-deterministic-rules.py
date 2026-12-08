#!/usr/bin/env python3
"""Audit agent profile descriptions for bot-deterministic-rules coverage.

Usage:
  python3 check-bot-deterministic-rules.py [--agents-root PATH] [--json]

Exit 0 always (report only). Does not modify profiles.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

MARKER = "bot-deterministic-rules"
SKILL_LINE = (
    "共通ルールは [bot-deterministic-rules](sand-workflow:bot-deterministic-rules) に従う。"
)

# Soft signals that the description already encodes local deterministic rules
SIGNALS = {
    "approval": ("承認", "OKが必要", "OK が必要", "許可が必要"),
    "return_to": ("司令塔へ", "結果は", "返す"),
    "quiet": ("何もなければ", "何も送らない", "報告しない", "静かに"),
    "anti_job": ("やらない", "触らない", "扱わない", "待機中", "自分からは動かない"),
    "workplace": ("クラウドPC", "共有パソコン", "Mac mini", "手元"),
}


def load_agents(root: Path) -> list[dict]:
    rows = []
    for path in sorted(root.glob("*/profile.json")):
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as e:
            rows.append(
                {
                    "id": path.parent.name,
                    "name": path.parent.name,
                    "error": str(e),
                    "description": "",
                }
            )
            continue
        rows.append(
            {
                "id": path.parent.name,
                "name": data.get("name") or path.parent.name,
                "description": data.get("description") or "",
                "title": data.get("title") or "",
            }
        )
    return rows


def analyze(row: dict) -> dict:
    desc = row.get("description") or ""
    empty = not desc.strip()
    has_marker = MARKER in desc
    signals = {
        key: any(s in desc for s in needles) for key, needles in SIGNALS.items()
    }
    suggested = desc.rstrip()
    if empty:
        suggested = (
            f"役割：未設定。仕事は1つに絞ること。やらないことを明記すること。\n"
            f"{SKILL_LINE}"
        )
    elif not has_marker:
        suggested = f"{desc.rstrip()}\n{SKILL_LINE}"
    return {
        **row,
        "empty": empty,
        "has_marker": has_marker,
        "signals": signals,
        "needs_skill_line": not has_marker,
        "suggested_description": suggested if not has_marker else desc,
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--agents-root",
        default="/home/box/agent-data/agents",
        type=Path,
    )
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args()
    rows = [analyze(r) for r in load_agents(args.agents_root)]
    missing = [r for r in rows if r.get("needs_skill_line")]
    empty = [r for r in rows if r.get("empty")]
    if args.json:
        print(
            json.dumps(
                {
                    "marker": MARKER,
                    "skill_line": SKILL_LINE,
                    "total": len(rows),
                    "missing_marker": len(missing),
                    "empty_description": len(empty),
                    "agents": rows,
                },
                ensure_ascii=False,
                indent=2,
            )
        )
        return 0
    print(f"agents: {len(rows)}  missing skill line: {len(missing)}  empty: {len(empty)}")
    print(f"skill line to append:\n  {SKILL_LINE}\n")
    for r in rows:
        flags = []
        if r.get("empty"):
            flags.append("EMPTY")
        if r.get("needs_skill_line"):
            flags.append("NEED_SKILL")
        else:
            flags.append("OK")
        sig = ",".join(k for k, v in (r.get("signals") or {}).items() if v) or "-"
        print(f"- {r['name']} ({r['id'][:8]}…) [{' '.join(flags)}] signals={sig}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
