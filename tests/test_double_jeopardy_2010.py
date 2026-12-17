import json
from unittest import TestCase

from audit import double_jeopardy_2010 as dj


class DoubleJeopardyTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((dj.OUTPUT / "sources.json").read_bytes())

    def test_inserted_label_is_not_the_amending_label(self):
        row = self.record
        self.assertEqual(row["prints"][dj.ACT]["limbs"], [["i", "2", "3"], ["ii", "3", "4"]])
        self.assertEqual(row["prints"][dj.AMENDMENT]["limbs"], [["iii", "3A", "4A"]])
        self.assertEqual(row["expected"], row["original"] + [row["insertion"]])
        self.assertIn("145(2)(c)(iii)", row["commentary"])
        self.assertEqual(row["shown"][-1], ["ii", "3A", "4A"])
        self.assertEqual(row["finding"], "revisedEditionNumberingError")
        self.assertTrue(all(not p["listed_correction_slips"] for p in row["prints"].values()))

    def test_wrong_links_and_corrected_edition_require_new_review(self):
        for changed in (dj.ORIGINAL + [dj.THIRD], dj.ORIGINAL + [["ii", "3", "4A"]], dj.ORIGINAL):
            with self.assertRaises(ValueError):
                dj.compare(dj.ORIGINAL, dj.THIRD, changed)

    def test_boundary_dates(self):
        row = self.record
        for day in ("2011-06-06", "2011-11-27"):
            self.assertEqual(row["versions"][day]["limbs"], dj.ORIGINAL)
        for day in ("2011-11-28", "2026-12-11"):
            self.assertEqual(row["versions"][day]["limbs"], row["shown"])
        self.assertEqual(row["orders"][dj.FIRST]["scope"], "subjectToArticle3")
        self.assertIn("appellate proceedings", row["orders"][dj.FIRST]["terms"]["article-3"])
        self.assertIn("before 6th June", row["orders"][dj.SECOND]["terms"]["article-4"])
        self.assertIn("before 28th November", row["orders"][dj.SECOND]["terms"]["article-5"])

    def test_changes_and_sources(self):
        for owner, n in [(dj.ACT, 519), (dj.AMENDMENT, 54), (dj.FIRST, 0), (dj.SECOND, 0)]:
            self.assertEqual(self.record["feeds"][owner]["unique_entries"], n)
        record, = [r for r in self.record["selected_effects"][dj.ACT]["selected"] if r["id"] == dj.INSERT]
        self.assertEqual(record["affected_label"], "s. 145(2)(c)(iii) and word")
        self.assertEqual(record["affecting_label"], "Sch. para. 22(a)(ii)")
        self.assertIn("receiving a fair hearing", self.record["duties"]["section/143/11/b"])

    def test_replay_artifacts(self):
        for name, key, build in (("Checked.lean", "proof_sha256", dj.proof), ("REPORT.md", "report_sha256", dj.report)):
            self.assertEqual(build(self.record), (dj.OUTPUT / name).read_text())
            self.assertEqual(dj.digest(dj.OUTPUT / name), self.record[key])
