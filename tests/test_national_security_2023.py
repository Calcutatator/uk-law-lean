import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import additional_followups as af
from audit import national_security_2023 as n
from audit import territory_extensions as te


def read(path, territory="england"):
    result, _ = n.classify(n.ACT + "/" + path, territory)
    return result[:2] if result else None


class NationalSecurityAct(TestCase):
    def test_parts_and_their_schedules(self):
        for path in ("schedule/2", "schedule/2/paragraph/30", "schedule/6/paragraph/46/3", "schedule/12/paragraph/1/2/a"):
            self.assertEqual(read(path), (n.EXACT, n.DEC))
        self.assertEqual(read("schedule/7/paragraph/19"), (n.EXACT, n.DEC))
        for path in ("schedule/13/paragraph/1", "schedule/14", "schedule/15/paragraph/8"):
            self.assertEqual(read(path), (n.EXACT, n.JUL))
        self.assertIn(n.FIRST + "/regulation/2/a", n.classify(n.ACT + "/schedule/6/paragraph/3", "wales")[0][2])
        self.assertIn(n.ACT + "/section/27", n.classify(n.ACT + "/schedule/6/paragraph/3", "wales")[0][2])
        self.assertIn(n.SECOND + "/regulation/2", n.classify(n.ACT + "/schedule/13", "scotland")[0][2])

    def test_unappointed_part_five_stays_open(self):
        for path in ("section/84", "section/85/1/a", "section/88", "section/91/4", "schedule/16", "schedule/16/paragraph/1/3/a"):
            for t in n.TERRITORIES:
                self.assertIsNone(read(path, t))
        with self.assertRaises(ValueError):
            read("section/92")
        with self.assertRaises(ValueError):
            read("schedule/17/paragraph/1")

    def test_amendment_extent(self):
        self.assertIsNone(read("schedule/1"))
        for t in ("england", "wales", "scotland"):
            self.assertIsNone(read("schedule/1/paragraph/1", t))
            self.assertIsNone(read("schedule/1/paragraph/1/7", t))
        self.assertEqual(read("schedule/1/paragraph/1/7", "northernIreland"), (n.EXACT, n.DEC))
        for t in n.TERRITORIES:
            self.assertIsNone(read("schedule/1/paragraph/2/4", t))
            self.assertIsNone(read("schedule/1/paragraph/3", t))

    def test_insertions_not_backdated(self):
        for path in ("section/17A", "section/17C/1/a/ii", "section/33A/1", "section/33G", "section/33H/1/d",
                     "section/33/3/a/viii", "section/33/5/c", "section/96/4/ba", "section/96/6/za", "section/96/6B/b"):
            self.assertEqual(read(path), (n.EXACT, n.THREATS))
        self.assertIn(n.STATE_THREATS + "/section/2/2", n.classify(n.ACT + "/section/17B/3", "wales")[0][2])
        self.assertIn(n.STATE_THREATS + "/section/3/2", n.classify(n.ACT + "/section/33E", "wales")[0][2])
        self.assertIn(n.STATE_THREATS + "/schedule/paragraph/24/b", n.classify(n.ACT + "/section/33/5/a", "wales")[0][2])
        for path in ("schedule/7/paragraph/7/1/za", "schedule/7/paragraph/7/1/zb", "schedule/7/paragraph/7/1A/d"):
            self.assertEqual(read(path), (n.EXACT, n.WEAPONS))
        for path in ("schedule/6A", "schedule/6A/paragraph/2/b"):
            self.assertEqual(read(path), (n.EXACT, n.BODIES))
        # Original addresses already closed in the baseline are not reviewed here.
        for path in ("section/17", "section/33/3/a", "section/96/6", "section/1/1/c"):
            with self.assertRaises(ValueError):
                read(path)

    def test_staged_parents_and_omissions(self):
        for path in ("schedule/7/paragraph/7", "schedule/7/paragraph/7/1"):
            self.assertEqual(read(path), (n.BOUND, n.WEAPONS))
        for path in ("schedule/7/paragraph/7/1/a", "schedule/7/paragraph/7/1/b", "schedule/7/paragraph/7/2"):
            self.assertEqual(read(path), (n.EXACT, n.DEC))
        for path in ("schedule/7", "schedule/7/paragraph/8", "schedule/7/paragraph/8/4"):
            self.assertIsNone(read(path))
        self.assertEqual(read("schedule/7/paragraph/8/4/a"), (n.EXACT, n.DEC))

    def test_differences_fail_closed(self):
        path = n.ACT + "/schedule/6/paragraph/3"

        def synthetic(word):
            return {path: [(ET.fromstring(f"<Text>{word}</Text>"), None)]}

        with self.assertRaises(ValueError):
            n.same_address(synthetic("old"), synthetic("new"), path)
        with self.assertRaises(ValueError):
            n.classify("ukpga/2023/29/section/1", "england")
        with self.assertRaises(ValueError):
            n.classify(n.ACT + "/schedule/1/paragraph/4", "northernIreland")

    def test_two_months_from_assent(self):
        from datetime import date
        self.assertEqual(n.add_months(date(2026, 4, 29), 2).isoformat(), n.WEAPONS)

    def test_evidence(self):
        d = json.loads((n.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(d["as_of"], n.DAY)
        self.assertIsNone(d["in_force_denominator"])
        self.assertEqual(d["act"], n.ACT)
        self.assertEqual(d["baseline_open"], 10092)
        self.assertEqual(d["resolved"], 9608)
        self.assertEqual(d["still_open"], {"amendmentExtentUnverified": 72, "partFiveNotAppointed": 400,
                                           "pendingInsertion": 12})
        self.assertEqual(sum(d["schedule_entries"].values()), 228)
        self.assertEqual(d["text_checks"]["verifiedInsertion"], 219)
        self.assertEqual(len(d["insertions"]), 24)
        for k, v in d["outputs"].items():
            self.assertEqual(n.digest(n.OUTPUT / k), v)
        for k, v in d["dependencies"].items():
            self.assertEqual(n.digest(Path(k)), v)

    def test_all_rows_against_prior(self):
        old, _ = n.prior_rows()
        prior = {(r["path"], r["territory"]): r for r in old}
        counts, days = Counter(), Counter()
        with gzip.open(n.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                path, territory = af.validate(row, (n.ACT,))
                original = prior.pop((path, territory))
                self.assertEqual(te.match(row, original), te.tp.latest.ORDINARY[True])
                self.assertEqual(row, n.resolve(original, n.classify(path, territory)[0]))
                counts[row["start"][0]] += 1
                days[row["start"][1]] += 1
        self.assertEqual(counts, {n.EXACT: 9600, n.BOUND: 8})
        self.assertEqual(days, {n.DEC: 7836, n.JUL: 888, n.WEAPONS: 36, n.THREATS: 824, n.BODIES: 24})
        self.assertEqual(len(prior), 484)
        self.assertTrue(all(n.classify(p, t)[0] is None for p, t in prior))
