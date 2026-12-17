import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import territory_extensions as ext

tp = ext.tp


def example():
    return {"act": "ukpga/2017/7", "path": "ukpga/2017/7/section/11", "territory": "england",
            "prior": ["noWholeAuthorityLocated"], "basis": "uksi/2017/209/regulation/2",
            "start": ["wholeStarted", "2017-02-24"]}


class Changes(TestCase):
    def test_annual_flag_and_territorial_exclusion(self):
        row = example()
        old = row | {"extent_reading": "insidePublishedExtent", "ordinary": ["startNeedsReview"],
                     "start": row["prior"], "whole_days": [], "remainder_days": []}
        for flag in (True, False):
            annual = old | {"reported_later_effects": flag}
            self.assertEqual(ext.match(row, annual), tp.latest.ORDINARY[flag])
            self.assertEqual(ext.match(row | {"start": [tp.OUTSIDE]}, annual), tp.OUTSIDE)
            for change in ({"reported_later_effects": 0}, {"territory": "wales"},
                           {"whole_days": ["2020-04-04"]}, {"extent_reading": "unresolvedExtent"},
                           {"start": row["start"]}, {"ordinary": [tp.OUTSIDE]}):
                with self.assertRaises(ValueError):
                    ext.match(row, annual | change)

    def test_only_the_open_territory_may_change(self):
        row = example()
        old = (row["prior"][0], "", "startNeedsReview", "displayed", "annual")
        data = {"rows": [[row["path"], 0]], "profiles": [[0] * 4], "results": [old]}
        review = ("rail", row, tp.latest.ORDINARY[False], "displayed")
        key = (row["path"], "england")
        table = {key: review}
        new, counts = ext.project(data, table)
        self.assertEqual(table, {})
        self.assertEqual(counts, {"wholeStarted": 1, old[0]: 3})
        self.assertEqual(new["profiles"][0], (0, 1, 1, 1))
        self.assertEqual(new["results"][1], old)
        with self.assertRaises(ValueError):
            ext.project(new, {key: review})
        with self.assertRaises(ValueError):
            ext.project(data, {(row["path"], "other"): review})
        with self.assertRaises(ValueError):
            ext.project(data, {key: (*review[:3], "other")})


class CombinedEvidence(TestCase):
    def test_observed_transitions_and_proofs(self):
        inv = tp.span.read(ext.OUTPUT / "coverage.json")
        old = tp.span.read(ext.BASE)
        self.assertEqual(inv["before_final"], old["totals"])
        self.assertEqual(inv["changes"], {"rail": 11508, "energy": 16315, "digital": 20058, "trade": 14596})
        self.assertEqual(inv["totals"]["unresolved"], 824330)
        self.assertEqual(sum(inv["changes"].values()), old["totals"]["unresolved"] - inv["totals"]["unresolved"])
        self.assertEqual(sum(inv["changed_ordinary"].values()), inv["resolved"])
        self.assertEqual(inv["earlier_resolved"] + inv["resolved"], 336374)
        self.assertIsNone(inv["in_force_denominator"])
        with gzip.open(ext.OUTPUT / "profiles.json.gz") as stream:
            data = json.load(stream)
        counts = Counter(i for _, i in data["rows"])
        shapes = Counter()
        for i, cells in enumerate(data["profiles"]):
            shapes[tuple(tp.project(data["results"][k]) for k in cells)] += counts[i]
        self.assertEqual(ext.proof(inv, shapes), (ext.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(ext.render(tp.packed(data)), (ext.OUTPUT / "index.html").read_text())
        self.assertEqual(sum(shapes.values()), old["addresses"])

    def test_next_three_reviews_preserve_existing_results(self):
        batch = ext.FOLLOWING
        inv = tp.span.read(batch.output / "coverage.json")
        old = tp.span.read(batch.base / "coverage.json")
        self.assertEqual(inv["before_final"], old["totals"])
        self.assertEqual(inv["changes"], {"enterprise": 11661, "finance": 10128, "markets": 12965})
        self.assertEqual(inv["totals"]["unresolved"], 789576)
        self.assertEqual(inv["resolved"], old["totals"]["unresolved"] - inv["totals"]["unresolved"])
        self.assertEqual(inv["earlier_resolved"], old["resolved"] + old["earlier_resolved"])
        self.assertEqual(inv["changed_ordinary"], {"laterEffectNeedsReview": 34740, "outsidePublishedExtent": 14})
        self.assertIsNone(inv["in_force_denominator"])
        with gzip.open(batch.output / "profiles.json.gz") as stream:
            data = json.load(stream)
        counts = Counter(i for _, i in data["rows"])
        shapes = Counter()
        for i, cells in enumerate(data["profiles"]):
            shapes[tuple(tp.project(data["results"][k]) for k in cells)] += counts[i]
        self.assertEqual(ext.proof(inv, shapes), (batch.output / "Checked.lean").read_text())
        self.assertEqual(ext.render(tp.packed(data), batch), (batch.output / "index.html").read_text())
        with gzip.open(batch.base / "profiles.json.gz") as stream:
            previous = json.load(stream)
        transitions = Counter()
        pairs = Counter((i, j) for (a, i), (b, j) in zip(previous["rows"], data["rows"], strict=True) if a == b)
        self.assertEqual(sum(pairs.values()), old["addresses"])
        for (i, j), n in pairs.items():
            for a, b in zip(previous["profiles"][i], data["profiles"][j], strict=True):
                prior, current = previous["results"][a], data["results"][b]
                if prior != current:
                    self.assertIn(prior[0], tp.OPEN)
                    self.assertNotIn(current[0], tp.OPEN)
                    transitions[current[-1]] += n
        self.assertEqual(transitions, inv["changes"])
