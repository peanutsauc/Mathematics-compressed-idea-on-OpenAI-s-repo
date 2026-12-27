"""Keep the runnable Lean module and its 24 source links in sync with Book.md."""
import argparse
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
BOOK = ROOT / "textbook" / "Book.md"
LEAN = ROOT / "lean" / "Seminar.lean"
HEADER = """import Std

/-!
# Tensor Geometry and Arithmetic Cohomology
Each numbered block comes from the matching lesson in textbook/Book.md.
Regenerate with python textbook/sync_lean.py --write.
These lemmas isolate the stated formal steps and examples.
-/

set_option warningAsError true

namespace Seminar

"""
LESSONS = [f"{x}.{y}" for x in range(1, 9) for y in range(1, 4)]
PAGE = re.compile(r"^### Lean (\d+\.\d+) / (.+?)\n(.*?)(?=^## |\Z)", re.M | re.S)
CODE = re.compile(r"^```lean\n(.*?)\n```$", re.M | re.S)
LINK = re.compile(r"^> \*\*Lean source\*\* .*?$", re.M)


def render(book):
    sections = re.findall(r"^## ([1-8]\.\d+) ", book, re.M)
    if sections != LESSONS or len(CODE.findall(book)) != len(LESSONS):
        raise ValueError("Expected one Lean block in each of the 24 numbered lessons")
    module = [HEADER]
    seen = []

    def extract(match):
        n, title, body = match.groups()
        seen.append(n)
        blocks = CODE.findall(body)
        if len(blocks) != 1 or len(LINK.findall(body)) != 1:
            raise ValueError(f"Check Lean listing and source link in {n}")
        code = blocks[0]
        for word in ("def", "theorem", "example"):
            if not re.search("^" + word + " ", code, re.M):
                raise ValueError(f"No {word} in {n}")
        if re.search(r"\b(sorry|admit|axiom|unsafe|native_decide)\b", code):
            raise ValueError(f"Unexpected proof shortcut in {n}")
        module.append(f"-- {n}  {title}\n")
        start = sum(s.count("\n") for s in module) + 1
        end = start + code.count("\n")
        module.append(code + "\n\n")
        link = (f"> **Lean source**  [Seminar.lean · lines {start}–{end}]"
                f"(../lean/Seminar.lean#L{start}-L{end})")
        return LINK.sub(link, match.group())

    result = PAGE.sub(extract, book)
    if seen != LESSONS:
        raise ValueError(f"Unexpected Lean section order {seen}")
    for n in LESSONS:
        section = book.split("## " + n + " ", 1)[1].split("\n## ", 1)[0]
        if not section.count("### Lean " + n + " / ") == 1:
            raise ValueError(f"Misplaced block in {n}")
    return result, "".join(module) + "end Seminar\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="update source links and module")
    args = parser.parse_args()
    original = BOOK.read_text(encoding="utf8")
    book, lean = render(original)
    if args.write:
        BOOK.write_text(book, encoding="utf8", newline="\n")
        LEAN.write_text(lean, encoding="utf8", newline="\n")
    elif book != original or lean != LEAN.read_text(encoding="utf8"):
        raise SystemExit("Source mismatch. Review edits, then run sync_lean.py --write")
    print(f"Book and Lean agree on {len(LESSONS)} lessons and their source links.")


if __name__ == "__main__":
    main()
