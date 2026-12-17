from copy import deepcopy
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import welsh_curriculum_2009 as w
from audit.sources import Capture


class WelshCurriculumTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = w.read(w.OUTPUT / "sources.json")

    def test_receipt_and_timetable(self):
        for path, digest in self.data["dependencies"].items():
            self.assertEqual(w.digest(Path(path)), digest)
        self.assertEqual(w.digest(w.OUTPUT / "Checked.lean"), self.data["proof_sha256"])
        self.assertEqual(w.proof(self.data), (w.OUTPUT / "Checked.lean").read_text())
        for lang in ("en", "cy"):
            self.assertEqual(sorted(self.data["instructions"][lang]["phases"]), w.DATES)
            self.assertEqual(len(self.data["instructions"][lang]["instructions"]), 5)
        self.assertEqual(sum(r["effects"] for r in self.data["effects"]["controls"].values()), 543)
        altered = deepcopy(self.data)
        del altered["instructions"]["cy"]["phases"]["2023-09-01"]
        with self.assertRaises(ValueError):
            w.proof(altered)

    def test_targets_and_child_are_distinct(self):
        effects = self.data["effects"]
        self.assertCountEqual([e["affected_label"] for e in effects["curriculum"]], w.TARGETS.keys())
        for row in effects["curriculum"]:
            self.assertEqual([x["day"] for x in row["stages"]], w.DATES)
        self.assertEqual(effects["independent_child"]["stages"][-1]["day"], "2025-09-10")
        self.assertEqual(effects["local_repeal"]["stages"][-1]["day"], "2016-04-01")

    def test_repeal_tags_can_preserve_text(self):
        self.assertEqual(self.data["flag_counts"], {"retainedRepeal": 3, "matchFalse": 24, "repealedSchedule": 1})
        self.assertEqual(len(self.data["annotations"]), 4)
        self.assertNotIn(w.LEARNING + "/section/35", self.data["flags"])
        for entry in self.data["annotations"].values():
            self.assertIn("1.9.2025", entry["welsh_note"])
            self.assertNotIn("1.9.2026", entry["welsh_note"])
            self.assertGreater(entry["retained_fragments"], 0)

    def test_dots_and_target_conditions_are_not_interchangeable(self):
        self.assertTrue(w.omitted(ET.fromstring("<p>22. . . </p>"), "22"))
        self.assertFalse(w.omitted(ET.fromstring("<p>22. an exception</p>"), "22"))
        fragment = Capture("example", "", ET.fromstring('<p id="a">year 7</p>'))
        with self.assertRaises(ValueError):
            w.clause(fragment, "a", "year 7", "relevant curriculum")
