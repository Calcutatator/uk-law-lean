import json
from pathlib import Path
from unittest import TestCase

from audit import pensions_reference_2011 as p


class PensionsReferenceTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((p.OUTPUT / "coverage.json").read_bytes())

    def test_split_scope_and_own_commencement(self):
        dates = self.data["days"]
        self.assertEqual(dates["section99_power_scope"], "2008-11-26")
        self.assertEqual(dates["section99_otherwise"], "2010-07-05")
        self.assertEqual(dates["section29_actual"], "2014-07-24")
        self.assertEqual(dates["section29_3_4_deemed"], dates["section99_otherwise"])
        self.assertEqual(dates["section29_1_2_deemed"], "1997-01-01")
        self.assertIn("29(3)(8)", self.data["annotations"]["99"])
        self.assertIn("29(4)(8)", self.data["annotations"]["99A"])

    def test_dated_receipt_and_controls(self):
        self.assertEqual(self.data["orders"].keys(), {p.FIRST, p.SECOND})
        for item, feed in self.data["orders"].items():
            self.assertTrue(feed["complete"])
            self.assertEqual(feed["path"], f"/changes/affected/{item}/data.feed")
            self.assertEqual(feed["unique_entries"], 0)
            for page in feed["pages"]:
                self.assertEqual(self.data["official_source_hashes"][page["url"]], page["sha256"])
        path = p.OUTPUT / "Checked.lean"
        self.assertEqual(p.digest(path), self.data["proof_sha256"])
        self.assertEqual(path.read_text(), p.proof(self.data["days"]))
        for name, sha in self.data["reader_hashes"].items():
            self.assertEqual(p.digest(Path(name)), sha)

    def test_reject_stale_authority(self):
        with self.assertRaisesRegex(ValueError, "Check s 149"):
            p.read_days({"section/149/2/k": ("all provisions",)}, {}, "2008-11-26", {}, {})
