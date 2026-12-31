"""Check pinned source locations and regenerate the guide to the 29 Results names.

Usage: python audit.py /path/to/gln    # working tree or bare Git repository
Git object reads only. Does not import, compile or evaluate the submitted Lean code.
"""
import argparse
from functools import lru_cache
import json
from pathlib import Path
import re
from subprocess import check_output

HERE = Path(__file__).resolve().parent
PIN = "9924a353b78b2920c20fdf585ae0e302d6206451"
PARENT = "2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474"
SOURCE = f"https://github.com/constantterm/gln/blob/{PIN}/"
SOLUTION = ("Results/Main.lean", "Results/Definitions.lean", "Results/Beyond.lean")


def check(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--write-index", action="store_true", help="regenerate Index.md")
    args = parser.parse_args()

    def git(*argv):
        return check_output(["git", "--no-replace-objects", "-C", str(args.source), *argv])

    @lru_cache(None)
    def read(path):
        return git("cat-file", "blob", PIN+":"+path).decode("utf-8")

    check(git("rev-parse", PIN+"^").decode().strip() == PARENT, "Unexpected parent")
    check(git("diff-tree", "--no-commit-id", "--name-only", "-r", PARENT, PIN)
          .splitlines() == [b"README.md"], "The two trees differ beyond README.md")
    config = json.loads(read("comparator.json"))
    check((config["challenge_module"], config["solution_module"]) ==
          ("Challenge", "Results.All"), "Unexpected challenge roots")
    names = [n.split(".")[1] for n in config["theorem_names"]
             if re.fullmatch(r"Results\.\w+", n)]
    check(len(names) == len(set(names)) == 29, "Unexpected Results names")
    check(all("import "+p[:-5].replace("/", ".") in read("Results/All.lean")
              for p in SOLUTION), "Solution root changed")
    print(f"{len(config['theorem_names'])} comparator names, {len(names)} direct Results names")

    def locate(path, name):
        matches = list(re.finditer(r"^theorem "+re.escape(name)+r"\b", read(path), re.M))
        if not matches:
            return None
        check(len(matches) == 1, f"Ambiguous {path} / {name}")
        start = matches[0].start()
        return read(path).count("\n", 0, start)+1, read(path)[start:]

    table = [
        "# Where the 29 Results declarations live", "",
        "[Guide](README.md) · [Reproduce this table](audit.py) · "
        f"[Comparator list]({SOURCE}comparator.json)", "",
        "Read the requested type first, then inspect the corresponding proof term. "
        "Names follow the comparator order. Several entries combine earlier declarations. "
        "The count measures names, not independent conjectures.", "",
        "The last column compares the source text up to the proof assignment, "
        "collapsing whitespace. It cannot check namespaces, elaboration, imported definitions "
        "or mathematical equivalence. The links open the complete files at the declaration.", "",
        "| Name in Results | Challenge | Solution | Type text |",
        "| --- | --- | --- | --- |",
    ]
    same = 0
    for name in names:
        line, challenge = locate("Challenge.lean", name)
        hits = [(p, h) for p in SOLUTION if (h := locate(p, name))]
        check(len(hits) == 1, f"Missing or duplicate solution for {name}")
        path, (sline, solution) = hits[0]
        head = re.split(r":=\s*sorry\b", challenge, maxsplit=1)
        check(len(head) == 2 and "\ntheorem " not in head[0], f"Check challenge syntax {name}")
        expected = " ".join(head[0].split()) + " :="
        found = " ".join(solution.split()).startswith(expected)
        same += found
        table.append(f"| `{name}` | [L{line}]({SOURCE}Challenge.lean#L{line}) "
                     f"| [{Path(path).stem} L{sline}]({SOURCE}{path}#L{sline}) "
                     f"| {'match' if found else 'inspect'} |")
    print(f"{same}/{len(names)} declaration headers match after whitespace normalization")
    index = HERE / "Index.md"
    expected = "\n".join(table)+"\n"
    if args.write_index:
        index.write_text(expected, encoding="utf-8", newline="\n")
    check(index.read_text(encoding="utf-8") == expected, "Stale index")

    files, anchors, local = set(), 0, 0
    for note in HERE.glob("*.md"):
        doc = note.read_text(encoding="utf-8")
        for url in re.findall(r"\]\(([^)]+)\)", doc):
            if url.startswith("https://github.com/constantterm/gln/blob/"):
                check(url.startswith(SOURCE), f"Unpinned {url}")
                path, _, fragment = url[len(SOURCE):].partition("#")
                raw = read(path)
                files.add(path)
                if fragment:
                    match = re.fullmatch(r"L(\d+)(?:-L(\d+))?", fragment)
                    check(match, f"Bad anchor {url}")
                    i, j = int(match[1]), int(match[2] or match[1])
                    lines = raw.splitlines()
                    check(1 <= i <= j <= len(lines) and any(x.strip() for x in lines[i-1:j]),
                          f"Empty or invalid range {url}")
                    anchors += 1
            elif not url.startswith(("https://", "http://", "#")):
                check((HERE / url.split("#")[0]).is_file(), f"Broken local path {url}")
                local += 1
    print(f"{anchors} line links, {len(files)} source files, {local} local paths checked")


if __name__ == "__main__":
    main()
