"""Tests of the verification tool, never evidence that an iOS app was tested."""
import importlib.util
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

SCRIPTS = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("verification", SCRIPTS / "verify.py")
verification = importlib.util.module_from_spec(spec)
spec.loader.exec_module(verification)


class ResultEvidenceTests(unittest.TestCase):
    def summary(self, passed=3, failed=0, skipped=0, result="Passed", **kw):
        return dict(passedTests=passed, failedTests=failed, skippedTests=skipped, result=result, **kw)

    def test_positive_completed_run(self):
        self.assertEqual(verification.assess_summary(self.summary()), ("PASS", 0))

    def test_zero_test_run_is_not_success(self):
        self.assertEqual(verification.assess_summary(self.summary(passed=0)), ("FAIL", 1))

    def test_all_skipped_is_not_success(self):
        self.assertEqual(verification.assess_summary(self.summary(passed=0, skipped=4)), ("FAIL", 1))

    def test_partial_skip_requires_review(self):
        self.assertEqual(verification.assess_summary(self.summary(skipped=1)), ("SKIPPED_REVIEW_REQUIRED", 2))

    def test_expected_failure_is_reported_separately(self):
        self.assertEqual(verification.assess_summary(self.summary(expectedFailures=1)), ("SKIPPED_REVIEW_REQUIRED", 2))

    def test_failure_not_hidden_by_passed_count(self):
        self.assertEqual(verification.assess_summary(self.summary(failed=1)), ("FAIL", 1))

    def test_runner_failed_overrides_counts(self):
        self.assertEqual(verification.assess_summary(self.summary(result="Failed")), ("FAIL", 1))

    def test_missing_unknown_or_negative_counts_rejected(self):
        for value in ({}, self.summary(passed=-1), self.summary(passed=True), self.summary(result="Unknown"), []):
            with self.subTest(value=value), self.assertRaises(ValueError):
                verification.assess_summary(value)

    def test_linux_reports_blocker(self):
        cfg = verification.read_config()
        # Exercise the missing-destination case independently of ignored local settings.
        cfg["simulator_destination"] = ""
        with patch.object(verification.sys, "platform", "linux"), patch.object(verification.shutil, "which", return_value=None):
            issues = verification.prerequisites(cfg, "--quick")
        self.assertTrue(any("macOS" in item for item in issues))
        self.assertTrue(any("simulator_destination" in item for item in issues))

    def test_missing_exact_runtime_is_blocked(self):
        cfg = verification.read_config()
        cfg["simulator_destination"] = "platform=iOS Simulator,name=iPhone,OS=latest"
        with patch.object(verification.sys, "platform", "linux"), patch.object(verification.shutil, "which", return_value=None):
            self.assertTrue(any("destination" in x for x in verification.prerequisites(cfg, "--quick")))

    def test_invalid_cli_mode(self):
        self.assertEqual(verification.main(["--not-a-mode"]), 64)

    def test_failed_xcode_preserves_exit_code_and_ignores_old_evidence(self):
        cfg = verification.read_config()
        cfg["simulator_destination"] = "platform=iOS Simulator,id=test,OS=27.0"
        from subprocess import CompletedProcess
        def fake_run(args, **kwargs):
            if args[0] == "xcodebuild":
                return CompletedProcess(args, 65)
            if args[0] == "xcrun":
                self.fail("must not read results after failed xcodebuild")
            return CompletedProcess(args, 0, stdout="", stderr="")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / ".verify").mkdir()
            (root / ".verify/last-pass").write_text("old passing evidence")
            with patch.object(verification, "ROOT", root), patch.object(verification, "read_config", return_value=cfg), \
                    patch.object(verification, "prerequisites", return_value=[]), patch.object(verification, "run", side_effect=fake_run):
                self.assertEqual(verification.main(["--quick"]), 65)


if __name__ == "__main__":
    unittest.main()
