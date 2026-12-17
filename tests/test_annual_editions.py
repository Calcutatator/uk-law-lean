import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit.annual_editions import compare, proof
from audit.annual_timing_2012 import CAPTURE, ROOT
from audit.bulk_inputs import digest


class AnnualEditionTests(TestCase):
    def test_unavailable_is_not_an_empty_edition(self):
        missing = compare({"s1", "s2"}, None)
        empty = compare({"s1", "s2"}, set())
        self.assertEqual((missing["no_comparison"], missing["only_original"]), (2, 0))
        self.assertEqual((empty["no_comparison"], empty["only_original"]), (0, 2))

    def test_edition_union(self):
        self.assertEqual(compare({"a", "b"}, {"b", "c", "d"}), {
            "original": 2, "dated": 3, "shared": 1, "only_original": 1, "only_dated": 2,
            "no_comparison": 0, "distinct": 4})

    def test_inventory_and_proof(self):
        data = json.loads((ROOT / "dated-sources.json").read_bytes())
        self.assertEqual(data["original_capture_sha256"], CAPTURE)
        self.assertEqual(data["comparison_sha256"], digest(Path("audit/annual_editions.py")))
        unavailable = {k for k, v in data["by_act"].items() if "edition" not in v}
        self.assertEqual(unavailable, {"ukla/2012/1", "ukla/2012/2"})
        self.assertEqual(data["by_act"].keys(), data["address_counts"].keys())
        observed = Counter()
        for name, row in data["address_counts"].items():
            self.assertEqual(name in unavailable, row["no_comparison"] > 0)
            self.assertEqual(row["distinct"], row["original"] + row["only_dated"])
            self.assertEqual(row["distinct"], row["dated"] + row["only_original"] + row["no_comparison"])
            observed.update(row)
        self.assertEqual(observed, data["totals"])
        self.assertEqual(observed["distinct"], 36927)
        path = ROOT / "EditionCoverage.lean"
        self.assertEqual(path.read_text(), proof(data["address_counts"], data["totals"]))
        self.assertEqual(data["proof_sha256"], digest(path))
