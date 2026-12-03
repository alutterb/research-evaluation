"""Write the use record of the project's Lean results as a CSV.

Usage, from the repo root:
  python3 -I loop/use_record.py <out.csv> <text.md> [<text.md> ...]

One row for each definition and theorem in lean/ResearchEvaluation/. For each it lists the
project's other theorems and definitions whose statement or proof names it ("used_by"), and
which of the given texts name it in code type ("cited_in"). Comments in the Lean files are
left out before matching, so a name mentioned only in a comment does not count as a use.
"""
import csv
import pathlib
import re
import sys

out, texts = sys.argv[1], sys.argv[2:]
START = re.compile(r"^(?:noncomputable )?(theorem|def|lemma) ([A-Za-z_][A-Za-z0-9_']*)", re.M)

blocks = {}  # name -> (kind, file, source text of the declaration)
for path in sorted(pathlib.Path("lean/ResearchEvaluation").glob("*.lean")):
    source = path.read_text()
    source = re.sub(r"/-.*?-/", "", source, flags=re.S)   # block comments and docstrings
    source = re.sub(r"--.*", "", source)                   # line comments
    starts = list(START.finditer(source))
    for this, following in zip(starts, starts[1:] + [None]):
        end = following.start() if following else len(source)
        kind = "definition" if this.group(1) == "def" else "theorem"
        blocks[this.group(2)] = (kind, path.name, source[this.end():end])


def names_in(text):
    """The project's declarations that appear in `text` as whole identifiers."""
    words = set(re.findall(r"[A-Za-z_][A-Za-z0-9_']*", text))
    return words & blocks.keys()


used_by = {name: [] for name in blocks}
for name, (_, _, body) in blocks.items():
    for other in names_in(body) - {name}:
        used_by[other].append(name)

cited_in = {name: [] for name in blocks}
for text in texts:
    code_spans = " ".join(re.findall(r"`([^`\n]+)`", pathlib.Path(text).read_text()))
    for name in names_in(code_spans):
        cited_in[name].append(text)

with open(out, "w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["name", "kind", "file", "used_by", "cited_in"])
    for name in sorted(blocks):
        kind, file, _ = blocks[name]
        writer.writerow([name, kind, file, ";".join(sorted(used_by[name])), ";".join(cited_in[name])])
print(f"{len(blocks)} declarations written to {out}")
