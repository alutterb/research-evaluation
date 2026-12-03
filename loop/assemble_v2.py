"""Put the passed sections of the second pass together in the claim-first order.

Usage, from the repo root:
  python3 loop/assemble_v2.py | python3 loop/paper_v2_edits.py > paper-v2.md

The structure has twelve parts in a fixed order, with a Methods part after part 4
(chunks/v2-00-plan.md has the table). The sections were written and reviewed in another order,
so this script cuts each one at its headings and puts the pieces where the structure wants them:

  parts 1 to 3    title, abstract, claims               chunks/v2-04-frame.md
  part 4          the finding                           chunks/v2-02-accounts.md, with the three
                                                        parts of chunks/v2-01-trust.md on claims 2
                                                        and 3 placed after the two accounts
  Methods         what "trusted" means                  chunks/v2-01-trust.md
  part 5          predictions registered in advance     chunks/v2-04-frame.md
  parts 6 to 8    tests, limits, what changes           chunks/v2-03-tests.md
  parts 9 to 12   decisions, standing prediction,       chunks/v2-04-frame.md
                  accountability, reproduction

No wording is changed here. Every change of wording is in loop/paper_v2_edits.py.
"""
import pathlib
import re
import sys

chunks = pathlib.Path("chunks")


def pieces(name):
    """Split a chunk at its level-2 headings into {heading: body}. The text before the first
    heading, without the chunk's title line, is kept under "opening"."""
    text = (chunks / name).read_text()
    opening, *blocks = re.split(r"^## ", text, flags=re.M)
    found = {"opening": opening.partition("\n")[2].strip()}
    for block in blocks:
        heading, _, body = block.partition("\n")
        found[heading.strip()] = body.strip()
    return found


def under(heading, body, level="###"):
    """One piece under a heading of the given level, with its own headings moved below it."""
    body = re.sub(r"^### ", "#" * (len(level) + 1) + " ", body, flags=re.M)
    return f"{level} {heading}\n\n{body}"


trust = pieces("v2-01-trust.md")
accounts = pieces("v2-02-accounts.md")
tests = pieces("v2-03-tests.md")
frame = pieces("v2-04-frame.md")

title = re.search(r"^1\. \*\*(.+?)\*\*$", frame["Title"], flags=re.M).group(1)

finding = [
    "## The finding",
    accounts["opening"],
    *[under(h, accounts[h]) for h in [
        "What the premise leaves to people",
        "The result's account",
        "One project's two accounts",
        "Where the two accounts disagree",
    ]],
    *[under(h, trust[h]) for h in [
        "Trust is a number",
        "The number has a price",
        "Where a person's own check is worth its cost",
    ]],
    *[under(h, accounts[h]) for h in [
        "Keeping the capacity up",
        "Records that are slow to build",
        "What people are paid",
        "What each institution would do",
    ]],
    "### What the finding does not show",
    accounts["What this section does not show"],
    trust["What this section does not show"],
]

text = "\n\n".join([
    "# " + title,
    frame["Byline"],
    "## Abstract\n\n" + frame["Abstract"],
    "## The claims\n\n" + frame["The claims"],
    *finding,
    "## Methods: what \"trusted\" means\n\n" + trust["opening"] + "\n\n" + trust["The guardrails"],
    "## Predictions registered in advance\n\n" + frame["Predictions registered in advance"],
    "## Attempts to break it\n\n" + tests["opening"] + "\n\n" + tests["Attempts to break it"],
    "## Where it fails\n\n" + tests["Where it fails"],
    "## What this explains and retires\n\n" + tests["What this explains and retires"]
    + "\n\n### What these tests do not show\n\n" + tests["What this section does not show"],
    "## Decision log\n\n" + frame["Decision log"],
    "## Standing prediction\n\n" + frame["Standing prediction"],
    "## Accountability\n\n" + frame["Accountability"],
    "## Reproduction\n\n" + frame["Reproduction"],
]).replace("](../analysis/figures/", "](analysis/figures/")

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
