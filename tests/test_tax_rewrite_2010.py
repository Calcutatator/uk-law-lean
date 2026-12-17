from pathlib import Path
from unittest import TestCase

from audit import tax_rewrite_2010 as review
from audit.bulk_inputs import digest


class TaxTests(TestCase):
    def test_address_partition(self):
        result = review.timing.read(review.OUTPUT / "coverage.json")
        self.assertEqual(result["proof_sha256"], digest(review.OUTPUT / "Checked.lean"))
        self.assertEqual(result["totals"], {"april": 18386, "assent": 259, "split": 4})
        self.assertEqual(result["tax_unit_checks"], 1921)
        for name, sha in result["dependencies"].items():
            self.assertEqual(digest(Path(name)), sha)
        for row in result["acts"].values():
            roots = [p for b in row["bindings"] for p in b["roots"]] + row["mixed"]
            self.assertEqual(len(roots), len(set(roots)))
            self.assertEqual(set(roots), set(row["weights"]))
            self.assertEqual(sum(row["weights"].values()), row["addresses"])

    def test_scope(self):
        result = review.timing.read(review.OUTPUT / "coverage.json")
        row = result["acts"]["ukpga/2010/8"]
        self.assertCountEqual(row["mixed"], ["section/374", "section/377", "schedule/8"])
        by_day = {b["day"]: b["roots"] for b in row["bindings"]}
        early = by_day["2010-03-18"]
        self.assertNotIn("schedule/8/paragraph/32", early)
        self.assertEqual(sorted(p for p in early if p.startswith("schedule/")),
                         [f"schedule/8/paragraph/{n}" for n in (317, 318, 319, 326, 327, 328)])
        self.assertIn("section/377/1", by_day["2010-04-01"])
        self.assertIn("section/377/3", early)

    def test_no_unassigned_descendants(self):
        units = {"section/2": ("", "split"), "section/2/1": ("", "assent")}
        paths = set(units) | {"section/2/1/a"}
        self.assertEqual(len(review.group_addresses(paths, units)["section/2/1"]), 2)
        for unknown in ("section/20", "section/2/2"):
            with self.assertRaises(ValueError):
                review.group_addresses(paths | {unknown}, units)
