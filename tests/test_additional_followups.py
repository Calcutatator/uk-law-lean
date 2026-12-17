import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import additional_followups as aggregate
from audit import finance_originals as finance

ACT_2013 = "ukpga/2013/29"
RETRO = ACT_2013 + "/section/86"
EARLY = {
    "act": ACT_2013,
    "path": RETRO,
    "prior": ["noWholeAuthorityLocated"],
    "territory": "northernIreland",
    "basis": RETRO + "/4",
    "start": ["wholeStarted", "1993-03-20"],
}
TERRITORIES = {"england", "wales", "scotland", "northernIreland"}


class FinanceOriginalTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.config = json.loads(finance.CONFIG.read_bytes())
        cls.receipt = json.loads((finance.OUTPUT / "coverage.json").read_bytes())
        cls.paths = {}
        with gzip.open(finance.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                cls.paths.setdefault(row["path"], []).append(row["territory"])

    def check_scope(self, owner, excluded, included):
        scope = self.config[owner]["scope"]
        for suffix in excluded:
            path = owner + "/" + suffix
            with self.subTest(path=path):
                self.assertFalse(finance.includes(owner, path, scope))
                self.assertNotIn(path, self.paths)
        for suffix in included:
            path = owner + "/" + suffix
            with self.subTest(path=path):
                self.assertTrue(finance.includes(owner, path, scope))
                self.assertCountEqual(self.paths[path], TERRITORIES)

    def test_always_in_force_excludes_sections_and_all_their_children(self):
        self.check_scope("ukpga/2019/1", ["section/87", "section/87/3"], ["section/86", "section/88/1"])
        self.check_scope(
            "ukpga/2020/14",
            [
                f"section/{s}{suffix}"
                for s, clause in ((73, 11), (74, 5), (103, 5), (104, 2))
                for suffix in ("", f"/{clause}")
            ],
            ["section/72", "section/75", "section/102", "section/105", "section/105/5"],
        )

    def test_qualified_territory_and_earlier_effect_dates(self):
        self.check_scope(
            "ukpga/2024/3",
            ["schedule/13", "schedule/13/paragraph/2", "schedule/13/paragraph/4/2/b"],
            ["schedule/12", "section/18/2", "section/33"],
        )
        self.check_scope(
            "ukpga/2025/8",
            [
                "schedule/9",
                "schedule/9/paragraph/6",
                "schedule/9/paragraph/6/1/a/i",
                "schedule/4",
                "schedule/4/paragraph/51",
                "schedule/4/paragraph/51/4",
            ],
            [
                "schedule/9/paragraph/5",
                "schedule/9/paragraph/7",
                "section/40/5",
                "schedule/4/paragraph/50",
                "schedule/4/paragraph/52",
            ],
        )

    def test_appointment_and_application_language_remains_visible(self):
        studies = self.receipt["studies"]
        for owner, path, phrase in (
            ("ukpga/2015/11", "section/20/4", "day appointed"),
            ("ukpga/2024/3", "schedule/1/paragraph/16/2", "appointed day"),
            ("ukpga/2025/8", "section/40/5", "always had effect"),
        ):
            words = studies[owner]["timing_mentions_in_scope"][path]
            self.assertIn(phrase, words)
            self.assertRegex(words, finance.TRIGGER)

    def test_all_ten_acts_respect_configured_reservations(self):
        counts = Counter()
        for path, territories in self.paths.items():
            owner = "/".join(path.split("/")[:3])
            self.assertTrue(finance.includes(owner, path, self.config[owner]["scope"]), path)
            self.assertCountEqual(territories, TERRITORIES)
            counts[owner] += len(territories)
        self.assertEqual(counts, {k: v["resolved"] for k, v in self.receipt["studies"].items()})
        self.assertEqual(counts.total(), 65764)
        self.assertEqual(counts.total(), self.receipt["resolved"])
        self.assertIsNone(self.receipt["in_force_denominator"])


class AdditionalFollowupTests(TestCase):
    def test_only_the_express_deemed_start_is_accepted_before_the_act_year(self):
        for path in (RETRO, RETRO + "/4", RETRO + "/5/a"):
            self.assertEqual(aggregate.validate(EARLY | {"path": path}, (ACT_2013,)), (path, "northernIreland"))
        with self.assertRaises(ValueError):
            aggregate.validate(EARLY, ("ukpga/2014/26",))
        for change in (
            {"act": "ukpga/2014/26"},
            {"path": RETRO + "0"},
            {"path": RETRO + "/../87"},
            {"path": RETRO + "/999"},
            {"path": RETRO + "/5/c"},
            {"basis": RETRO + "/3"},
            {"start": ["wholeStarted", "1993-03-19"]},
            {"start": ["wholeStarted", "2013-07-17"]},
            {"start": ["fullyStartedBy", "1993-03-20"]},
            {"prior": ["extentUnresolved"]},
            {"territory": "uk"},
            {"reported_later_effects": False},
            {"path": ACT_2013 + "/section/85", "start": ["wholeStarted", "2012-12-31"]},
        ):
            with self.subTest(change=change), self.assertRaises(ValueError):
                aggregate.validate(EARLY | change, (ACT_2013,))

    def test_flag_is_strict_and_an_unflagged_row_requires_an_exact_original(self):
        row = EARLY | {
            "act": "ukpga/2015/33",
            "path": "ukpga/2015/33/section/1",
            "start": ["wholeStarted", "2015-11-18"],
            "basis": "Interpretation Act 1978 s.4(b)",
        }
        prior = {
            "act": row["act"],
            "path": row["path"],
            "territory": row["territory"],
            "start": row["prior"],
            "reported_later_effects": False,
            "extent_reading": "insidePublishedExtent",
            "whole_days": [],
            "remainder_days": [],
        }
        self.assertEqual(aggregate.ordinary(row, prior), ["startedWithNoApplicableEndingLocated"])
        flagged = prior | {"reported_later_effects": True}
        self.assertEqual(aggregate.ordinary(row, flagged), ["laterEffectNeedsReview"])
        outside = row | {"start": ["outsidePublishedExtent"]}
        self.assertEqual(aggregate.ordinary(outside, flagged), ["outsidePublishedExtent"])
        for bad in (None, 0, 1, "False"):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                aggregate.ordinary(row, prior | {"reported_later_effects": bad})
        for change in (
            {"territory": "england"},
            {"extent_reading": "unresolvedExtent"},
            {"whole_days": ["2015-11-18"]},
            {"remainder_days": ["2016-01-01"]},
        ):
            with self.subTest(change=change), self.assertRaises(ValueError):
                aggregate.ordinary(row, prior | change)
        for alternative in (outside, row | {"start": ["fullyStartedBy", "2015-11-18"]}, EARLY):
            with self.subTest(alternative=alternative), self.assertRaises(ValueError):
                aggregate.ordinary(alternative, prior | {"act": alternative["act"], "path": alternative["path"]})

    def test_exported_exceptions_and_later_effects_match_the_receipts(self):
        receipt = json.loads((aggregate.OUTPUT / "coverage.json").read_bytes())
        originals = json.loads((finance.OUTPUT / "coverage.json").read_bytes())
        statuses, early, flags = Counter(), Counter(), Counter()
        with gzip.open(finance.OUTPUT / "resolutions.jsonl.gz") as stream:
            expected = {(r["path"], r["territory"]): r for r in map(json.loads, stream)}
        self.assertEqual(len(expected), originals["resolved"])
        with gzip.open(aggregate.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                flag = row.pop("reported_later_effects")
                self.assertIs(type(flag), bool)
                ordinary = row.pop("ordinary")
                owner, start = row["act"], row["start"]
                if owner in finance.ACTS:
                    self.assertEqual(row, expected.pop(aggregate.validate(row, finance.ACTS)))
                    flags[owner, flag] += 1
                    self.assertEqual(start, ["wholeStarted", originals["studies"][owner]["assent"]])
                else:
                    self.assertTrue(flag)
                if start[0] == "outsidePublishedExtent":
                    self.assertEqual(ordinary, ["outsidePublishedExtent"])
                else:
                    self.assertEqual(
                        ordinary, ["laterEffectNeedsReview" if flag else "startedWithNoApplicableEndingLocated"]
                    )
                    if start[1][:4] < owner.split("/")[1]:
                        early[aggregate.validate(row, (owner,))] += 1
                statuses[ordinary[0]] += 1
        self.assertFalse(expected)
        suffixes = ("", "/1", "/2", "/3", "/4", "/5", "/5/a", "/5/b", "/6")
        self.assertEqual(early, {(RETRO + s, t): 1 for s in suffixes for t in TERRITORIES})
        for owner, study in originals["studies"].items():
            self.assertEqual(flags[owner, True], study["later_effects"].get("reported", 0))
            self.assertEqual(flags[owner, False], study["later_effects"].get("notReported", 0))
        self.assertEqual(statuses, receipt["ordinary"])
        self.assertEqual(statuses.total(), receipt["resolved"])
        self.assertEqual(statuses.total(), receipt["before"]["unresolved"] - receipt["totals"]["unresolved"])
        self.assertIsNone(receipt["in_force_denominator"])
