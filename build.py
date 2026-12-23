"""Copy the app to dist/Local-Notes.html (the single file every download is built from)."""
import pathlib

root = pathlib.Path(__file__).parent
html = (root / "index.html").read_text(encoding="utf-8")
assert "<script src=" not in html, "Local Notes must stay one self-contained file"
dist = root / "dist"
dist.mkdir(exist_ok=True)
target = dist / "Local-Notes.html"
target.write_text(html, encoding="utf-8", newline="\n")
print(f"{target}  {target.stat().st_size / 1e3:.0f} KB")
