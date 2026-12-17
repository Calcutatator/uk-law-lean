"""Source and scope regressions for the Taxation (Cross-border Trade) Act 2018."""
import gzip
import json
import unittest
from collections import Counter

from audit import cross_border_trade_2018 as trade
from audit.additional_followups import validate


class TradeTests(unittest.TestCase):
    def rule(self, rel):
        return trade.originals(trade.ACT + "/" + rel)[1]

    def test_assent_exception_and_partial_purposes(self):
        for i in [39, 40, 44, 45, 46, 48, 49, 51, 52, 53, 54, 55, 56, 57, 58]:
            self.assertEqual(self.rule(f"section/{i}"), "assent")
        for p in ["section/41/2/b", "section/43", "schedule/8/paragraph/1", "section/29/1",
                  "schedule/7/paragraph/16/1", "schedule/7/paragraph/16/2", "schedule/7/paragraph/16/2/b",
                  "schedule/7/paragraph/1", "section/47", "section/50"]:
            self.assertEqual(trade.start(self.rule(p)), ["fullyStartedBy", trade.IP])
        for p in ["16/2/a", "16/3"]:
            self.assertEqual(trade.start(self.rule("schedule/7/paragraph/" + p)),
                             ["fullyStartedBy", "2019-04-08"])
        self.assertEqual(trade.start(self.rule("schedule/8/paragraph/14")), ["wholeStarted", "2018-12-16"])

    def test_remedies_stages(self):
        self.assertEqual(self.rule("section/13/1"), "dumping")
        for n in [4, 5]:
            sched = f"schedule/{n}"
            self.assertEqual(self.rule(sched), "remediesComplete")
            self.assertEqual(self.rule(sched + "/paragraph/22/2"), "remedies22")
            self.assertEqual(self.rule(sched + "/paragraph/29"), "dumping" if n == 4 else "remediesLast")
            self.assertEqual(self.rule(sched + "/paragraph/30"), "dumping" if n == 5 else "remediesLast")
        self.assertEqual(self.rule("schedule/3"), "preference")

    def test_exclusion_and_simultaneous_omission(self):
        for p in ["section/25", "section/26/1", "schedule/7", "schedule/7/paragraph/90", *trade.OMITTED]:
            self.assertEqual(self.rule(p), "hold")
        for p in ["schedule/7/paragraph/9", "schedule/7/paragraph/8/1", "schedule/8/paragraph/94/4/a"]:
            self.assertEqual(self.rule(p), "ip")
        self.assertEqual(trade.inserted(trade.POST + "/schedule/1/paragraph/10/3/a"), "postTransition")
        with self.assertRaises(ValueError):
            trade.inserted(trade.POST + "/schedule/2/paragraph/7/3")

    def test_no_later_or_closed_status_rewritten(self):
        row = {"act": trade.ACT, "path": trade.ACT + "/section/1", "territory": "wales",
                   "start": ["noWholeAuthorityLocated"], "ordinary": ["startNeedsReview"],
                   "extent_reading": "insidePublishedExtent", "reported_later_effects": True, "whole_days": [], "remainder_days": []}
        record = trade.transition(row, "ip", "SI 2020/1642 reg.4", False)
        self.assertEqual(validate(record, {trade.ACT}), (row["path"], "wales"))
        for changes in ({"start": ["wholeStarted", trade.ASSENT]}, {"extent_reading": "unresolvedExtent"},
                        {"remainder_days": [trade.IP]}, {"territory": "gb"}):
            with self.assertRaises(ValueError):
                trade.transition(row | changes, "ip", "basis", False)

    def test_published_ledger(self):
        inv = trade.read(trade.OUTPUT / "coverage.json")
        self.assertEqual(len(inv["sources"]), 57)
        self.assertEqual(len(inv["appointments"]), 8)
        self.assertEqual(len(inv["later"]), 510)
        self.assertEqual(len(inv["held"]), 30)
        self.assertIsNone(inv["in_force_denominator"])
        for name, sha in inv["outputs"].items():
            self.assertEqual(trade.digest(trade.OUTPUT / name), sha)
        results = trade.profile_rows()
        seen = {}
        with gzip.open(trade.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                p, t = validate(row, {trade.ACT})
                self.assertNotIn((p, t), seen)
                self.assertNotIn(p, inv["held"])
                self.assertEqual(row["prior"], [results[p][trade.TERRITORIES.index(t)][0]])
                seen[p, t] = row["start"]
        self.assertEqual(len(seen), 14596)
        self.assertEqual(Counter(v[0] for v in seen.values()), {"wholeStarted": 3612, "fullyStartedBy": 10984})
        for rel, day in [("section/1/1", trade.IP), ("schedule/7/paragraph/33/a", trade.IP),
                         ("schedule/7/paragraph/146/1/a", trade.IP), ("section/42/4A", "2021-06-10"),
                         ("schedule/4/paragraph/20/1/a", "2023-08-25"), ("schedule/5A", "2024-05-13"),
                         ("section/8/3A", "2026-03-18")]:
            for t in trade.TERRITORIES:
                self.assertEqual(seen[trade.ACT + "/" + rel, t], ["fullyStartedBy", day])

    def test_offline_source_reconstruction(self):
        check = trade.verify(trade.OfficialSources(trade.CACHE / "official", offline=True), lambda row: None)
        stored = trade.read(trade.OUTPUT / "coverage.json")
        stored.pop("outputs")
        self.assertEqual(check, stored)


if __name__ == "__main__":
    unittest.main()
