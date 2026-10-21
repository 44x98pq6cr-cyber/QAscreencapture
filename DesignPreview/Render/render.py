#!/usr/bin/env python3
"""Compile and render shared SwiftUI design views on macOS; never boot a simulator."""
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Outputs" / "qa-clipbook-v3"
BUILD = ROOT / ".build" / "render"
BUILD.mkdir(parents=True, exist_ok=True)
sources = sorted(
    p for p in (ROOT / "BugNoteUIDemo").rglob("*.swift")
    if p.name != "BugNoteUIDemoApp.swift"
)
command = ["xcrun", "swiftc", "-parse-as-library", "-swift-version", "6",
           "-warnings-as-errors", "-module-name", "BugNoteDesignRenderer",
           "-module-cache-path", str(BUILD / "ModuleCache"),
           "-o", str(BUILD / "render"), *map(str, sources),
           str(ROOT / "Render" / "RenderMain.swift")]
subprocess.run(command, check=True, cwd=ROOT)
env = os.environ.copy()
env["BUGNOTE_UI_ASSETS"] = str(ROOT / "BugNoteUIDemo" / "Assets.xcassets")
subprocess.run([str(BUILD / "render"), str(OUT)], check=True, env=env, cwd=ROOT)
