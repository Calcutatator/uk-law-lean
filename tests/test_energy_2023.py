import gzip
import json
from collections import Counter
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import energy_2023 as e
from audit.additional_followups import validate


def read(path, territory="england"):
    result = e.decision(e.address(e.ACT + "/" + path), territory)
    return result[:2] if result else None


class EnergyAct(TestCase):
    def test_partial_assent(self):
        for n in (57, 58, 81, 83, 85, 88):
            self.assertEqual(read(f"section/{n}"), (e.BOUND, e.DEC))
        self.assertEqual(read("section/81/1/a"), (e.BOUND, e.DEC))
        self.assertEqual(read("section/81/4"), (e.EXACT, e.DEC))
        for n in (65, 66):
            self.assertEqual(read(f"section/{n}"), (e.EXACT, e.ASSENT))
        self.assertEqual(read("section/178/1"), (e.EXACT, e.END))
        self.assertEqual(read("section/178/2"), (e.BOUND, e.END))

    def test_staged_parts(self):
        for n in (166, 168):
            self.assertEqual(read(f"section/{n}"), (e.BOUND, e.OCT))
            self.assertEqual(read(f"section/{n}/1"), (e.EXACT, e.END))
            self.assertEqual(read(f"section/{n}/2"), (e.EXACT, e.OCT))
        self.assertEqual(read("schedule/11"), (e.BOUND, e.OCT))
        for limb in range(1, 9):
            self.assertEqual(
                read(f"schedule/11/paragraph/{limb}"), (e.EXACT, e.END if limb in (3, 6, 7, 8) else e.OCT)
            )
        self.assertIsNone(read("schedule/11/paragraph/9"))
        self.assertEqual(read("section/299/1"), (e.EXACT, e.JAN))
        self.assertEqual(read("section/299"), (e.BOUND, e.FEES))
        self.assertEqual(read("section/299/7"), (e.EXACT, e.FEES))

    def test_removed_appointment(self):
        self.assertIsNone(read("section/303"))
        self.assertIsNone(read("section/303/2"))
        self.assertEqual(read("section/304"), (e.BOUND, e.DISPOSAL))
        self.assertEqual(read("section/304/2/a"), (e.EXACT, e.DISPOSAL))
        self.assertEqual(read("section/304/3"), (e.BOUND, e.DISPOSAL))
        self.assertEqual(read("section/305"), (e.EXACT, "2026-01-01"))
        self.assertEqual(read("schedule/22/paragraph/7"), (e.EXACT, "2026-01-01"))

    def test_scope_and_exception(self):
        for path in (
            "section/80/1",
            "section/91/13",
            "schedule/5/paragraph/2",
            "schedule/5/paragraph/5/b",
            "schedule/16/paragraph/35",
        ):
            self.assertEqual(read(path, e.NI), (e.OUT, None))
            self.assertEqual(read(path, "scotland")[0], e.EXACT)
        self.assertEqual(read("schedule/5/paragraph/4/c", e.NI), (e.EXACT, e.DEC))
        for path in ("section/80/2", "section/91", "schedule/5", "schedule/16"):
            self.assertIsNone(read(path, e.NI))
        self.assertEqual(read("section/218/1", e.NI), (e.EXACT, e.ASSENT))

    def test_no_propagation_to_unappointed_sections(self):
        for number in (205, 206, 207, 208, 210):
            self.assertIsNone(read(f"section/{number}"))
        self.assertIsNone(read("schedule/17"))
        self.assertEqual(read("schedule/18/paragraph/74"), (e.EXACT, e.ASSENT))
        self.assertEqual(read("section/284/1/a"), (e.EXACT, e.JAN))
        self.assertEqual(read("schedule/20/paragraph/3/4"), (e.EXACT, e.JAN))
        self.assertEqual(read("section/165A/2"), (e.EXACT, e.PLANS))

    def test_identity_fail_closed(self):
        with self.assertRaises(ValueError):
            e.address("ukpga/2023/5/section/284")
        path = e.ACT + "/schedule/22/paragraph/7"

        def synthetic(word):
            return {path: [(ET.fromstring(f"<Text>{word}</Text>"), None)]}

        with self.assertRaises(ValueError):
            e.same_address(
                synthetic("International Monetary Fund"), synthetic("international Monetary Funds"), path
            )

    def test_authority_and_report(self):
        receipt = json.loads((e.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(receipt["orders"][e.FIRST]["removal"]["amended_day"], "2024-01-30")
        self.assertEqual(receipt["notice"]["published"][:10], "2026-01-21")
        self.assertEqual(receipt["notice"]["entry_into_force"], "2026-01-01")
        self.assertEqual(receipt["insertion"]["later_text_confirmed"], "2026-01-01")
        self.assertEqual(len(receipt["wording"]["utilities_33_1"]), 2)
        self.assertEqual(set(receipt["editorial_citations"]), {"65", "66", "88"})
        self.assertEqual(sum(receipt["linked_schedule_paragraphs"].values()), 136)
        for name, value in receipt["outputs"].items():
            self.assertEqual(e.digest(e.OUTPUT / name), value)

    def test_all_rows_match_profile(self):
        old, _ = e.prior_rows()
        prior = {(r["path"], r["territory"]): r for r in old}
        counts = Counter()
        flags = Counter()
        with gzip.open(e.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                path, territory = validate(row, (e.ACT,))
                original = prior.pop((path, territory))
                self.assertEqual(original["start"], row["prior"])
                self.assertEqual(row, e.resolve(original, e.decision(e.address(path), territory)))
                counts[row["start"][0]] += 1
                flags[original["reported_later_effects"]] += 1
        self.assertEqual(counts, {e.EXACT: 15768, e.BOUND: 538, e.OUT: 9})
        self.assertEqual(flags, {False: 16240, True: 75})
        self.assertEqual(len(prior), 378)
        self.assertTrue(all(e.decision(e.address(p), t) is None for p, t in prior))
