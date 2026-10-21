#!/usr/bin/env python3
"""Render native SwiftUI design studies on macOS without booting a simulator."""
import os
from pathlib import Path
import subprocess
ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Outputs" / "snapnarrate-v1"
BUILD = ROOT / ".build" / "snapnarrate-render"
BUILD.mkdir(parents=True, exist_ok=True)
sources = sorted(p for p in (ROOT / "BugNoteUIDemo").rglob("*.swift") if p.name != "BugNoteUIDemoApp.swift")
command = ["xcrun", "swiftc", "-parse-as-library", "-swift-version", "6", "-warnings-as-errors", "-module-name", "SnapNarrateRenderer", "-module-cache-path", str(BUILD / "ModuleCache"), "-o", str(BUILD / "render"), *map(str, sources), str(ROOT / "Render" / "SnapNarrateMain.swift")]
subprocess.run(command, check=True, cwd=ROOT)
env = os.environ.copy()
env["BUGNOTE_UI_ASSETS"] = str(ROOT / "BugNoteUIDemo" / "Assets.xcassets")
subprocess.run([str(BUILD / "render"), str(OUT)], check=True, cwd=ROOT, env=env)
