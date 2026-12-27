#!/usr/bin/env python3
"""Count the entries in each week pack and rewrite the README table from them.

The table in README.md is generated, never typed. An entry is a line that opens
with a bold marker and a full stop, like `**C12.**`, which is how every fact in
every pack starts.

    python3 docs/sources/build-index.py            # rewrite the table
    python3 docs/sources/build-index.py --check    # exit 1 if the README has drifted
"""

import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
README = HERE / "README.md"

ENTRY = re.compile(r"^\*\*[A-Z]\d+\.\*\*", re.MULTILINE)
ROW = re.compile(r"^(\| (\d{2}) \| (week-\d{2}\.md) \| )(\d+)( \|.*)$", re.MULTILINE)
TOTAL = re.compile(r"^\*\*Total: (\d+) entries\.\*\*$", re.MULTILINE)


def counts():
    out = {}
    for path in sorted(HERE.glob("week-*.md")):
        out[path.name] = len(ENTRY.findall(path.read_text(encoding="utf-8")))
    return out


def build(text, per_file):
    def row(m):
        name = m.group(3)
        if name not in per_file:
            raise SystemExit(f"README names {name}, which does not exist")
        return f"{m.group(1)}{per_file[name]}{m.group(5)}"

    new, rows = ROW.subn(row, text)
    if rows == 0:
        raise SystemExit("no table rows matched; the table shape changed")
    total = sum(int(ROW.match(line).group(4)) for line in new.splitlines() if ROW.match(line))
    if not TOTAL.search(new):
        raise SystemExit("no '**Total: N entries.**' line to update")
    new = TOTAL.sub(f"**Total: {total} entries.**", new)
    return new, total


def main():
    per_file = counts()
    old = README.read_text(encoding="utf-8")
    new, total = build(old, per_file)
    if "--check" in sys.argv:
        if new != old:
            print("README has drifted from the files; run build-index.py", file=sys.stderr)
            return 1
        print(f"in step: {total} entries over {len(per_file)} files")
        return 0
    README.write_text(new, encoding="utf-8")
    for name, n in per_file.items():
        print(f"{n:4d}  {name}")
    print(f"{total:4d}  total")
    return 0


if __name__ == "__main__":
    sys.exit(main())
