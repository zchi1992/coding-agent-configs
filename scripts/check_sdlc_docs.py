"""Validate local Markdown file links and the installed bot workflow template."""
from pathlib import Path
import re
import sys
from urllib.parse import unquote

root = Path(__file__).resolve().parents[1]
errors = []
for document in sorted(root.rglob("*.md")):
    if ".git" in document.parts:
        continue
    for target in re.findall(r"(?<!!)\[[^\]]+\]\(([^\s)]+)\)", document.read_text()):
        if re.match(r"^[a-zA-Z][a-zA-Z0-9+.-]*:", target) or target.startswith("#"):
            continue
        target = unquote(target.split("#", 1)[0])
        if target and not (document.parent / target).exists():
            errors.append(f"{document.relative_to(root)}: missing {target}")

installed = root / ".github/workflows/bot-pull-request.yml"
template = root / "templates/github-workflows/bot-pull-request.yml"
if installed.read_bytes() != template.read_bytes():
    errors.append("Installed bot workflow differs from the canonical template.")

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print("Local Markdown file links and bot workflow template are valid.")
