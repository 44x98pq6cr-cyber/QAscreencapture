#!/usr/bin/env python3
"""Validate repository team wiring, not app functionality; standard library only."""
import hashlib
from pathlib import Path
import re
import sys
try:
    import tomllib
except ImportError:
    raise SystemExit("Python 3.11+ required")

ROOT = Path(__file__).resolve().parents[1]
ROLES = {"ux_architect", "ui_designer", "ios_engineer", "test_engineer",
         "code_reviewer", "qa_verifier", "spec_critic"}
SKILLS = {"spec", "feature", "grilling", "apple-capabilities", "release-gate", "testflight"}
SCOPE_HASH = "f5e473a4e9a45e46e1e3983c3de9e7ddbf59ef60d8834c200d82b986d438f83e"


def validate(root=ROOT):
    errors = []
    try:
        config = tomllib.loads((root / ".codex/config.toml").read_text())
        agents = config["agents"]
        registered = {key for key, value in agents.items() if isinstance(value, dict)}
        if registered != ROLES:
            errors.append(f"role registrations differ: {registered ^ ROLES}")
        if "model" in config or "hooks" in config or "approval_policy" in config:
            errors.append("unexpected global model/hooks/approval override")
        for name in ROLES:
            entry = agents[name]
            role_path = (root / ".codex" / entry["config_file"]).resolve()
            if not role_path.is_relative_to((root / ".codex/agents").resolve()):
                errors.append(f"role escapes agent directory: {name}")
                continue
            role = tomllib.loads(role_path.read_text())
            if not entry.get("description") or not role.get("developer_instructions"):
                errors.append(f"missing role instructions: {name}")
            if "model" in role:
                errors.append(f"role should inherit model: {name}")
            if role.get("model_reasoning_effort") not in {"medium", "high"}:
                errors.append(f"unexpected reasoning effort: {name}")
            if name == "code_reviewer" and role.get("sandbox_mode") != "read-only":
                errors.append("reviewer lost read-only setting")
        for name in SKILLS:
            path = root / ".agents/skills" / name / "SKILL.md"
            text = path.read_text()
            parts = text.split("---", 2)
            if len(parts) != 3 or parts[0].strip():
                errors.append(f"invalid skill frontmatter: {name}")
                continue
            fields = dict(re.findall(r"^(name|description):\s*(.+)$", parts[1], re.M))
            if fields.get("name") != name or not fields.get("description"):
                errors.append(f"invalid skill metadata: {name}")
        for path in ("AGENTS.md", "README.md", "SETUP.md", "docs/TEAM.md", "docs/MIGRATION.md",
                     "docs/PRD.md", "docs/UX.md", "docs/PLAN.md", "docs/PROGRESS.md",
                     "docs/DECISIONS.md", "docs/qa/M0-device-checklist.md",
                     ".agents/skills/grilling/LICENSE", ".agents/skills/grilling/SOURCE.md"):
            if not (root / path).is_file():
                errors.append(f"missing file: {path}")
        if hashlib.sha256((root / "docs/SCOPE.md").read_bytes()).hexdigest() != SCOPE_HASH:
            errors.append("original uploaded scope was modified; update derived docs instead")
        for old in (".claude", "CLAUDE.md", ".mcp.json", ".mobilebuildmcp"):
            if (root / old).exists():
                errors.append(f"unexpected executable legacy config: {old}")
        # Case-only duplicates break default macOS filesystems.
        seen = {}
        for path in root.rglob("*"):
            rel = path.relative_to(root)
            if any(p in {".git", ".verify", ".derivedData", "__pycache__"} for p in rel.parts):
                continue
            key = str(rel).casefold()
            if key in seen and seen[key] != str(rel):
                errors.append(f"case collision: {rel} / {seen[key]}")
            seen[key] = str(rel)
    except (OSError, KeyError, ValueError, TypeError) as exc:
        errors.append(str(exc))
    return errors


if __name__ == "__main__":
    errors = validate()
    for error in errors:
        print("FAIL: " + error, file=sys.stderr)
    if not errors:
        print("PASS: 7 roles, 6 skills, scope integrity and team wiring (not iOS validation)")
    raise SystemExit(bool(errors))
