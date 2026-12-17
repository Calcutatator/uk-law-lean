import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import territory_reopenings as reopen

tp = reopen.tp


class Reopenings(TestCase):
    def test_only_dated_annual_results_at_held_addresses_change(self):
        inv = tp.span.read(reopen.OUTPUT / "coverage.json")
        old = tp.span.read(reopen.BASE / "coverage.json")
        self.assertEqual(inv["before_final"], old["totals"])
        self.assertEqual((inv["reopened"], inv["reopened_addresses"], inv["resolved"]), (86952, 29470, 0))
        self.assertEqual(inv["earlier_resolved"], old["earlier_resolved"] + old["resolved"])
        self.assertEqual(inv["totals"]["unresolved"], 849428)
        self.assertEqual((inv["confirmed"], inv["confirmed_addresses"]), (8325, 4382))
        self.assertEqual(inv["reopened"] + inv["confirmed"], 95277)
        self.assertEqual({m["old"]: m["pairs"] for m in inv["movements"]}, {"fullyStartedBy": 23899, "wholeStarted": 63053})
        self.assertIsNone(inv["in_force_denominator"])
        for name, sha in inv["outputs"].items():
            self.assertEqual(reopen.digest(reopen.OUTPUT / name), sha)
        with gzip.open(reopen.OUTPUT / reopen.LEDGER) as stream:
            records = {(r["path"], r["territory"]): r for r in map(json.loads, stream)}
        self.assertEqual(len(records), 86952)
        self.assertEqual(Counter(r["act"] for r in records.values()), inv["reopened_by_act"])
        self.assertEqual((len(inv["reopened_by_act"]), inv["rule_acts"], inv["reopened_by_act"]["ukpga/2016/25"]), (132, 162, 730))
        with gzip.open(reopen.BASE / "profiles.json.gz") as stream:
            previous = json.load(stream)
        with gzip.open(reopen.OUTPUT / "profiles.json.gz") as stream:
            data = json.load(stream)
        changed = 0
        for (a, i), (b, j) in zip(previous["rows"], data["rows"], strict=True):
            self.assertEqual(a, b)
            for t, x, y in zip(tp.TERRITORIES, previous["profiles"][i], data["profiles"][j], strict=True):
                prior, current = previous["results"][x], data["results"][y]
                if prior != current:
                    record = records[a, t]
                    self.assertEqual(prior[:2] + [prior[4]], [*record["prior"], "annual"])
                    self.assertEqual(current, ["extentUnresolved", "", "startNeedsReview", prior[3], "reopened"])
                    self.assertTrue(a.startswith(record["act"] + "/") and record["basis"].startswith(record["act"] + "/"))
                    changed += 1
        self.assertEqual(changed, 86952)
        counts = Counter(i for _, i in data["rows"])
        shapes = Counter()
        for i, cells in enumerate(data["profiles"]):
            shapes[tuple(tp.project(data["results"][k]) for k in cells)] += counts[i]
        self.assertEqual(reopen.proof(inv, shapes), (reopen.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(reopen.render(tp.packed(data)), (reopen.OUTPUT / "index.html").read_text())
        self.assertEqual(reopen.report(inv), (reopen.OUTPUT / "REPORT.md").read_text())

    def test_other_reviews_and_open_results_are_left_alone(self):
        row = ["ukpga/2016/25/schedule/10/paragraph/8", 0]
        base = {"rows": [row], "profiles": [[0, 0, 0, 1]],
                "results": [["wholeStarted", "2018-06-27", "laterEffectNeedsReview", "displayed", "annual"],
                            ["noWholeAuthorityLocated", "", "startNeedsReview", "displayed", "annual"]]}
        annual = {(row[0], t): {"act": "ukpga/2016/25", "start": ["wholeStarted", "2018-06-27"],
                                "extent_reading": "insidePublishedExtent", "ordinary": ["laterEffectNeedsReview"],
                                "edition_reading": "displayed"} for t in tp.TERRITORIES}
        paths = {row[0]: "ukpga/2016/25/section/272/5"}
        data, counts, records, kept, confirmed = reopen.project(base, paths, annual)
        self.assertEqual(counts, {"extentUnresolved": 3, "noWholeAuthorityLocated": 1})
        self.assertEqual((len(records), kept, {r["basis"] for r in records}), (3, {}, {paths[row[0]]}))
        mixed = base | {"profiles": [[0, 2, 0, 1]],
                        "results": base["results"] + [["wholeStarted", "2018-06-27", "laterEffectNeedsReview", "displayed", "first"]]}
        data, counts, records, kept, confirmed = reopen.project(mixed, paths, annual)
        self.assertEqual((len(records), kept, counts["wholeStarted"]), (2, {"first": 1}, 1))
        verified = {row[0]: {"extends": ["england", "wales"], "targets": ["ukpga/1997/50"]}}
        data, counts, records, kept, confirmed = reopen.project(base, paths, annual, verified)
        self.assertEqual(counts, {"wholeStarted": 2, "extentUnresolved": 1, "noWholeAuthorityLocated": 1})
        self.assertEqual(({r["territory"]: r["reason"] for r in records}, {r["territory"] for r in confirmed}),
                         ({"scotland": "amendedProvisionElsewhere"}, {"england", "wales"}))
        self.assertEqual(set(reopen.targets.TERRITORY.values()), set(tp.TERRITORIES))
        self.assertEqual(reopen.targets.JURISDICTION, {"E", "W", "E+W", "S", "N.I."})
        with self.assertRaises(ValueError):
            reopen.project(base, paths, {k: v | {"start": ["wholeStarted", "2018-06-28"]} for k, v in annual.items()})
        with self.assertRaises(ValueError):
            reopen.project(base, {}, annual)

    def test_rules_are_quoted_and_the_first_act_keeps_its_held_addresses(self):
        rules = reopen.json.loads(reopen.RULES.read_bytes())
        self.assertEqual(len(rules), 162)
        for act, spec in rules.items():
            self.assertTrue(all(reopen.RULE.search(words) for words in spec["rules"].values()), act)
        act = reopen.powers.ACT
        before = reopen.powers.inventory()["before"]
        self.assertEqual(reopen.amending(before, act, rules[act]["whole"]), reopen.powers.amending(before))
        self.assertFalse(reopen.RULE.search("Any repeal in paragraph 84 has effect to the same extent as the provision"))
