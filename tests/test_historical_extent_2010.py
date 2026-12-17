import json
from unittest import TestCase

from audit.annual_provisions import apply_extent
from audit.bulk_inputs import digest
from audit.historical_extent_2010 import (
    ALL,
    DATES,
    EW,
    NO_EDITION_NEEDED,
    OUTPUT,
    S,
    history,
    plan,
    resolve,
    specific,
    why_unknown,
)
from audit.provision_versions import Scope, Variant


def trial(areas=EW, marker="ordinary", matched=True):
    return "2011-01-01", Variant(Scope(areas, marker=marker), ALL, False, False), matched


class HistoricalExtent2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.result = json.loads((OUTPUT / "coverage.json").read_bytes())

    def test_partition_and_no_overwrite(self):
        inventory = json.loads(DATES.read_bytes())
        self.assertEqual(self.result["year"], 2010)
        self.assertEqual(self.result["dependencies"][str(DATES)], digest(DATES))
        self.assertEqual(sum(self.result["counts"].values()), 5576)
        self.assertEqual(self.result["no_comparison"], 248)
        self.assertEqual(len(self.result["acts"]), 49)
        for owner, row in self.result["acts"].items():
            counts = inventory["address_counts"][owner]
            self.assertEqual(row["absent_addresses"], counts["only_original"] + counts["no_comparison"])
            self.assertFalse(row["recovered"].keys() & set(row["unresolved"]))
            self.assertEqual(len(row["recovered"]) + len(row["unresolved"]), row["absent_addresses"])
            self.assertEqual(set(row["unresolved"]), row["unresolved_reason"].keys())
            self.assertTrue(row["clauses"].keys() <= row["recovered"].keys())
            self.assertTrue(all(k.startswith(owner + "/") for k in row["recovered"]))
        owner = "ukpga/2010/38"
        row = self.result["acts"][owner]
        old = {k: [{"extent": None}] for k in row["recovered"]}
        updated, _ = apply_extent(owner, (old, {}), row)
        self.assertEqual(updated[owner + "/section/28/1"][0]["extent"], EW)
        self.assertIsNone(old[owner + "/section/28/1"][0]["extent"])
        with self.assertRaisesRegex(ValueError, "replace dated evidence"):
            apply_extent(owner, (old, {owner + "/section/28/1": [{}]}), row)

    def test_local_acts_are_unpaired_and_unresolved(self):
        for n in range(1, 6):
            row = self.result["acts"][f"ukla/2010/{n}"]
            self.assertEqual(row["comparison"], "noComparison")
            self.assertFalse(row["recovered"])
            self.assertEqual(set(row["unresolved_reason"].values()), {"noDatedEdition"})

    def test_territorial_exceptions_are_separate(self):
        acts = self.result["acts"]
        for n, k, expected in [(38, "section/28/1", EW), (38, "section/28/2", ALL),
                               (17, "section/16", S), (17, "section/14", EW),
                               (9, "section/11", S), (9, "section/19", EW)]:
            owner = f"ukpga/2010/{n}"
            results = [tuple(v) for p, v in acts[owner]["recovered"].items()
                       if p == f"{owner}/{k}" or p.startswith(f"{owner}/{k}/")]
            self.assertTrue(results)
            self.assertEqual(set(results), {expected})
        words = {"section/1183/1": "This Act extends to England and Wales, Scotland and Northern Ireland (but see subsection (2)).",
                 "section/1183/2": "An amendment, repeal or revocation contained in Schedule 1 or 3 has the same extent as the provision amended, repealed or revoked."}
        self.assertEqual(specific("ukpga/2010/4", "schedule/1/paragraph/4", words, None), (None, None))
        self.assertEqual(specific("ukpga/2010/4", "section/5", words, None)[1], ALL)

    def test_incomplete_or_conflicting_observations(self):
        self.assertEqual(resolve([trial()], None), ("displayedEarlier", EW))
        self.assertEqual(resolve([trial(marker="prospective")], None), ("unresolved", None))
        self.assertEqual(resolve([trial(matched=False)], ALL), ("expressClause", ALL))
        self.assertEqual(resolve([trial(), trial(S)], None), ("unresolved", None))
        self.assertEqual(why_unknown([trial(), trial(S)]), "conflictingEarlierExtents")
        with self.assertRaisesRegex(ValueError, "Conflicting territorial evidence"):
            resolve([trial()], S)

    def test_repeated_addresses_and_prospective_suppression(self):
        acts = self.result["acts"]
        self.assertEqual(acts["ukpga/2010/17"]["unresolved_reason"]["ukpga/2010/17/section/21/2"],
                         "originalRequiresReview")
        self.assertEqual(acts["nia/2010/13"]["unresolved_reason"]["nia/2010/13/section/15/1"],
                         "notDisplayedAtMatchedDate")
        self.assertFalse(history.matching("subsection (1)", "subsection (2)"))
        self.assertTrue(history.matching("Council’s", "Council's"))

    def test_capture_budget_and_kernel_inputs(self):
        captures = json.loads((OUTPUT / "sources.json").read_bytes())
        self.assertEqual({k: sorted(v) for k, v in captures.items()}, {k: sorted(v) for k, v in plan().items()})
        self.assertTrue(all(len(v) <= 2 for v in captures.values()))
        self.assertFalse(captures.keys() & NO_EDITION_NEEDED)
        self.assertEqual(digest(OUTPUT / "sources.json"), self.result["capture_sha256"])
        self.assertEqual(digest(OUTPUT / "Checked.lean"), self.result["proof_sha256"])
        self.assertEqual(self.result["proof_rows"] + self.result["counts"]["originalRequiresReview"], 5576)
