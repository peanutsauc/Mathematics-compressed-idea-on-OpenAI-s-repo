"""Show the change in the openai/math release log since the family 387 notes.

Run with Python 3.10+. Reads two public text files, never writes to the repo.
This is a history comparison, not an audit of unchanged or unannounced files.
"""
from argparse import ArgumentParser, ArgumentTypeError
from difflib import unified_diff
import re
import sys
from urllib.error import URLError
from urllib.request import urlopen

REVIEWED = "0364b3e06d1c3b91010358658966a9ae79491f15"
RAW = "https://raw.githubusercontent.com/openai/math/{}/history.md"


def ref(value: str) -> str:
    if value == "main" or re.fullmatch("[0-9a-f]{40}", value):
        return value
    raise ArgumentTypeError("use main or a full lowercase commit SHA")


def read_log(revision: str) -> list[str]:
    with urlopen(RAW.format(ref(revision)), timeout=30) as response:
        lines = response.read().decode("utf-8-sig").splitlines()
    if not lines or lines[0] != "# History" or not any(
        line.startswith("## ") for line in lines
    ):
        raise ValueError(f"unexpected history format at {revision}")
    return lines


def compare(old: list[str], new: list[str], base: str, head: str) -> str:
    if old == new:
        return "No changes in history.md. This check covers the release log only."
    return "\n".join(unified_diff(old, new, base, head, n=2, lineterm=""))


def main() -> int:
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--base", type=ref, default=REVIEWED)
    parser.add_argument("--head", type=ref, default="main")
    args = parser.parse_args()
    try:
        result = compare(read_log(args.base), read_log(args.head), args.base, args.head)
    except (URLError, OSError, ValueError) as error:
        print(f"Could not check the release log ({error}).", file=sys.stderr)
        return 1
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    print(result)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
