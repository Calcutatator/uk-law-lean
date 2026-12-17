import json
from collections import Counter
from unittest import TestCase

from audit import waste_extent_2021 as audit
from audit.territory_profiles import FINAL, adjusted, apply


class ExtentTests(TestCase):
    def test_explicit_and_reserved_targets(self):
        for suffix in ("56", "57", "57/7", "58", "58/2", "58/3", "62", "62/9", "62/11",
                       "63", "64", "64/4", "65", "65/2", "66", "68", "71", "73", "700/a"):
            self.assertIsNone(audit.selected(audit.ACT + "/section/" + suffix), suffix)
        self.assertIsNone(audit.selected(audit.ACT + "/schedule/110"))
        self.assertIsNone(audit.selected("ukpga/2021/31/section/70/a"))

    def test_lettered_sections_and_schedule(self):
        rows = json.loads((audit.OUTPUT / "coverage.json").read_bytes())["decisions"]
        keys = {(r["path"].removeprefix(audit.ACT + "/"), r["territory"]) for r in rows}
        self.assertEqual(len(keys), len(rows))
        self.assertEqual({k for k in keys if k[0].startswith("section/70")},
                         {("section/70" + suffix, audit.NI) for suffix in ("", "/a", "/b")})
        self.assertEqual(sum(p.startswith("schedule/11") for p, _ in keys), 52)
        self.assertEqual({area for p, area in keys if p == "section/65/5/b"}, set(audit.GB))
        self.assertEqual(Counter(r["prior"][0] for r in rows), {"noWholeAuthorityLocated": 131, "wholeStarted": 67})
        self.assertTrue(all(r["ordinary"] == r["start"] == [audit.OUTSIDE] for r in rows))

    def test_positive_corrections_never_count_as_resolved_unknowns(self):
        current, records = adjusted()
        self.assertEqual({r[0] for r in records.values()}, set(FINAL))
        self.assertEqual(len(records), 365)
        self.assertEqual(len({p for p, t in records}), 210)
        self.assertEqual(current["before_final"]["unresolved"] - current["totals"]["unresolved"], 246)
        self.assertEqual(current["totals"]["outside_extent"] - current["before_final"]["outside_extent"], 364)
        self.assertEqual(current["totals"]["territory_rows"], 2748440)

    def test_unexpected_old_start_or_warning_is_rejected(self):
        _, records = adjusted()
        key = audit.ACT + "/section/70/b", audit.NI
        source, decision = records[key]
        row = {"act": audit.ACT, "path": key[0], "territory": key[1], "extent_reading": "insidePublishedExtent",
                   "start": decision["prior"], "ordinary": ["laterEffectNeedsReview"], "edition_reading": "displayed",
                   "reported_later_effects": True}
        self.assertEqual(apply(row, {key: (source, decision)}, {})[0], audit.OUTSIDE)
        for change in ({"reported_later_effects": False}, {"start": ["wholeStarted", "2021-11-09"]},
                       {"ordinary": ["startNeedsReview"]}, {"extent_reading": "unresolvedExtent"}):
            with self.assertRaises(ValueError):
                apply(row | change, {key: (source, decision)}, {})
