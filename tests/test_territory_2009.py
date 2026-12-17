import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import territory_2009 as a


class TerritoryReviewTests(TestCase):
    def test_extent_must_be_unanimous_and_nonempty(self):
        for scopes in ((), (None,), ((),), (("england",), ("wales",)), (None, ("england",))):
            self.assertEqual(a.route(a.flags_for(scopes, "england"), "original", "exact", "2010-01-01"), "extentOpen")
        self.assertEqual(a.flags_for([("england",)], "wales", ["wales"]), (None,))
        self.assertEqual(a.route((False, False), "laterOnly", "open", None), "outside")
        self.assertEqual(a.route((True, True), "original", "never", None), "never")
        with self.assertRaises(ValueError):
            a.route((True,), "original", "exact", "2026-12-12")

    def test_edition_identity_does_not_propagate(self):
        one, two = {"uri": "one"}, {"uri": "two"}
        self.assertEqual(a.origin([], [one], {}), "laterOnly")
        self.assertEqual(a.origin([one], [two], {}), "ambiguous")
        self.assertEqual(a.origin([one], [one, one], {}), "ambiguous")
        self.assertEqual(a.origin([one, two], [], {}), "ambiguous")
        self.assertEqual(a.origin([one], [], {}), "original")
        self.assertEqual(a.origin([one], [], {"as_made_only": True}), "asMadeOnly")
        for code in ("ambiguous", "laterOnly", "asMadeOnly"):
            self.assertNotIn(a.route((True,), code, "exact", "2010-01-01"), a.CREDIT)

    def test_later_changes_and_dated_display_are_independent(self):
        self.assertEqual(a.follow("startOpen", False, True, "matching"), "noDate")
        self.assertEqual(a.follow("exact", True, True, "matching"), "changeReview")
        self.assertEqual(a.follow("bound", False, False, "matching"), "displayReview")
        self.assertEqual(a.follow("bound", False, True, "review"), "identityReview")
        self.assertEqual(a.follow("exact", False, True, "matching"), "matching")

    def test_paths_have_delimited_labels(self):
        k = "ukpga/2009/20"
        roots = {k + "/section/1": {"a"}, k + "/section/11": {"b"}}
        children = {k + "/section/1/1": {"c"}}
        self.assertEqual(a.relevant(k, k + "/section/1/1", roots, children), ["a", "c"])
        self.assertEqual(a.relevant(k, k + "/section/11/1", roots, children), ["b"])

    def test_counts_and_lean_cases(self):
        data = a.read(a.OUTPUT / "coverage.json")
        groups = {(tuple(k[0]), *k[1:]): row["weight"] for row in data["groups"] if (k := row["case"])}
        self.assertEqual(sum(groups.values()), 265180)
        self.assertEqual(a.proof(groups, data), (a.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(sum(data["starts"].values()), 265180)
        self.assertEqual(data["starts"]["extentOpen"], (7883 - data["recovered"]) * 4 + data["conflicts"])
        self.assertEqual(sum(data["follow_up"].values()), 265180)
        self.assertEqual(sum(data["starts"][k] for k in a.CREDIT), 265180 - data["follow_up"]["noDate"])
        self.assertIsNone(data["in_force_denominator"])
        for p, sha in data["inputs"].items():
            self.assertEqual(a.digest(Path(p)), sha)
        for p, sha in data["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)

    def test_ledgers_cover_the_union_once(self):
        data = a.read(a.OUTPUT / "coverage.json")
        with gzip.open(a.OUTPUT / "addresses.jsonl.gz") as stream:
            paths = [r["path"] for r in map(json.loads, stream)]
        self.assertEqual(len(paths), 66295)
        self.assertEqual(len(set(paths)), 66295)
        with gzip.open(a.OUTPUT / "territories.jsonl.gz") as stream:
            seen, answered = set(), Counter()
            for row in map(json.loads, stream):
                seen.add((row["path"], row["territory"]))
                answered[row["start"]] += 1
        self.assertEqual(answered, data["starts"])
        self.assertEqual(seen, {(p, area) for p in paths for area in a.AREAS})
        with gzip.open(a.OUTPUT / "effects.jsonl.gz") as stream:
            self.assertEqual(len({r["id"] for r in map(json.loads, stream)}), 8223)
