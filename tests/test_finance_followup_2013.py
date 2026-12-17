import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import additional_followups as aggregate
from audit import commencement_followups as earlier
from audit import finance_followup_2013 as f


def clock(path):
    return f.route(f.subject(f.ACT + "/" + path))


class Finance2013(TestCase):
    def test_explicit_deeming(self):
        for p in ("section/86", "section/86/4", "section/86/5/a", "section/86/6"):
            self.assertEqual(clock(p), (f.EXACT, "1993-03-20", "ukpga/2013/29/section/86/4"))
        self.assertEqual(clock("section/8/6")[:2], (f.EXACT, "2013-04-06"))
        for p in ("section/38", "section/175", "section/181/2", "schedule/21", "schedule/49"):
            self.assertEqual(clock(p)[:2], (f.BOUND, "2013-07-17"))

    def test_splits(self):
        self.assertEqual(clock("section/52/2")[:2], (f.EXACT, "2015-04-06"))
        self.assertEqual(clock("section/52/7")[:2], (f.EXACT, "2013-04-06"))
        self.assertEqual(clock("section/52/12")[:2], (f.EXACT, f.ASSENT))
        self.assertEqual(clock("section/219/3")[:2], (f.EXACT, f.ASSENT))
        for p in (
            "section/52/6",
            "section/52",
            "section/219",
            "section/219/1",
            "schedule/46/paragraph/116/1",
            "schedule/38/paragraph/4",
            "section/192",
        ):
            self.assertEqual(clock(p)[0], f.HOLD)
        with self.assertRaises(ValueError):
            clock("section/209AB")

    def test_linked_orders(self):
        self.assertEqual(clock("section/36/1")[:2], (f.BOUND, "2013-07-19"))
        self.assertEqual(clock("section/36/2")[:2], (f.BOUND, "2014-04-01"))
        for p in ("section/36/3", "schedule/18", "schedule/18/paragraph/21"):
            status, day, basis = clock(p)
            self.assertEqual((status, day), (f.BOUND, "2014-04-01"))
            self.assertIn("uksi/2013/1817/article/2/2", basis)
            self.assertIn("uksi/2014/1962/article/2/3", basis)
        self.assertEqual(clock("schedule/2/paragraph/31")[:2], (f.BOUND, "2013-10-31"))
        self.assertEqual(clock("schedule/29/paragraph/2")[:2], (f.EXACT, f.ASSENT))
        self.assertEqual(clock("schedule/29/paragraph/3")[:2], (f.BOUND, "2014-01-01"))

    def test_never_generalise_the_early_exception(self):
        row = {
            "act": f.ACT,
            "path": f.ACT + "/section/86/2",
            "start": [f.HOLD],
            "territory": "wales",
            "reported_later_effects": True,
            "extent_reading": "insidePublishedExtent",
            "whole_days": [],
            "remainder_days": [],
        }
        valid = f.revised(row, clock("section/86"))
        self.assertEqual(aggregate.validate(valid, (f.ACT,)), (row["path"], "wales"))
        for fields in ({"basis": f.DEFAULT}, {"path": f.ACT + "/section/860"}, {"start": [f.BOUND, f.RETRO]}):
            with self.assertRaises(ValueError):
                aggregate.validate({**valid, **fields}, (f.ACT,))
        for fields in (
            {"reported_later_effects": False},
            {"whole_days": [f.ASSENT]},
            {"path": f.ACT + "/section/86/3/z"},
            {"start": [f.EXACT, f.ASSENT]},
        ):
            with self.assertRaises(ValueError):
                f.revised({**row, **fields}, clock("section/86"))

    def test_inserted_source_and_qualifications(self):
        data = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(data["orders"]["uksi/2013/1815"]["day"], "2013-09-01")
        self.assertIn("disposals on or after", data["orders"]["uksi/2013/1815"]["article"])
        self.assertIn("disposals after", data["orders"]["uksi/2013/1815"]["editorial_note"])
        self.assertEqual(len(data["residence"]["temporary"]), 11)
        review = data["insertions"]["ukpga/2016/24"]["blocks"]["section/136/7"]
        self.assertEqual(review["feed_references"], ["ukpga/2016/24/section/136/6"])
        self.assertEqual(review["target"], f.ACT + "/section/157A")
        self.assertEqual(data["remaining"], 256)
        self.assertEqual(f.proof(data), (f.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(f.report(data), (f.OUTPUT / "REPORT.md").read_text())
        for name, value in data["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / name), value)

    def test_every_resolution_joins_one_original(self):
        by_key = {}
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as lines:
            for record in map(json.loads, lines):
                key = aggregate.validate(record, (f.ACT,))
                self.assertNotIn(key, by_key)
                by_key[key] = record
        self.assertEqual(Counter(x["start"][0] for x in by_key.values()), {f.EXACT: 22924, f.BOUND: 2800})
        self.assertEqual(Counter(x["prior"][0] for x in by_key.values()), {f.HOLD: 25432, f.EXTENT: 292})
        self.assertEqual(sum(r["start"][1] == f.RETRO for r in by_key.values()), 36)
        self.assertEqual(by_key[f.ACT + "/schedule/43D", "scotland"]["start"], [f.EXACT, "2021-06-10"])
        self.assertEqual(by_key[f.ACT + "/section/157B", "wales"]["start"], [f.BOUND, "2025-03-20"])
        self.assertNotIn((f.ACT + "/section/52/6", "england"), by_key)
        with gzip.open(f.LEDGER) as lines:
            for line in lines:
                if f.ACT.encode() not in line:
                    continue
                row = json.loads(line)
                key = row["path"], row["territory"]
                if key in by_key:
                    self.assertEqual(earlier.match(by_key.pop(key), row), ["laterEffectNeedsReview"])
        self.assertFalse(by_key)
