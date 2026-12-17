from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import editions_2010 as editions
from audit.bulk_inputs import digest


class EditionsTests(TestCase):
    def setUp(self):
        self.data = editions.read(editions.OUTPUT / "dated-sources.json")

    def test_exact_address_partitions(self):
        rows = self.data["address_counts"]
        self.assertEqual(len(rows), 91)
        total = Counter()
        for row in rows.values():
            total.update(row)
            self.assertEqual(row["shared"] + row["only_original"] + row["no_comparison"], row["original"])
            self.assertEqual(row["shared"] + row["only_dated"], row["dated"])
            self.assertEqual(row["original"] + row["only_dated"], row["distinct"])
        self.assertEqual(dict(total), self.data["totals"])
        self.assertEqual(total["distinct"], 71949)
        self.assertEqual(total["original"], 54033)
        self.assertEqual(total["no_comparison"], 248)
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(self.data["proof_sha256"], digest(editions.OUTPUT / "EditionCoverage.lean"))
        for file, sha in self.data["dependencies"].items():
            self.assertEqual(digest(Path(file)), sha, file)

    def test_local_acts_do_not_become_disappearances(self):
        self.assertEqual(self.data["without_dated"], [f"ukla/2010/{n}" for n in range(1, 6)])
        for k in self.data["without_dated"]:
            self.assertEqual(self.data["unqualified_sources"][k]["edition"], "enacted")
            self.assertEqual(self.data["address_counts"][k]["only_original"], 0)
            self.assertNotIn("sha256", self.data["by_act"][k])
        with self.assertRaises(ValueError):
            editions.local_fallback(None, "ukla/2010/1", {"error": "HTTP Error 500"})

    def test_english_total_only(self):
        views = editions.read(editions.BILINGUAL)["views"]
        for phase in ("original", "dated"):
            for k, view in views[phase].items():
                self.assertEqual(view["counts"]["en"], self.data["address_counts"][k][phase])
