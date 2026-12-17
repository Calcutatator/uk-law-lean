from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import continuity_2010 as m


class Continuity2010Tests(TestCase):
    def test_unavailable_edition_is_distinct_from_missing_passage(self):
        old = ("a", ("text",))
        self.assertEqual(m.compare(old, None), "noComparison")
        self.assertEqual(m.compare(old, ("a", ())), "absent")
        self.assertEqual(m.compare(("a", ("  ",)), ("a", ("  ",))), "absent")
        for displayed in (True, False):
            for changes in ([], ["change"]):
                self.assertEqual(m.classify(displayed, changes, "noComparison"), "noComparison")
        self.assertEqual(m.classify(True, [], "absent"), "passageNeedsReview")

    def test_exact_displayed_text_requires_all_checks(self):
        self.assertEqual(m.compare(("a", ("text",)), ("b", ("text",))), "ambiguous")
        self.assertEqual(m.compare((None, ("text",)), (None, ("text",))), "ambiguous")
        self.assertEqual(m.compare(("a", ("text",)), ("a", ("text",))), "matching")
        self.assertEqual(m.classify(True, [], "matching"), "matchingPassages")
        self.assertEqual(m.classify(False, [], "matching"), "displayNeedsReview")
        self.assertEqual(m.classify(True, ["change"], "matching"), "changeNeedsReview")
        self.assertEqual(m.classify(False, ["change"], "absent"), "changeNeedsReview")

    def test_diagnostics_never_promote_character_differences(self):
        for before, after, kind in [
            (("“ x ”",), ("“x”",), "whitespace"),
            (("Simpson’s",), ("Simpson's",), "quotesWithPossibleSpacing"),
            (("one", "two"), ("one two",), "blockCount"),
            (("day 1",), ("day 2",), "otherCharacters"),
        ]:
            self.assertEqual(m.difference_kind(before, after), kind)
            self.assertEqual(m.classify(True, [], m.compare(("a", before), ("a", after))), "changedPassage")
        with self.assertRaises(ValueError):
            m.difference_kind(("same",), ("same",))

    def test_parent_descendant_and_unresolved_effects(self):
        changes = [("a", ["x/s/13"]), ("b", ["x/s/13/4/d"]), ("c", ["x/s/13/41"]), ("d", [])]
        self.assertEqual(m.base.overlaps("x/s/13/4", changes), ["a", "b", "d"])

    def test_unpaired_originals_have_only_enacted_fallback(self):
        inventory = m.span.read(m.EDITION)
        self.assertEqual(m.digest(m.EDITION), m.EDITION_SHA)
        self.assertEqual(set(inventory["without_dated"]), m.NO_PAIR.keys())
        self.assertEqual(sum(m.NO_PAIR.values()), 248)
        for owner, count in m.NO_PAIR.items():
            row = inventory["address_counts"][owner]
            self.assertEqual(row["no_comparison"], count)
            self.assertEqual(row["original"], count)
            self.assertEqual(row["only_original"], 0)
            self.assertEqual(row["dated"], 0)
            fallback = inventory["unqualified_sources"][owner]
            self.assertEqual(fallback["edition"], "enacted")
            self.assertEqual(fallback["sha256"], inventory["sources"][m.xml_url(owner, "enacted")])

    def test_trial_cannot_write_into_published_directory(self):
        with self.assertRaises(ValueError):
            m.run(m.OUTPUT, diagnostic=True)

    def test_ledger_verifier_rejects_spurious_second_edition(self):
        data = {"counts": {"matchingPassages": 1}, "edition_readings": {"displayed": 1},
                "differences_within_changed_passage": {}, "paired_selected": 1, "selected": 1,
                "unpaired_selected": 0}
        row = {"path": "asp/2010/1/section/1", "territory": "scotland", "act": "asp/2010/1",
               "dated_wording": ["displayedWording"], "edition_reading": "displayed", "displayed": True,
               "changes_without_territorial_filter": [], "comparison": "matching", "finding": "matchingPassages",
               "original_blocks_sha256": "abc", "dated_blocks_sha256": "abc", "difference": None}
        with TemporaryDirectory() as temp:
            work = Path(temp)
            with m.audit.json_lines(work / "pairs.jsonl.gz") as write:
                write(row)
            with m.audit.json_lines(work / "unpaired.jsonl.gz") as write:
                for owner, count in m.NO_PAIR.items():
                    for n in range(count):
                        for territory in m.span.TERRITORIES:
                            write({"path": f"{owner}/section/{n}", "act": owner, "territory": territory,
                                   "ordinary": "startNeedsReview", "finding": "noComparison",
                                   "comparison": "noComparison", "dated_blocks_sha256": None})
            m.verify_output(work, data)
            with m.audit.json_lines(work / "unpaired.jsonl.gz") as write:
                write({**row, "act": "ukla/2010/1", "path": "ukla/2010/1/section/1",
                       "finding": "noComparison", "comparison": "noComparison"})
            with self.assertRaises(ValueError):
                m.verify_output(work, data)
