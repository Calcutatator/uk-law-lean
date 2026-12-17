import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import finance_followup_2021 as f
from audit.commencement_followups import match, validate


class Finance2021Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(f.LEDGER) as lines:
            cls.previous = {(x["path"], x["territory"]): x for x in map(json.loads, lines) if x["act"] == f.ACT}
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as lines:
            cls.rows = list(map(json.loads, lines))
        cls.table = {(x["path"].removeprefix(f.ACT + "/"), x["territory"]): x for x in cls.rows}

    def result(self, path):
        return self.table[path, "england"]["start"]

    def test_expected_only_prior_open(self):
        self.assertEqual(len(self.rows), len(self.table))
        self.assertEqual(len(self.rows), 13632)
        pending = {
            k for k, x in self.previous.items() if x["start"][0] in ("extentUnresolved", "noWholeAuthorityLocated")
        }
        self.assertEqual(len(pending), 17240)
        for row in self.rows:
            k = validate(row, (f.ACT,))
            pending.remove(k)
            self.assertEqual(match(row, self.previous[k]), ["laterEffectNeedsReview"])
        self.assertEqual(len(pending), 3608)
        self.assertEqual(Counter(x["start"][0] for x in self.rows), {"fullyStartedBy": 6152, "wholeStarted": 7480})
        self.assertIsNone(self.receipt["in_force_denominator"])

    def test_proof_partition(self):
        counts = Counter()
        for _, prior, rule, new, n in self.receipt["groups"]:
            self.assertGreater(n, 0)
            self.assertEqual(new, list(f.start(rule)))
            counts[prior, tuple(new)] += n
        expected = Counter((x["prior"][0], tuple(x["start"])) for x in self.rows)
        for k, n in self.receipt["prior"].items():
            expected[k, ()] = n - sum(w for (old, _), w in expected.items() if old == k)
        self.assertEqual(counts, expected)
        self.assertEqual(sum(self.receipt["held"].values()), 3608)
        for name, sha in self.receipt["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / name), sha)
        for name, sha in self.receipt["inputs"].items():
            self.assertEqual(f.digest(Path(name)), sha)

    def test_assent_and_application(self):
        self.assertEqual(self.result("section/126/8"), ["wholeStarted", f.ASSENT])
        self.assertEqual(self.result("section/99/1"), ["wholeStarted", f.MARCH])
        self.assertEqual(self.result("section/99"), ["fullyStartedBy", f.ASSENT])
        self.assertEqual(self.result("section/38"), ["fullyStartedBy", f.ASSENT])
        self.assertEqual(self.result("schedule/19"), ["wholeStarted", f.MARCH])
        self.assertEqual(self.result("schedule/31"), ["wholeStarted", f.ASSENT])
        self.assertNotIn(("section/96", "england"), self.table)
        self.assertEqual(len(self.receipt["historical_extent"]), 10)

    def test_exceptions(self):
        for path in (
            "section/68",
            "section/68/1",
            "section/80",
            "section/80/7",
            "section/80/7/e",
            "schedule/29",
            "schedule/29/paragraph/3",
            "schedule/29/paragraph/3/3",
            "schedule/21",
            "schedule/21/paragraph/18/1",
        ):
            self.assertNotIn((path, "england"), self.table)
            self.assertEqual(f.original(f.ACT + "/" + path)[1], f.SKIP)
        self.assertEqual(self.result("section/80/7/f"), ["fullyStartedBy", f.PLASTIC])
        self.assertEqual(self.result("schedule/29/paragraph/3/2"), ["fullyStartedBy", "2023-01-01"])
        self.assertEqual(self.result("section/131"), ["fullyStartedBy", "2021-07-06"])

    def test_power_and_remainder(self):
        for number in range(24, 28):
            self.assertNotIn((f"schedule/{number}", "england"), self.table)
        self.assertEqual(self.result("schedule/26/paragraph/11/a"), ["fullyStartedBy", "2025-03-28"])
        self.assertEqual(self.result("schedule/26/paragraph/16/2"), ["fullyStartedBy", "2024-11-12"])
        self.assertEqual(self.result("section/95/1"), ["fullyStartedBy", "2026-03-31"])
        self.assertEqual(self.result("section/95/6"), ["wholeStarted", f.ASSENT])
        self.assertEqual(self.result("schedule/18"), ["fullyStartedBy", "2026-03-31"])

    def test_packaging_insertions(self):
        for path in ("section/43/2A", "section/63/3/a", "section/71/2/a", "schedule/13/paragraph/3/5"):
            self.assertEqual(self.result(path), ["fullyStartedBy", f.PLASTIC])
            self.assertIn(f.FA22, self.table[path, "england"]["basis"])
        for p in ("section/49/2A", "section/49A", "section/49B"):
            self.assertNotIn((p, "england"), self.table)
        self.assertEqual(self.receipt["controls"]["pence_per_tonne"]["2026-04-01"], 22882)

    def test_controls(self):
        orders = self.receipt["sources"]["orders"]
        self.assertEqual(sum(len(x.get("stages", [])) for x in orders.values()), 658)
        self.assertEqual(len(orders), 14)
        self.assertTrue(all(x["control"]["complete"] for x in orders.values()))
        self.assertEqual(
            set(self.receipt["controls"]["index_discrepancy"].values()),
            {"Sch. 24 para. 24(4)(5)", "Sch. 24 para. 55(4)(5)"},
        )
        self.assertEqual(len(self.receipt["controls"]["omissions"]), 11)

    def test_reporting_reference(self):
        notice = self.receipt["financial_notices"]
        self.assertEqual(notice["print"]["pdf_page"], 85)
        self.assertEqual(notice["print"]["printed_page"], 75)
        self.assertEqual(len(notice["editions"]), 3)
        for x in notice["editions"].values():
            self.assertIn(notice["wording"], x["text"])
        self.assertIsNone(notice["reporting_period_start"])
        self.assertEqual(notice["first_deadline"], "2023-01-31")
