#!/usr/bin/env python3
"""Inject build/commit date and latest change summary into simulations/index.html."""

from __future__ import annotations

import argparse
from datetime import datetime
import html
from pathlib import Path
import re
import subprocess
import sys

try:
    from zoneinfo import ZoneInfo
except ImportError:
    ZoneInfo = None  # type: ignore[assignment]


DEFAULT_NOTE = "Aktuelle Version des Skripts und der Simulationen."


def run_git(*args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        ["git", *args],
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )


def get_commit_date() -> str:
    res = run_git("log", "-1", "--format=%ct")
    if res.returncode == 0 and res.stdout.strip().isdigit():
        ts = int(res.stdout.strip())
    else:
        ts = int(datetime.now().timestamp())

    if ZoneInfo is not None:
        try:
            dt = datetime.fromtimestamp(ts, tz=ZoneInfo("Europe/Berlin"))
            return dt.strftime("%d.%m.%Y")
        except Exception:
            pass
    return datetime.fromtimestamp(ts).strftime("%d.%m.%Y")


def parse_current_changes(changelog_path: Path) -> str:
    if not changelog_path.is_file():
        return ""
    lines = changelog_path.read_text(encoding="utf-8").splitlines()
    in_section = False
    items: list[str] = []
    for raw in lines:
        line = raw.strip()
        if re.match(r"^##\s+Aktuelle\s+Änderungen\b", line):
            in_section = True
            continue
        if in_section:
            if line.startswith("## "):
                break
            m = re.match(r"^[-*]\s+(.+)$", line)
            if m:
                text = m.group(1).strip()
                if text:
                    items.append(text)
    return " · ".join(items)


def commit_exists(rev: str) -> bool:
    if not rev or re.fullmatch(r"0+", rev):
        return False
    res = run_git("cat-file", "-e", f"{rev}^{{commit}}")
    return res.returncode == 0


def changelog_updated_in_push(before: str, changelog_path: Path) -> bool:
    rel = changelog_path.as_posix()
    if commit_exists(before):
        res = run_git("diff", "--name-only", before, "HEAD", "--", rel)
        if res.returncode == 0:
            return bool(res.stdout.strip())
    if commit_exists("HEAD~1"):
        res = run_git("diff", "--name-only", "HEAD~1", "HEAD", "--", rel)
        if res.returncode == 0:
            return bool(res.stdout.strip())
    return True


def resolve_note(changelog_path: Path, before: str, event: str) -> tuple[str, str]:
    parsed = parse_current_changes(changelog_path)
    if event in ("workflow_dispatch", "local"):
        if parsed:
            return parsed, "CHANGELOG.md"
    else:
        if parsed and changelog_updated_in_push(before, changelog_path):
            return parsed, "CHANGELOG.md"

    subject = run_git("log", "-1", "--format=%s")
    if subject.returncode == 0 and subject.stdout.strip():
        return subject.stdout.strip(), "git commit"
    return DEFAULT_NOTE, "default"


def replace_marker(content: str, marker: str, inner_html: str) -> tuple[str, bool]:
    pattern = re.compile(
        rf"<!--{re.escape(marker)}-->.*?<!--/{re.escape(marker)}-->",
        re.DOTALL,
    )
    if not pattern.search(content):
        return content, False
    updated = pattern.sub(
        lambda _: f"<!--{marker}-->{inner_html}<!--/{marker}-->",
        content,
        count=1,
    )
    return updated, True


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", required=True, help="HTML file to update")
    parser.add_argument("--changelog", default="CHANGELOG.md", help="Path to CHANGELOG.md")
    parser.add_argument("--before", default="", help="Previous commit SHA from push event")
    parser.add_argument("--event", default="push", help="Trigger event name")
    args = parser.parse_args()

    target = Path(args.target)
    if not target.is_file():
        print(f"Error: target HTML file not found: {target}", file=sys.stderr)
        return 1

    changelog_path = Path(args.changelog)
    date_str = get_commit_date()
    note, source = resolve_note(changelog_path, args.before.strip(), args.event.strip())

    html_text = target.read_text(encoding="utf-8")
    html_text, ok_date = replace_marker(html_text, "BUILD_DATE", f"Stand: {date_str}")
    html_text, ok_note = replace_marker(html_text, "LATEST_CHANGE", html.escape(note))

    if not ok_date or not ok_note:
        missing = [
            name
            for name, ok in (("BUILD_DATE", ok_date), ("LATEST_CHANGE", ok_note))
            if not ok
        ]
        print(f"Error: missing marker(s) in {target}: {', '.join(missing)}", file=sys.stderr)
        return 1

    target.write_text(html_text, encoding="utf-8")
    print(f"Updated {target}: date='Stand: {date_str}', source={source}, note='{note}'")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
