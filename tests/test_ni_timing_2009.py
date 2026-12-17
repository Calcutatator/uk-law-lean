import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import ni_timing_2009 as ni


class NorthernIrelandTimingTests(TestCase):
    def setUp(self):
        self.data = ni.read(ni.OUTPUT / "coverage.json")

    def read(self, n, path):
        day = self.data["acts"][f"nia/2009/{n}"]["day"]
        return ni.review_path(n, path, *ni.policy(n, day))[1][:2]

    def test_partial_routes_and_whole_dates(self):
        self.assertEqual(self.read(1, "section/9"), (ni.B, "2009-04-01"))
        self.assertEqual(self.read(1, "section/24/6"), (ni.D, "2009-01-21"))
        self.assertEqual(self.read(1, "section/24"), (ni.B, "2009-04-01"))
        self.assertEqual(self.read(6, "section/9/1"), (ni.D, "2009-08-03"))
        self.assertEqual(self.read(6, "section/9"), (ni.B, "2009-11-09"))
        self.assertEqual(self.read(8, "section/6/4"), (ni.D, "2011-10-01"))
        self.assertEqual(self.read(8, "section/6"), (ni.B, "2011-10-01"))
        self.assertEqual(self.read(8, "schedule/1/paragraph/3"), (ni.U, ""))

    def test_building_act_dependencies(self):
        self.assertEqual(self.read(4, "section/4/c"), (ni.D, "2009-08-31"))
        self.assertEqual(self.read(4, "section/4/b/i"), (ni.D, ni.MAY))
        self.assertEqual(self.read(4, "section/4"), (ni.B, ni.OCT))
        self.assertEqual(self.read(4, "section/6"), (ni.D, ni.MAY))
        self.assertEqual(self.read(4, "section/11"), (ni.D, ni.OCT))
        self.assertEqual(self.read(4, "schedule"), (ni.U, ""))
        self.assertEqual(self.read(4, "section/9"), (ni.U, ""))
        self.assertEqual(self.read(4, "section/15/3"), (ni.D, "2009-03-02"))
        self.assertIsNone(self.data["building"]["schedule_start"])
        for edition in self.data["building"]["clauses"].values():
            self.assertEqual(set(edition), {"1", "3"})
            self.assertTrue(all("the Schedule to this Order" in t for t in edition.values()))

    def test_sources_and_coverage(self):
        self.assertEqual(len(self.data["orders"]), 10)
        self.assertEqual(len(self.data["acts"]), 9)
        with gzip.open(ni.OUTPUT / "timing.jsonl.gz") as stream:
            rows = list(map(json.loads, stream))
        self.assertEqual(len({r["path"] for r in rows}), 1770)
        self.assertEqual(sum(len(r["source_ids"]) for r in rows), 1771)
        self.assertEqual(Counter(r["start"][0] for r in rows), {ni.D: 691, ni.B: 1071, ni.U: 8})
        for name, checksum in self.data["outputs"].items():
            self.assertEqual(ni.digest(ni.OUTPUT / name), checksum)
