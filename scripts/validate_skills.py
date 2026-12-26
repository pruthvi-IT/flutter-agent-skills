"""Validate the local skill collection and its direct Markdown references.

Structural checks only; they do not establish technical correctness.
"""
from pathlib import Path
import re
import sys
import yaml

ROOT = Path(__file__).resolve().parents[1]
NAME = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*\Z")
LINK = re.compile(r"\[[^\]\n]+\]\(([^)\s]+)\)")
ALLOWED = {"name", "description", "license", "compatibility", "metadata", "allowed-tools"}

class UniqueKeyLoader(yaml.SafeLoader):
    """Reject duplicate mapping keys rather than silently accepting one."""
def unique_mapping(loader, node, deep=False):
    result = {}
    for k, v in node.value:
        key = loader.construct_object(k, deep=deep)
        if not isinstance(key, str) or key in result:
            raise ValueError("mapping keys must be unique strings")
        result[key] = loader.construct_object(v, deep=deep)
    return result
UniqueKeyLoader.add_constructor(yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG, unique_mapping)

def validate_skill(path: Path) -> list[str]:
    errors = []
    if not path.is_file():
        return ["missing SKILL.md"]
    content = path.read_text(encoding="utf-8")
    lines = content.splitlines()
    if not lines or lines[0] != "---":
        return ["missing YAML frontmatter"]
    try:
        end = lines.index("---", 1)
        data = yaml.load("\n".join(lines[1:end]), Loader=UniqueKeyLoader)
    except (yaml.YAMLError, ValueError, TypeError) as exc:
        return [f"invalid frontmatter: {exc}"]
    if not isinstance(data, dict):
        return ["frontmatter must be a mapping"]
    unknown = data.keys() - ALLOWED
    if unknown:
        errors.append(f"unknown frontmatter fields: {sorted(unknown)}")
    name = data.get("name")
    if not isinstance(name, str) or not 1 <= len(name) <= 64 or not NAME.fullmatch(name):
        errors.append("name must be 1–64 lowercase letters, digits or single hyphens")
    elif name != path.parent.name:
        errors.append("name must match parent directory")
    description = data.get("description")
    if not isinstance(description, str) or not 1 <= len(description.strip()) <= 1024:
        errors.append("description must be a nonempty string of at most 1024 characters")
    compatibility = data.get("compatibility")
    if compatibility is not None and (not isinstance(compatibility, str) or not 1 <= len(compatibility.strip()) <= 500):
        errors.append("compatibility must be a string of 1–500 characters")
    body = "\n".join(lines[end+1:])
    if not body.strip():
        errors.append("missing skill instructions")
    if len(lines) > 500:
        errors.append("SKILL.md exceeds the repository's 500-line limit")
    # Only scan prose; examples may intentionally contain placeholder links.
    in_fence = False
    for line in body.splitlines():
        if line.lstrip().startswith(("```", "~~~")):
            in_fence = not in_fence
            continue
        if in_fence:
            continue
        for target in LINK.findall(line):
            if target.startswith(("https://", "http://", "mailto:", "#")):
                continue
            relative = target.split("#", 1)[0]
            candidate = (path.parent / relative).resolve()
            if not candidate.is_relative_to(path.parent.resolve()):
                errors.append(f"reference leaves skill directory: {target}")
            elif not candidate.exists():
                errors.append(f"missing reference: {target}")
    if in_fence:
        errors.append("unclosed fenced code block")
    return errors

def main() -> int:
    base = ROOT / "skills"
    dirs = sorted(p for p in base.iterdir() if p.is_dir()) if base.is_dir() else []
    if not dirs:
        print("No skill directories found", file=sys.stderr)
        return 1
    failed = False
    for directory in dirs:
        problems = validate_skill(directory / "SKILL.md")
        if problems:
            failed = True
            for problem in problems:
                print(f"FAIL {directory.name}: {problem}", file=sys.stderr)
        else:
            print(f"PASS {directory.name}: frontmatter and references")
    return int(failed)
if __name__ == "__main__":
    raise SystemExit(main())
