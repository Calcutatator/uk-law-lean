import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import data_protection_2018 as dp
from audit.commencement_followups import match, validate


class DataProtectionTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((dp.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(dp.LEDGER) as f:
            cls.before = {(x["path"], x["territory"]): x for x in map(json.loads, f) if x["act"] == dp.A}
        with gzip.open(dp.OUTPUT / "resolutions.jsonl.gz") as f:
            cls.rows = list(map(json.loads, f))
        cls.table = {(x["path"].removeprefix(dp.A + "/"), x["territory"]): x for x in cls.rows}

    def result(self, path, t="england"):
        return self.table[path, t]["start"]

    def test_prior_state_and_untouched_decisions(self):
        self.assertEqual(len(self.rows), len(self.table))
        self.assertEqual(len(self.before), 28476)
        pending = {
            k for k, x in self.before.items() if x["start"][0] in ("extentUnresolved", "noWholeAuthorityLocated")
        }
        self.assertEqual(len(pending), 27238)
        for row in self.rows:
            k = validate(row, (dp.A,))
            pending.remove(k)
            self.assertEqual(
                match(row, self.before[k]),
                [
                    "outsidePublishedExtent"
                    if row["start"][0] == "outsidePublishedExtent"
                    else "laterEffectNeedsReview"
                ],
            )
        self.assertEqual(len(pending), 5289)
        self.assertEqual(
            Counter(x["start"][0] for x in self.rows),
            {"fullyStartedBy": 21908, "wholeStarted": 16, "outsidePublishedExtent": 25},
        )
        self.assertIsNone(self.receipt["in_force_denominator"])

    def test_partition_and_hashes(self):
        sums = Counter()
        for _, _, prior, new, n in self.receipt["groups"]:
            self.assertGreater(n, 0)
            sums[prior, tuple(new)] += n
        expected = Counter((x["prior"][0], tuple(x["start"])) for x in self.rows)
        for k, n in self.receipt["prior"].items():
            expected[k, ()] = n - sum(w for (old, _), w in expected.items() if old == k)
        self.assertEqual(sums, expected)
        self.assertEqual(sum(self.receipt["held"].values()), 5289)
        for name, sha in self.receipt["outputs"].items():
            self.assertEqual(dp.digest(dp.OUTPUT / name), sha)
        for name, sha in self.receipt["inputs"].items():
            self.assertEqual(dp.digest(Path(name)), sha)

    def test_enactment_and_staged_purposes(self):
        self.assertEqual(self.result("section/182/10/a"), ["wholeStarted", "2018-05-23"])
        self.assertEqual(self.result("section/208", "scotland"), ["fullyStartedBy", "2018-05-25"])
        self.assertEqual(self.result("section/125"), ["fullyStartedBy", "2018-07-23"])
        for n in (93, 102, 103, 104, 105, 108):
            self.assertEqual(self.result(f"section/{n}"), ["fullyStartedBy", "2019-09-16"])
        self.assertEqual(self.result("schedule/19/paragraph/227"), ["fullyStartedBy", "2019-12-03"])
        for path in (
            "section/211",
            "section/211/1",
            "schedule/6",
            "schedule/6/paragraph/62",
            "schedule/19",
            "schedule/19/paragraph/211",
        ):
            self.assertNotIn((path, "england"), self.table)
            self.assertFalse(dp.initial(dp.A + "/" + path, "england")[1])

    def test_scottish_exclusion_in_original_and_mixed_parent(self):
        for p in ("1/1", "7", "8"):
            path = "schedule/12/paragraph/" + p
            self.assertEqual(dp.initial(dp.A + "/" + path, "scotland")[1], ("outsidePublishedExtent",))
            self.assertEqual(self.result(path, "wales"), ["fullyStartedBy", "2018-05-25"])
        self.assertEqual(self.result("schedule/12/paragraph/1/1", "scotland"), ["outsidePublishedExtent"])
        for parent in ("schedule/12/paragraph/1", "schedule/12", "schedule/12A"):
            self.assertNotIn((parent, "scotland"), self.table)

    def test_receiving_law(self):
        path = "schedule/19/paragraph/187"
        self.assertEqual(self.result(path, "scotland"), ["outsidePublishedExtent"])
        self.assertEqual(self.result(path, "wales"), ["fullyStartedBy", "2018-05-25"])
        for n in (76, 201, 211):
            self.assertNotIn((f"schedule/19/paragraph/{n}", "wales"), self.table)
        for n in (199, 203, 216, 224):
            self.assertEqual(
                self.result(f"schedule/19/paragraph/{n}", "northernIreland"), ["fullyStartedBy", "2018-05-25"]
            )

    def test_received_complaints_and_other_insertions(self):
        for path, day in (
            ("section/205/4", "2021-01-01"),
            ("schedule/2/paragraph/4A", "2024-03-08"),
            ("section/164A/3", "2026-06-19"),
            ("section/164A/4", "2026-06-19"),
        ):
            self.assertEqual(self.result(path), ["fullyStartedBy", day])
            link = self.receipt["later_matches"][dp.A + "/" + path]
            self.assertEqual(link["day"], day)
            self.assertIn(link["effect"], self.table[path, "england"]["basis"])

    def test_split_and_deemed_limits(self):
        for suffix in ("106/3", "106/5", "117/4/a", "72/3"):
            self.assertIsNone(dp.insertion(dp.DU + "/section/" + suffix))
        self.assertEqual(dp.insertion(dp.DU + "/section/72/7")[1], "2026-02-05")
        self.assertEqual(dp.insertion(dp.DU + "/section/72/8")[1], "2025-08-20")
        self.assertIsNone(dp.insertion(dp.DU + "/schedule/11/paragraph/32"))

    def test_effect_controls(self):
        sources = self.receipt["sources"]
        self.assertEqual(sum(sources["appointments"].values()), 1025)
        for order in sources["orders"].values():
            self.assertTrue(order["control"]["complete"])
            self.assertEqual(order["control"]["unique_entries"], 0)
        self.assertEqual(sources["other_controls"]["uksi/2019/419"]["unique_entries"], 366)
