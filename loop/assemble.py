"""Put the passed sections together into one draft of the write-up.

Usage, from the repo root:
  python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md

The frame (chunks/08-frame.md) supplies the title, abstract and introduction at the front, and the
answers to the four questions, the conclusion and the note on method at the back. Sections 1 to 7
go in between, with their headings moved down one level and their figure paths rewritten for the
repo root. The reference list is the first line of each ledger entry that the text cites.

No wording is changed here. Every change of wording is in loop/paper_edits.py.
"""
import pathlib
import re
import sys

chunks = pathlib.Path("chunks")


def parts_of_frame():
    """Split 08-frame.md at its level-2 headings into {heading: body}."""
    text = (chunks / "08-frame.md").read_text()
    parts = {}
    for block in re.split(r"^## ", text, flags=re.M)[1:]:
        heading, _, body = block.partition("\n")
        parts[heading.strip()] = body.strip()
    return parts


def section(path):
    text = path.read_text().strip()
    text = re.sub(r"^(#+) ", lambda m: "#" + m.group(1) + " ", text, flags=re.M)  # one level down
    return text.replace("](../analysis/figures/", "](analysis/figures/")


frame = parts_of_frame()
text = "\n\n".join([
    "# " + frame["Title"],
    "## Abstract\n\n" + frame["Abstract"],
    "## Introduction\n\n" + frame["Introduction"],
    *[section(path) for path in sorted(chunks.glob("0[1-7]-*.md"))],
    "## The four questions\n\n" + frame["The four questions"],
    "## Conclusion\n\n" + frame["Conclusion"],
    "## How this was made\n\n" + frame["How this was made"],
])

# The reference list: every [Key] cited in the text, in the order of the ledger.
cited = set(re.findall(r"\[([A-Za-z][A-Za-z0-9-]*)\]", text))
references = []
for line in pathlib.Path("sources/ledger.md").read_text().splitlines():
    entry = re.match(r"\*\*\[([^\]]+)\]\*\* (.*)", line)
    if entry and entry.group(1) in cited:
        references.append(f"- **[{entry.group(1)}]** {entry.group(2)}")
        cited.discard(entry.group(1))
if cited:
    sys.exit(f"cited but not in the ledger: {sorted(cited)}")

print(text)
print("\n## References\n")
print("The exact words relied on from each source are in `sources/ledger.md`.\n")
print("\n".join(references))
