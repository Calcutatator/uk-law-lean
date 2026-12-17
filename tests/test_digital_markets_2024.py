import gzip
import json
import unittest
from collections import Counter

from audit import digital_markets_2024 as dm
from audit.additional_followups import validate


class DigitalMarketsTests(unittest.TestCase):
    def test_title_comparison_and_exact_commencements(self):
        record = json.loads((dm.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(len(record["wording"]), 2)
        for path, page in (("section/116/6/a", 90), ("section/317", 237)):
            hit = record["wording"][dm.ACT + "/" + path]
            self.assertEqual(hit["pdf_page"], page)
            self.assertEqual(hit["phrase"].replace("Consumer Act", "Consumers Act"), dm.TITLE)
            self.assertNotEqual(hit["phrase"], hit["correct_title"])
            self.assertEqual(set(hit["receiving"]), {dm.JAN, str(dm.AS_OF)})
            self.assertEqual(self.start(path), ("wholeStarted", dm.JAN))

    def start(self, path, t="england"):
        return dm.route(f"{dm.ACT}/{path}", t)[2]

    def test_exact_consumer_cases_and_exceptions(self):
        for path in ("section/225", "section/237/7", "section/252", "schedule/20/paragraph/13/4"):
            self.assertEqual(self.start(path), ("wholeStarted", dm.APR))
        for n in (232, 234, 235, *range(253, 282)):
            self.assertEqual(self.start(f"section/{n}"), ())
        for path in ("schedule/22", "schedule/23", "schedule/29/paragraph/1", "section/146/7"):
            self.assertEqual(self.start(path), ())
        self.assertEqual(self.start("section/251/1"), ("fullyStartedBy", dm.APR))
        self.assertEqual(self.start("section/290"), ("fullyStartedBy", dm.SAVINGS))
        self.assertEqual(self.start("section/295"), ("fullyStartedBy", dm.ADR))

    def test_stage_and_insertion(self):
        self.assertEqual(self.start("section/327/1"), ("fullyStartedBy", dm.JAN))
        self.assertEqual(self.start("section/327/2"), ("fullyStartedBy", dm.APR))
        self.assertEqual(self.start("section/327/3/b"), ())
        for t in dm.TERRITORIES:
            self.assertEqual(dm.route(dm.INSERT, t)[2], ("fullyStartedBy", "2026-10-29"))
            self.assertEqual(self.start("section/151/1", t), ("fullyStartedBy", dm.APR))

    def test_split_consequential_paragraphs(self):
        for n, a, b in ((16, dm.JAN, dm.APR), (20, dm.APR, dm.JAN)):
            root = f"schedule/30/paragraph/{n}"
            self.assertEqual(self.start(root), ("fullyStartedBy", dm.APR))
            self.assertEqual(self.start(root + "/a"), ("fullyStartedBy", a))
            self.assertEqual(self.start(root + "/b"), ("fullyStartedBy", b))
            self.assertEqual(self.start(root, "northernIreland"), ("outsidePublishedExtent",))

    def test_amendment_targets_and_parent_mixed_extent(self):
        for path, t in (
            ("section/99/1", "northernIreland"),
            ("section/99/2", "scotland"),
            ("section/328", "scotland"),
            ("section/115", "northernIreland"),
            ("section/216/5", "northernIreland"),
            ("schedule/27/paragraph/1", "england"),
        ):
            self.assertEqual(self.start(path, t), ("outsidePublishedExtent",))
        self.assertEqual(self.start("section/99"), ())
        for n in ("99/2", "328"):
            self.assertEqual(self.start("section/" + n, "northernIreland"), ("fullyStartedBy", dm.JAN))
        self.assertEqual(self.start("schedule/27/paragraph/1", "scotland"), ("fullyStartedBy", dm.ADR))

    def test_saved_ledger_excludes_prior_decisions(self):
        record = json.loads((dm.OUTPUT / "coverage.json").read_bytes())
        for file, h in record["outputs"].items():
            self.assertEqual(dm.digest(dm.OUTPUT / file), h)
        seen = set()
        c = Counter()
        with gzip.open(dm.OUTPUT / "resolutions.jsonl.gz") as f:
            for line in f:
                r = json.loads(line)
                key = validate(r, (dm.ACT,))
                self.assertNotIn(key, seen)
                seen.add(key)
                self.assertEqual(r["prior"], ["noWholeAuthorityLocated"])
                self.assertEqual(list(dm.route(*key)[2]), r["start"])
                c[r["start"][0]] += 1
        self.assertEqual(dict(c), record["counts"])
        self.assertEqual(len(seen), record["resolved"])
        self.assertEqual(len(seen) + record["remaining_open"], 23076)
        self.assertIsNone(record["in_force_denominator"])
