import gzip
import json
from copy import deepcopy
from unittest import TestCase

from audit import assessment_2010 as assessment
from audit import primary_series_2010 as series
from audit.annual_scope_2010 import restricted
from audit.provision_assessment import Authority, Stage, wholly_covers


class AnnualAssessmentTests(TestCase):
    def test_published_ledger_separates_neighbours_and_superseded_dates(self):
        # Chapter 36 section 4 splits adjacent provisions by territory.
        # Chapter 32 section 12(4) lost the January date before it arrived.
        gb = {"england", "wales", "scotland"}
        ni = {"northernIreland"}
        expected = {
            "36/section/2/2": (gb, "2011-02-16"),
            "36/section/2/3": (ni, "2011-02-16"),
            "36/section/3/1": (gb, "2010-12-16"),
            "36/section/3/2": (ni, "2010-12-16"),
            "32/section/12/4": ({"england", "wales"}, "2011-08-01"),
            "23/schedule/1/paragraph/6": ({"scotland"}, "2011-07-01"),
        }
        rows = {"ukpga/2010/" + k: {} for k in expected}
        with gzip.open(assessment.OUTPUT / "lifecycle.jsonl.gz") as ledger:
            for line in ledger:
                if b"ukpga/2010/" not in line:
                    continue
                row = json.loads(line)
                if row["path"] in rows:
                    found = rows[row["path"]]
                    self.assertNotIn(row["territory"], found)
                    found[row["territory"]] = row["start"]
        for path, (places, day) in expected.items():
            cases = rows["ukpga/2010/" + path]
            self.assertEqual(cases.keys(), gb | ni)
            self.assertEqual({t: s[1] for t, s in cases.items() if len(s) > 1}, dict.fromkeys(places, day), path)

    def test_split_subsection_withholds_mixed_parent(self):
        owner = "ukpga/2010/38"
        section = owner + "/section/28"
        original = Authority(owner + "/section/55/1", "2010-12-17", (section,), (), None, "whole")
        rules = tuple(restricted(owner, original, {"section/28/1": ("england", "wales")}))
        def count(suffix, area):
            stage = Stage(section + suffix, original.clause, original.day, (area,), "whole")
            return sum(wholly_covers(a, stage) for a in rules)
        for area in ("scotland", "northernIreland"):
            self.assertEqual(count("", area), 0)
            self.assertEqual(count("/1", area), 0)
            self.assertEqual(count("/2", area), 1)
        for area in ("england", "wales"):
            self.assertEqual(count("", area), 1)
            self.assertEqual(count("/1", area), 1)

    def test_restrictions_cannot_expand_a_limited_order(self):
        owner = "ukpga/2010/29"
        origin = Authority("order", "2011-01-01", (owner + "/section/46",), (owner + "/section/46/2",),
                           ("wales",), "qualified")
        rule, = restricted(owner, origin, {"section/46/1": ("scotland",)})
        self.assertEqual(rule.territories, ("wales",))
        self.assertEqual(rule.quality, "qualified")
        self.assertEqual(set(rule.excluded), {owner + "/section/46/1", owner + "/section/46/2"})
        self.assertFalse(tuple(restricted(owner, origin, {"section/46": ("scotland",)})))

    def test_nontransferable_appointments(self):
        for owner, item in (("ukpga/2010/13", "uksi/2012/736"), ("ukpga/2010/15", "uksi/2021/1322")):
            record = {"orders": [{"item": item}], "review": {}}
            assessment.validate_appointments(owner, record, set())
            self.assertIn(item, record["review"]["orders_without_export"])
            with self.assertRaises(ValueError):
                assessment.validate_appointments(owner, record, {item})
            with self.assertRaises(ValueError):
                assessment.validate_appointments(owner, {"orders": [], "review": {}}, set())

    def test_order_must_belong_to_the_correct_act(self):
        owner = "ukpga/2010/38"
        evidence = {"orders": [{"item": "uksi/2011/2835", "parent": owner}], "review": {},
                    "direct_authorities": [{"basis": "enactedClause"}], "whole_act_appointments": []}
        series.compare_order_review(owner, evidence, evidence)
        for key, changed in (("orders", []), ("orders", [{"item": "uksi/2010/1277", "parent": owner}]),
                             ("direct_authorities", []), ("review", {"unexpected": True})):
            with self.assertRaises(ValueError):
                series.compare_order_review(owner, evidence | {key: changed}, evidence)

    def test_aggregate_requires_a_disjoint_complete_year(self):
        old = series.read(series.PRIOR)["annual"]
        summary = {"wholeStarted": 121840, "noWholeAuthorityLocated": 77716, "outsidePublishedExtent": 73060,
                   "fullyStartedBy": 13704, "extentUnresolved": 1476}
        row = {"year": 2010, "addresses": 71949, "territory_rows": 287796, "resolved": 0, "proof_files": 1,
               "registrations": 91, "classifications": summary, **series.span.partition(summary)}
        totals, classes = series.aggregate([row, *old])
        self.assertEqual(totals["territory_rows"], 2748440)
        self.assertEqual(classes["wholeStarted"], 549307)
        for field in ("territory_rows", "year", "whole_started", "unresolved", "resolved", "registrations"):
            changed = deepcopy(row)
            changed[field] += 1
            with self.assertRaises(ValueError):
                series.aggregate([changed, *old])
