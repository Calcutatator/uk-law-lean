from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import perpetuities_2009 as a


class PerpetuityReviewTests(TestCase):
    def setUp(self):
        self.data = a.read(a.OUTPUT / "sources.json")

    def test_schedule_correspondence_is_specific(self):
        first, second = (self.data["schedule"][v] for v in ("enacted", "dated"))
        a.compare(first, second)
        self.assertEqual(len(first["rows"]), 8)
        self.assertEqual(sum(map(len, first["rows"])), 15)
        self.assertNotEqual(first["groups"], second["groups"])
        for patch in ({"path": a.OLD}, {"start_label": "2010-04-05"}, {"extent_label": "E+W+S"}):
            with self.assertRaises(ValueError):
                a.compare(first, second | patch)
        changed = deepcopy(second)
        changed["rows"][-1] = ["The qualification has changed"]
        with self.assertRaises(ValueError):
            a.compare(first, changed)

    def test_the_raw_paths_stay_distinct(self):
        rows = self.data["schedule"]["raw_readings"]
        self.assertEqual({r["path"] for r in rows}, {a.OLD, a.NEW})
        self.assertEqual([r["territory"] for r in rows if r["follow_up"] == "displayReview"], ["england", "wales"])
        self.assertEqual(self.data["dates"], {"2009-11-12": 5, "2010-04-06": 147})

    def test_checked_sources_and_proof(self):
        self.assertEqual(len(self.data["sections"]), 24)
        self.assertEqual(a.proof(self.data), (a.OUTPUT / "Checked.lean").read_text())
        for p, sha in self.data["inputs"].items():
            self.assertEqual(a.digest(Path(p)), sha)
        for p, sha in self.data["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)
