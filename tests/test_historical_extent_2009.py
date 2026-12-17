import json
from pathlib import Path
from unittest import TestCase

from audit import historical_extent_2009 as h


class HistoricalExtentTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((h.OUTPUT / "coverage.json").read_bytes())

    def test_partition(self):
        data = self.data
        held = [p for a in data["acts"].values() for p in a["held"]]
        self.assertEqual(len(data["sources"]), 66)
        self.assertEqual(len(data["acts"]), 33)
        self.assertEqual(data["basis"].keys(), data["recovered"].keys())
        self.assertEqual(len(set(held)), 3478)
        self.assertEqual(len(held), len(set(held)))
        self.assertEqual(len(set(held) | data["recovered"].keys()), 7883)
        self.assertEqual(len(data["recovered"]), 4405)
        self.assertEqual(sum(map(len, data["recovered"].values())), 13301)
        self.assertTrue(all(b["clause"] in data["clauses"] for b in data["basis"].values()))
        self.assertTrue(all(a and a == [t for t in h.UK if t in a] for a in data["recovered"].values()))
        for name, checksum in data["inputs"].items():
            self.assertEqual(h.digest(Path(name)), checksum)
        for name, checksum in data["outputs"].items():
            self.assertEqual(h.digest(h.OUTPUT / name), checksum)

    def test_tax_scope_independent_of_commencement(self):
        self.assertEqual(self.data["acts"]["ukpga/2009/4"]["resolved"], 1537)
        self.assertEqual(self.data["acts"]["ukpga/2009/10"]["resolved"], 0)
        self.assertEqual(self.data["acts"]["ukpga/2009/10"]["original_only"], 1217)
        self.assertIsNone(h.reading(4, "schedule/1/paragraph/4")[1])
        self.assertIsNone(h.reading(4, "schedule/3")[1])
        self.assertEqual(h.reading(4, "schedule/2/paragraph/71")[1], h.UK)
        self.assertIsNone(h.reading(10, "schedule/15/paragraph/2")[1])

    def test_inherited_amendments_and_split_sections(self):
        for p in ("section/237/7", "section/237", "schedule/3/paragraph/20", "schedule/15/paragraph/7",
                  "schedule/10/paragraph/1/2", "section/250/1"):
            self.assertIsNone(h.reading(22, p)[1])
        self.assertEqual(h.reading(22, "section/237/4/a")[1], h.EW)
        self.assertEqual(h.reading(20, "section/52/2")[1], h.EW)
        self.assertIsNone(h.reading(20, "section/52/3")[1])
        self.assertEqual(h.reading(25, "section/49/1/b")[1], h.NI)
        self.assertEqual(h.reading(25, "schedule/22/paragraph/35/2")[1], h.GB)

    def test_shared_comparison(self):
        data = self.data
        delta = data["extent_conflicts"]
        self.assertFalse(delta.keys() & data["recovered"].keys())
        self.assertEqual(len(delta), 686)
        self.assertEqual(sum(map(len, delta.values())), 767)
        for p, areas in delta.items():
            source = data["comparison_basis"][p]
            self.assertEqual(set(areas), set(source["enacted"]) ^ set(source["dated"]))
        self.assertEqual(delta["ukpga/2009/20/section/85/5"], list(h.UK[2:]))
        self.assertEqual(delta["ukpga/2009/22/section/68"], list(h.NI))
        self.assertEqual(delta["ukpga/2009/22/section/129/9"], list(h.NI))
        self.assertNotIn("ukpga/2009/22/section/159", delta)

    def test_missing_metadata_is_not_negative_evidence(self):
        path = "ukpga/2009/22/section/68"
        with self.assertRaisesRegex(ValueError, "Complex comparison"):
            h.conflicts({path: []}, {path: [{"extent": None}]}, "ukpga/2009/22", 22, {})
