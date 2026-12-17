import gzip
import json
from collections import Counter
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import scottish_addresses_2009 as m


class ScottishAddressesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.coverage = m.read(m.OUTPUT / "coverage.json")
        with gzip.open(m.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.rows = [json.loads(line) for line in stream]
        cls.entries = {r["path"]: r for r in cls.rows}

    def check(self, n, path, kind, day=None):
        entry = self.entries[f"asp/2009/{n}/{path}"]
        self.assertEqual((entry["kind"], entry["day"]), (kind, day))
        self.assertEqual(entry["start"], [m.START[kind]] + ([day] if day else []))
        return entry

    def test_inventory(self):
        self.assertEqual(len(self.entries), 4661)
        self.assertEqual(len(self.rows), len(self.entries))
        self.assertEqual(self.coverage["counts"], {"exact": 3291, "by": 1018, "open": 352})
        self.assertEqual(Counter(x["kind"] for x in self.rows), self.coverage["counts"])
        self.assertIsNone(self.coverage["in_force_denominator"])
        self.assertEqual(set(self.coverage["acts"]), set(m.ACTS))
        self.assertEqual(len({x["source_ids"][0] for x in self.rows}), 4661)
        self.assertTrue(
            all(
                x["path"].startswith(x["act"] + "/") and len(x["source_ids"]) == 1 and x["basis"]
                for x in self.rows
            )
        )

    def test_reject_incomplete_lettered_split(self):
        owner = m.ACTS[5]
        roster = m.read(m.ROSTER)["acts"][owner]
        index = {p: [] for p in self.entries if p.startswith(owner + "/")}
        m.check_inventory(6, owner, roster, index)
        del index[owner + "/section/79/2/h"]
        with self.assertRaisesRegex(ValueError, "original addresses"):
            m.check_inventory(6, owner, roster, index)
        with self.assertRaisesRegex(ValueError, "Unexpected Schedule"):
            m.subject(6, "schedule/4/paragraph/1")

    def test_default_and_express_assent_differ(self):
        default = self.check(2, "schedule/5", "exact", "2009-03-10")
        self.assertEqual(default["clock"], "implicitAssent")
        express = self.check(1, "section/3", "exact", "2009-02-25")
        self.assertEqual(express["clock"], "direct")
        self.assertIn("motion restriction", express["basis"])
        self.check(3, "section/15", "exact", "2009-04-01")
        self.check(3, "schedule/paragraph/1", "exact", "2009-10-01")

    def test_pensions_mixed_introductions(self):
        for path in ["section/1", "section/1/1", "section/1/3", "schedule/1", "schedule/3"]:
            self.check(1, path, "by", "2009-09-01")
        for path in ["section/1/2", "schedule/2", "schedule/1/paragraph/7"]:
            self.check(1, path, "exact", "2009-09-01")
        for path in ["schedule/1/paragraph/8", "schedule/3/paragraph/9"]:
            self.check(1, path, "exact", "2009-02-25")

    def test_damages_retrospection_separate(self):
        self.check(4, "section/4", "by", "2009-06-17")
        self.check(4, "section/4/1", "exact", "2009-04-17")
        result = self.check(4, "section/4/3/a", "exact", "2009-06-17")
        self.assertIn("deemed effect", result["basis"])

    def test_health_boards(self):
        for path in ["section/1", "section/6", "section/6/3/a", "section/8", "schedule", "schedule/paragraph/2"]:
            self.check(5, path, "open")
        self.check(5, "section/6/2/b", "exact", "2009-04-22")
        self.check(5, "schedule/paragraph/1", "exact", "2010-01-08")

    def test_flood_letters(self):
        self.check(6, "section/79", "by", "2011-06-01")
        self.check(6, "section/79/2", "by", "2011-06-01")
        self.check(6, "section/79/2/d", "exact", "2009-11-26")
        self.check(6, "section/79/2/g/ii", "exact", "2010-12-24")
        self.check(6, "section/79/2/h", "exact", "2011-06-01")
        self.check(6, "section/79/2/i", "exact", "2010-12-24")
        self.check(6, "section/82/2/e", "exact", "2010-12-24")
        self.check(6, "section/82/2/f", "exact", "2009-11-26")

    def test_flood_purposes_and_schedules(self):
        self.check(6, "section/96/a", "by", "2010-12-24")
        self.check(6, "schedule/2/paragraph/13", "exact", "2010-11-29")
        self.check(6, "schedule/2/paragraph/12", "by", "2010-12-24")
        self.check(6, "schedule/3/paragraph/14", "exact", "2009-11-26")
        self.check(6, "schedule/3", "by", "2010-12-24")
        self.check(6, "schedule/4", "open")
        self.check(6, "section/95/3", "exact", "2009-06-16")

    def test_same_day_priority_and_conditional_scope(self):
        self.check(7, "section/1/5", "exact", "2010-04-02")
        self.check(7, "section/1/4", "by", "2010-11-14")
        self.check(7, "section/23", "exact", "2010-11-14")
        for n in (18, 19):
            self.assertIn("immediately after", self.check(7, f"section/{n}/2", "by", "2010-11-14")["basis"])
        self.assertIn("2010-03-24", self.check(8, "section/1", "open")["basis"])

    def test_remainder_exceptions(self):
        self.check(9, "section/1/4", "exact", "2009-07-14")
        self.check(9, "section/1", "by", "2010-12-01")
        self.assertIn("no separate", self.check(9, "section/15", "by", "2010-12-01")["basis"])
        self.check(9, "section/53/2/d", "exact", "2013-12-16")
        self.check(9, "section/53/2/e", "by", "2010-12-01")
        self.check(9, "section/53", "by", "2013-12-16")
        self.check(10, "schedule", "by", "2010-04-30")

    def test_designation_and_unappointed_purposes(self):
        for path in [
            "section/25",
            "section/27",
            "section/56",
            "section/99",
            "schedule/1",
            "schedule/2",
            "schedule/2/paragraph/6",
        ]:
            self.check(12, path, "open")
        self.check(12, "section/26", "exact", "2009-10-31")
        self.check(12, "section/44", "exact", "2011-01-01")
        self.check(12, "section/70", "exact", "2009-08-05")
        self.check(12, "schedule/2/paragraph/7", "exact", "2009-10-31")

    def test_all_weighted_groups_and_proof(self):
        for k, r in self.coverage["acts"].items():
            expected = Counter(
                (tuple(row["subject"]), row["clock"], tuple(row["start"])) for row in self.rows if row["act"] == k
            )
            groups = {(tuple(x["subject"]), x["clock"], tuple(x["start"])): x["count"] for x in r["groups"]}
            self.assertEqual(expected, groups)
        proof = (m.OUTPUT / "Checked.lean").read_text()
        self.assertEqual(m.proof(self.coverage), proof)
        modified = deepcopy(self.coverage)
        modified["acts"][m.ACTS[0]]["groups"][0]["count"] += 1
        self.assertNotEqual(m.proof(modified), proof)
        self.assertEqual(proof.count(" := by decide +kernel"), 32)
        for name, sha in self.coverage["inputs"].items():
            self.assertEqual(m.digest(Path(name)), sha, name)
        for name, sha in self.coverage["outputs"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha, name)
