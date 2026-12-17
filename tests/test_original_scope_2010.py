from collections import Counter
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.original_scope_2010 import OUTPUT, ROOT, check_day, partition, read


class OriginalScopeTests(TestCase):
    def test_complete_component_boundaries_and_disjoint_roots(self):
        bindings = [{"basis": "enactedClause", "roots": ["section/1"]}]
        paths = ["section/1", "section/1/2", "section/10", "section/2"]
        result = partition(paths, bindings)
        self.assertEqual(result["counts"], {"enactedClause": 2, "unresolved": 2})
        self.assertEqual(result["bands"], [[0, 2, 0], [2, 4, None]])
        self.assertEqual(result, partition(list(reversed(paths)), bindings))
        for root in ("section/1", "section/1/2", "section/3", "whole"):
            with self.subTest(root=root), self.assertRaises(ValueError):
                partition(paths, [*bindings, {"roots": [root]}])
        with self.assertRaises(ValueError):
            partition(paths * 2, bindings)

    def test_never_use_an_application_date_as_a_framework_day(self):
        owner = "nia/2010/8"
        timing = read(ROOT / "primary-timing/coverage.json")["acts"][owner]
        rule = {"basis": "enactedClause", "clause": owner + "/section/1/2",
                "day": "2010-04-12", "roots": ["section/2"]}
        with self.assertRaises(ValueError):
            check_day(owner, timing, rule, {})

    def test_published_reconciliation(self):
        data = read(OUTPUT / "coverage.json")
        self.assertEqual(data["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(len(data["acts"]), 91)
        self.assertIsNone(data["in_force_denominator"])
        self.assertEqual(data["framework_dates"], 27168)
        self.assertEqual(len(data["multiple_occurrences"]), 18)
        totals = Counter()
        for owner, row in data["acts"].items():
            counts = Counter()
            prior = 0
            for first, stop, key in row["bands"]:
                self.assertEqual(first, prior, owner)
                self.assertGreater(stop, first)
                basis = row["unbound"] if key is None else row["bindings"][key]["basis"]
                counts[basis] += stop - first
                prior = stop
            self.assertEqual(counts, row["counts"])
            self.assertEqual(prior, row["addresses"])
            totals.update(counts)
        self.assertEqual(totals, data["counts"])
        self.assertEqual(totals.total(), 54033)
        self.assertEqual(data["acts"]["ukpga/2010/2"]["counts"], {"instantUnknown": 30})
        self.assertEqual(data["acts"]["nia/2010/8"]["bindings"][0]["day"], "2010-03-26")
        self.assertEqual(data["acts"]["ukcm/2010/2"]["bindings"], [])
        eleven = data["acts"]["asp/2010/11"]["bindings"]
        roots = {p: b["day"] for b in eleven for p in b["roots"]}
        self.assertNotIn("schedule/2/paragraph/14", roots)
        self.assertEqual(roots["schedule/3/paragraph/20"], "2010-10-01")
        self.assertEqual(roots["section/31/6"], "2011-04-01")
        self.assertNotIn("section/31", roots)
