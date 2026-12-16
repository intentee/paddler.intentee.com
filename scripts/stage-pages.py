"""Stage the site without unused media or esbuild's per-image JS entry points."""
import json
import re
import shutil
import sys
from pathlib import Path

source = Path("public")
target = Path(sys.argv[1])
outputs = json.loads(Path("esbuild-meta.json").read_text())["outputs"]

# Include every HTML reference, including srcset candidates and full-size links.
pending = set()
for page in source.rglob("*.html"):
    pending.update(re.findall(r"/(assets/[\w./-]+)", page.read_text()))

# Follow bundled CSS and script dependencies, including fonts and source maps.
included = set()
while pending:
    asset = pending.pop()
    if asset in included:
        continue
    included.add(asset)
    for dependency in outputs[asset]["imports"]:
        if not dependency.get("external"):
            pending.add(dependency["path"])
    if asset + ".map" in outputs:
        pending.add(asset + ".map")

shutil.copytree(source, target, ignore=lambda directory, names:
                ["assets"] if Path(directory) == source else [])
for asset in included:
    (target / asset).parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source / asset, target / asset)
