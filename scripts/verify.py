#!/usr/bin/env python3
"""Run Xcode checks; never treat missing prerequisites or zero tests as success."""
import datetime
import fcntl
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

try:
    import tomllib
except ImportError:
    print("BLOCKED: Python 3.11+ required", file=sys.stderr)
    raise SystemExit(78)

ROOT = Path(__file__).resolve().parents[1]
MODES = {"--doctor", "--quick", "--ui", "--all", "--device"}


def run(args, **kwargs):
    return subprocess.run(args, text=True, cwd=ROOT, **kwargs)


def assess_summary(summary):
    """Return status, exit code. Unknown schemas and skipped runs fail closed."""
    if not isinstance(summary, dict):
        raise ValueError("xcresult summary must be an object")
    counts = [summary.get(k) for k in ("passedTests", "failedTests", "skippedTests")]
    if any(type(v) is not int or v < 0 for v in counts):
        raise ValueError("missing/invalid test counts; inspect xcresult schema")
    passed, failed, skipped = counts
    expected = summary.get("expectedFailures", 0)
    if type(expected) is not int or expected < 0:
        raise ValueError("invalid expectedFailures count")
    result = summary.get("result")
    if result not in ("Passed", "Failed"):
        raise ValueError("unknown/missing result status; inspect xcresult")
    if failed or result == "Failed" or passed == 0:
        return "FAIL", 1
    if skipped or expected:
        return "SKIPPED_REVIEW_REQUIRED", 2
    return "PASS", 0


def read_config():
    cfg = tomllib.loads((ROOT / "scripts/ios.toml").read_text())
    local = ROOT / "scripts/ios.local.toml"
    if local.exists():
        cfg.update(tomllib.loads(local.read_text()))
    for k in ("project", "scheme", "unit_test_target", "ui_test_target", "minimum_ios"):
        if not isinstance(cfg.get(k), str) or not cfg[k].strip():
            raise ValueError(f"missing {k}")
    project = (ROOT / cfg["project"]).resolve()
    if not project.is_relative_to(ROOT) or project.suffix != ".xcodeproj":
        raise ValueError("project must be a .xcodeproj inside this repository")
    if cfg["minimum_ios"] != "27.0":
        raise ValueError("BugNote scope requires minimum_ios=27.0")
    return cfg


def prerequisites(cfg, mode):
    problems = []
    if sys.platform != "darwin":
        problems.append("macOS + full Xcode required; this host cannot run iOS tests")
    for command in ("xcodebuild", "xcrun"):
        if shutil.which(command) is None:
            problems.append(f"{command} not available")
    if not (ROOT / cfg["project"]).is_dir():
        problems.append(f"project not created: {cfg['project']}")
    if shutil.which("xcodebuild") and sys.platform == "darwin":
        for args in (["xcodebuild", "-version"], ["xcodebuild", "-showsdks"]):
            proc = run(args, capture_output=True)
            print(proc.stdout.strip())
            if proc.returncode:
                problems.append(f"{' '.join(args)} failed ({proc.returncode})")
            if args[-1] == "-showsdks":
                for sdk in ("iphoneos", "iphonesimulator"):
                    if not re.search(rf"\b{sdk}27(?:\.[0-9]+)*\b", proc.stdout):
                        problems.append(f"iOS 27 {sdk} SDK missing")
    if mode != "--doctor":
        key = "device_destination" if mode == "--device" else "simulator_destination"
        dest = cfg.get(key, "")
        if not isinstance(dest, str) or not dest or "<" in dest or "latest" in dest:
            problems.append(f"set an actual exact {key} in scripts/ios.local.toml")
        elif mode != "--device" and not re.search(r"(?:^|,)OS=27(?:\.[0-9]+)+(?:,|$)", dest):
            problems.append("simulator destination must pin an exact iOS 27.x runtime")
    return problems


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    if len(argv) > 1 or (argv and argv[0] not in MODES):
        print("usage: scripts/verify.sh [--doctor|--quick|--ui|--all|--device]", file=sys.stderr)
        return 64
    mode = argv[0] if argv else "--quick"
    try:
        cfg = read_config()
        problems = prerequisites(cfg, mode)
    except (OSError, ValueError) as exc:
        print(f"BLOCKED: configuration: {exc}", file=sys.stderr)
        return 78
    if problems:
        for item in problems:
            print("BLOCKED: " + item, file=sys.stderr)
        print("iOS build/tests: NOT RUN", file=sys.stderr)
        return 78
    if mode == "--doctor":
        proc = run(["xcodebuild", "-list", "-json", "-project", cfg["project"]], capture_output=True)
        if proc.returncode:
            print("BLOCKED: xcodebuild -list failed; check project in Xcode", file=sys.stderr)
            return proc.returncode
        try:
            project = json.loads(proc.stdout)["project"]
            if cfg["scheme"] not in project["schemes"]:
                raise ValueError("configured scheme does not exist")
            if not {cfg["unit_test_target"], cfg["ui_test_target"]}.issubset(project["targets"]):
                raise ValueError("configured test targets do not exist")
        except (ValueError, KeyError, TypeError) as exc:
            print(f"BLOCKED: project inspection: {exc}", file=sys.stderr)
            return 78
        print("PASS: SDK/project prerequisites only; build/tests and signing NOT RUN")
        return 0

    out = ROOT / ".verify"
    out.mkdir(exist_ok=True)
    # OS releases this lock even if the process exits unexpectedly.
    with (out / "xcode.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print("BLOCKED: another verification owns the Xcode resource", file=sys.stderr)
            return 69
        tag = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ-")
        run_dir = Path(tempfile.mkdtemp(prefix=tag, dir=out))
        bundle = run_dir / "tests.xcresult"
        dest = cfg["device_destination" if mode == "--device" else "simulator_destination"]
        command = ["xcodebuild", "test", "-project", cfg["project"], "-scheme", cfg["scheme"],
                   "-destination", dest, "-derivedDataPath", str(ROOT / ".derivedData"),
                   "-resultBundlePath", str(bundle), "SWIFT_TREAT_WARNINGS_AS_ERRORS=YES",
                   "GCC_TREAT_WARNINGS_AS_ERRORS=YES"]
        if mode in ("--quick", "--device"):
            command.append("-only-testing:" + cfg["unit_test_target"])
        elif mode == "--ui":
            command.append("-only-testing:" + cfg["ui_test_target"])
        meta = {"mode": mode, "started_at": tag, "command": command,
                "stage": "xcodebuild", "status": "RUNNING"}
        for label, args in (("head", ["git", "rev-parse", "--verify", "HEAD"]),
                            ("worktree", ["git", "status", "--short"])):
            proc = run(args, capture_output=True)
            meta[label] = proc.stdout.strip() if proc.returncode == 0 else "unborn/unavailable"
        report = run_dir / "report.json"
        report.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + "\n")
        print(f"Xcode verification: {mode}; evidence: {run_dir}", flush=True)
        with (run_dir / "xcodebuild.log").open("w") as log:
            proc = run(command, stdout=log, stderr=subprocess.STDOUT)
        code = proc.returncode if proc.returncode >= 0 else 128 - proc.returncode
        if code:
            meta.update(status="FAIL", exit_code=code)
        else:
            meta["stage"] = "xcresult"
            result = run(["xcrun", "xcresulttool", "get", "test-results", "summary",
                          "--path", str(bundle), "--compact"], capture_output=True)
            (run_dir / "summary.json").write_text(result.stdout)
            (run_dir / "xcresulttool.log").write_text(result.stderr)
            try:
                if result.returncode or not bundle.exists():
                    raise ValueError("cannot read this run's xcresult")
                summary = json.loads(result.stdout)
                status, code = assess_summary(summary)
                meta.update(status=status, exit_code=code, summary=summary)
            except ValueError as exc:
                code = 1
                meta.update(status="FAIL", exit_code=code, error=str(exc))
        report.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + "\n")
        print(f"{meta['status']}: stage={meta['stage']}; evidence={run_dir}")
        return code


if __name__ == "__main__":
    raise SystemExit(main())
