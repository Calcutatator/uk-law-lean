import gzip
import json
from collections import Counter
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import welsh_addresses_2009 as m


class WelshAddressesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.coverage = m.read(m.OUTPUT / "coverage.json")
        with gzip.open(m.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.rows = [json.loads(line) for line in stream]
        cls.entries = {r["path"]: r for r in cls.rows}

    def check(self, n, path, kind, day=None):
        entry = self.entries[f"mwa/2009/{n}/{path}"]
        self.assertEqual((entry["kind"], entry["day"]), (kind, day))
        self.assertEqual(entry["start"], [m.START[kind]] + ([day] if day else []))
        return entry

    def test_inventory(self):
        self.assertEqual(len(self.entries), 1354)
        self.assertEqual(len(self.rows), len(self.entries))
        self.assertEqual(self.coverage["counts"], {"exact": 831, "by": 347, "open": 176})
        self.assertEqual(Counter(x["kind"] for x in self.rows), self.coverage["counts"])
        self.assertIsNone(self.coverage["in_force_denominator"])
        self.assertEqual(set(self.coverage["acts"]), set(m.ACTS))
        self.assertEqual(len({x["source_ids"][0] for x in self.rows}), 1354)
        self.assertTrue(
            all(
                x["path"].startswith(x["act"] + "/") and len(x["source_ids"]) == 1 and x["basis"]
                for x in self.rows
            )
        )

    def test_order_and_control_counts(self):
        self.assertEqual(len(self.coverage["orders"]), 8)
        self.assertEqual(self.coverage["other_records"], {"qualified": 16, "whole": 202, "remainder": 11})
        for item, record in self.coverage["orders"].items():
            self.assertEqual(record["en"]["url"], m.xml_url(item, "made"))
            self.assertEqual(record["cy"]["url"], m.xml_url(item, "made/welsh"))
            self.assertTrue(record["feed"]["complete"])
        self.assertEqual([len(x["controls"]) for x in self.coverage["orders"].values()], [4, 0, 0, 2, 0, 0, 0, 5])

    def test_learning_and_skills_staged(self):
        self.check(1, "section/1", "exact", "2009-12-07")
        self.check(1, "section/4", "by", "2010-01-01")
        self.check(1, "section/28", "by", "2011-02-14")
        self.check(1, "section/47", "by", "2011-01-19")
        self.check(1, "schedule", "by", "2011-01-19")
        self.check(1, "schedule/paragraph/10", "exact", "2011-01-19")
        self.check(1, "schedule/paragraph/11", "exact", "2009-12-07")

    def test_local_mixed_sections(self):
        self.check(2, "section/2/1", "by", "2010-04-01")
        self.check(2, "section/2/2", "exact", "2009-07-17")
        self.check(2, "section/15/7", "by", "2010-04-01")
        self.check(2, "section/15/9", "exact", "2009-07-17")
        self.check(2, "section/17/a", "by", "2011-04-01")
        self.check(2, "section/19/1/b/i", "by", "2011-04-01")
        self.check(2, "section/19/1/c", "by", "2010-04-01")
        self.check(2, "section/24/2/a", "by", "2011-04-01")
        self.check(2, "section/24/2/b", "by", "2010-04-01")
        self.check(2, "section/51/4", "exact", "2009-06-10")
        self.check(2, "section/51/3", "exact", "2010-01-01")
        self.check(2, "section/51", "by", "2010-04-01")
        self.check(2, "schedule/4", "by", "2010-04-01")

    def test_school_dates(self):
        self.check(3, "section/4", "exact", "2013-08-08")
        self.check(3, "section/9", "exact", "2013-09-02")
        self.check(3, "section/12", "exact", "2009-10-15")

    def test_appointment_is_not_publication(self):
        self.assertEqual(self.coverage["acts"][m.ACTS[3]]["counts"], {"open": 128, "exact": 71})
        self.assertEqual(self.check(4, "section/2", "open")["clock"], "noticeMissing")
        self.check(4, "section/3", "exact", "2009-12-10")
        self.check(4, "schedule", "exact", "2009-12-10")

    def test_education_versions_and_parts(self):
        self.check(5, "section/20", "exact", "2011-06-11")
        self.check(5, "section/21", "exact", "2011-09-01")
        self.check(5, "section/4/2", "exact", "2012-03-06")
        self.check(5, "section/17", "exact", "2012-02-10")
        self.assertEqual(self.check(5, "section/14/4/a", "open")["clock"], "replaced")
        self.assertEqual(self.check(5, "section/23", "open")["clock"], "unresolvedDescription")
        self.assertEqual(self.check(5, "schedule/paragraph/4", "open")["clock"], "unresolvedDescription")
        self.assertEqual(self.check(5, "schedule/paragraph/9", "open")["clock"], "omitted")
        self.check(5, "schedule/paragraph/10", "exact", "2009-12-09")
        self.assertEqual(self.coverage["acts"][m.ACTS[4]]["counts"]["open"], 48)

    def test_pilot_curtailment(self):
        pilot = self.coverage["savings"]["wsi/2012/321"]
        self.assertLess(pilot["appointed"], pilot["revoked"])
        self.assertLess(pilot["revoked"], pilot["sunset_end"])
        self.assertEqual(pilot["revoked"], "2015-01-05")

    def test_print_and_language_boundaries(self):
        first = self.coverage["cross_checks"]["localGovernment17"]
        self.assertEqual(first["order_print"][0]["pdf_page"], 5)
        for key, row in first["editions"].items():
            self.assertIn("17(1)(a)", row["order_expression"])
            self.assertEqual(row["order_dated_request"]["sha256"], row["order_original"]["sha256"])
            self.assertEqual(row["order_dated_request"]["returned_language"], key)
            self.assertEqual(row["target_print"][0]["pdf_page"], 14)
        second = self.coverage["cross_checks"]["education23"]
        self.assertEqual(second["part"], 2)
        self.assertEqual([x["pdf_page"] for x in second["order_print"]], [4, 5])
        self.assertEqual(second["editions"]["cy"]["order_dated_request"]["returned_language"], "en")
        self.assertEqual(second["xml_only"]["english_xml"], "Mesu 2009")

    def test_groups_and_replay(self):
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
        self.assertEqual(proof.count(" := by decide +kernel"), 71)
        for name, sha in self.coverage["inputs"].items():
            self.assertEqual(m.digest(Path(name)), sha, name)
        for name, sha in self.coverage["outputs"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha, name)
