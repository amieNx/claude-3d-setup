"""Make or check the skill manifests and the knowledge base manifest. Needs only Python.

python scripts/build_manifests.py           write the manifests
python scripts/build_manifests.py --check   change nothing; fail if any file differs from its checksum
"""
import fnmatch, hashlib, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
rel = lambda p: p.relative_to(ROOT).as_posix()


def files(folder):
    return {rel(p): sha(p) for p in sorted(folder.rglob("*")) if p.is_file()}


def header(path):
    head = path.read_text(encoding="utf-8-sig").split("---")[1]
    get = lambda key: (re.search(rf"^\s*{key}:\s*(.+)$", head, re.M) or [None, ""])[1].strip().strip('"')
    return get("description"), get("version")


def build():
    out, taken, index = {}, set(), []
    for name, cat in json.loads((ROOT / "skills/categories.json").read_text("utf-8")).items():
        base = ROOT / "skills" / cat["source"]
        have = sorted(p.parent.name for p in base.glob("*/SKILL.md"))
        pick = [s for s in have if (cat["source"], s) not in taken and any(fnmatch.fnmatch(s, w) for w in cat["skills"])]
        gone = [w for w in cat["skills"] if not any(fnmatch.fnmatch(s, w) for s in have)]
        if gone:
            sys.exit(f"{name}: no such skill {gone}")
        taken |= {(cat["source"], s) for s in pick}
        skills = []
        for s in pick:
            about, version = header(base / s / "SKILL.md")
            skills.append({"name": s, "version": version or None, "description": about, "files": files(base / s)})
        out[f"skills/manifests/{name}.json"] = {"category": name, "about": cat["about"], "source": cat["source"], "count": len(skills), "skills": skills}
        index.append({"category": name, "about": cat["about"], "count": len(skills), "manifest": f"skills/manifests/{name}.json"})
    out["skills/index.json"] = {"note": "Read this small file first. Open a manifest only for the category you need.", "total": sum(c["count"] for c in index), "categories": index, "shared": files(ROOT / "skills/blender/references")}
    kb = ROOT / "knowledge-base"
    out["knowledge-base/manifest.json"] = {"version": (kb / "VERSION").read_text("utf-8").strip(), "files": files(kb / "docs")}
    return {k: json.dumps(v, indent=1, ensure_ascii=False) + "\n" for k, v in out.items()}


made = build()
if "--check" in sys.argv:
    bad = [k for k, v in made.items() if not (ROOT / k).exists() or (ROOT / k).read_bytes() != v.encode("utf-8")]
    print("Changed or missing: " + ", ".join(bad) if bad else f"All checksums are correct ({len(made)} manifests).")
    sys.exit(bool(bad))
for k, v in made.items():
    (ROOT / k).write_bytes(v.encode("utf-8"))
print("Written:", ", ".join(made))
