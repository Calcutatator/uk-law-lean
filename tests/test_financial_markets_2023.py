import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import financial_markets_2023 as f
from audit import territory_extensions as te


def read(path):
    result, _ = f.classify(f.ACT + "/" + path)
    return result[:2] if result else None


class FinancialMarketsAct(TestCase):
    def test_partial_clocks_and_omission(self):
        for path in (
            "section/1",
            "section/1/1",
            "section/1/3",
            "section/1/3/b",
            "section/2/1",
            "section/56",
            "schedule/1/a",
            "schedule/10/paragraph/17/a",
            "schedule/2/paragraph/19/b",
        ):
            self.assertIsNone(read(path))
        for path in ("section/1/2/a", "section/1/6", "section/2/3", "section/3", "section/7"):
            self.assertEqual(read(path), (f.EXACT, f.JUL))
        self.assertEqual(read("schedule/2/paragraph/51"), (f.EXACT, f.ASSENT))
        self.assertEqual(read("schedule/2/paragraph/17"), (f.BOUND, f.TRADING_REST))
        self.assertEqual(read("schedule/2/paragraph/47"), (f.EXACT, f.LATER_TRADING))
        self.assertEqual(read("schedule/2/paragraph/48"), (f.EXACT, f.LATER_TRADING))

    def test_insertions_not_backdated(self):
        self.assertEqual(read("section/17/3/b"), (f.EXACT, f.AUG))
        self.assertEqual(read("section/17/3"), (f.EXACT, f.AUG))
        for limb in ("ba", "ea", "eb", "j"):
            self.assertEqual(read("section/17/3/" + limb), (f.EXACT, f.FIRST_ADD))
        for limb in ("za", "zb", "zc", "zd", "ze", "bza", "bzb", "bzc", "bb", "ec"):
            self.assertEqual(read("section/17/3/" + limb), (f.EXACT, f.LAST_ADD))

    def test_complementary_appointments(self):
        self.assertEqual(read("section/9"), (f.BOUND, f.JAN))
        self.assertEqual(read("section/9/6"), (f.EXACT, f.AUG))
        self.assertEqual(read("section/20/3"), (f.BOUND, f.PROMO))
        self.assertEqual(read("section/20/5/a"), (f.EXACT, f.PROMO))
        self.assertEqual(read("schedule/5/paragraph/5"), (f.EXACT, f.PROMO))
        self.assertEqual(read("schedule/5/paragraph/6"), (f.BOUND, f.PROMO))
        self.assertEqual(read("section/27"), (f.BOUND, f.TARGETS))
        self.assertEqual(read("section/43/1"), (f.EXACT, f.AUG))
        self.assertEqual(read("section/43/2"), (f.BOUND, f.PANELS))
        self.assertEqual(read("section/48"), (f.BOUND, f.FEB))
        for p in ("section/50", "section/50/7", "section/50/7/g", "schedule/7/paragraph/7"):
            self.assertEqual(read(p), (f.BOUND, f.PANELS))
        for p in ("section/50/7/f", "section/50/7/h", "section/50/12", "section/50/a", "section/50/b"):
            self.assertEqual(read(p), (f.EXACT, f.JAN))
        self.assertEqual(read("schedule/7"), (f.BOUND, f.TARGETS))
        self.assertEqual(read("schedule/7/paragraph/3"), (f.BOUND, f.TARGETS))
        self.assertEqual(read("schedule/6/paragraph/48"), (f.EXACT, f.AUG))

    def test_resolution_split(self):
        start = "schedule/11/paragraph/"
        self.assertEqual(read("schedule/11"), (f.BOUND, f.END))
        self.assertEqual(read("section/57"), (f.BOUND, f.END))
        for n in (16, 20, 75, 76, 78, 85, 87, 154, 165):
            self.assertEqual(read(start + str(n)), (f.EXACT, f.AUG))
        for n, first, total in [
            (3, {9, 10, 11}, 13),
            (13, {5, 6, 7}, 11),
            (22, {10, 11, 12}, 12),
            (25, {2, 3, 5, 8}, 8),
            (32, {3, 4, 5}, 5),
        ]:
            self.assertEqual(read(start + str(n)), (f.BOUND, f.END))
            for sub in range(1, total + 1):
                self.assertEqual(read(f"{start}{n}/{sub}"), (f.EXACT, f.AUG if sub in first else f.END))
        self.assertEqual(read(start + "17/10/c"), (f.EXACT, f.END))
        self.assertIn("subject to regulation 14", f.ccp(162, 0)[2])
        for path in (start + "166", start + "22/13"):
            with self.assertRaises(ValueError):
                read(path)

    def test_differences_fail_closed(self):
        with self.assertRaises(ValueError):
            f.classify("ukpga/2000/8/section/409B")
        for suffix in ("section/19/9", "section/50/8", "schedule/2/paragraph/33", "section/3"):
            path = f.ACT + "/" + suffix

            def synthetic(word, path=path):
                return {path: [(ET.fromstring(f"<Text>{word}</Text>"), None)]}

            with self.assertRaises(ValueError):
                f.same_address(synthetic("old"), synthetic("new"), path, {})

    def test_evidence(self):
        d = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(d["as_of"], f.DAY)
        self.assertIsNone(d["in_force_denominator"])
        self.assertEqual(len(d["orders"]), 15)
        self.assertEqual(sum(len(si["amendments"]) for si in d["orders"].values()), 8)
        self.assertEqual(d["commencement_entries"] + len(d["later_changes"]), 1048)
        self.assertEqual(sum(d["linked_schedule_paragraphs"].values()), 87)
        self.assertEqual(d["historical_editions"]["verifiedInsertion"], 14)
        self.assertEqual(d["historical_editions"]["slipDifference"], 1)
        self.assertEqual(d["historical_editions"]["duplicateLabel"], 2)
        self.assertEqual(d["historical_editions"]["section50Reconciled"], 3)
        w = d["wording"]
        self.assertEqual(
            [x["feed"]["affected_label"] for x in w["effect_discrepancies"]], ["s. 3", "s. 2(a)"]
        )
        self.assertIn("In section 1", w["instruction"])
        self.assertIn("omit subsection (3)", w["instruction"])
        item = w["regulation_15_2"]
        self.assertEqual(item["phrase"], "section 409B of FSMA 2023")
        self.assertIn(item["phrase"], item["print"]["phrase"])
        self.assertEqual(item["print"]["pdf_page"], 7)
        self.assertIn("section 409B(4) of FSMA 2000", item["context"])
        self.assertIn("reg. 9(1)(b) (with reg. 15)", item["target_note"])
        self.assertEqual(item["incoming_effects"], 0)
        self.assertEqual(item["correction_slips"], 0)
        for k, v in d["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / k), v)
        for k, v in d["dependencies"].items():
            self.assertEqual(f.digest(Path(k)), v)

    def test_all_rows_against_prior(self):
        old, _ = f.prior_rows()
        prior = {(r["path"], r["territory"]): r for r in old}
        counts = Counter()
        territories = Counter()
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                path, territory = te.tp.latest.validate(row, (f.ACT,))
                original = prior.pop((path, territory))
                self.assertEqual(te.match(row, original), te.tp.latest.ORDINARY[True])
                self.assertEqual(row, f.resolve(original, f.classify(path)[0]))
                counts[row["start"][0]] += 1
                territories[territory] += 1
        self.assertEqual(counts, {f.EXACT: 12753, f.BOUND: 212})
        self.assertEqual(territories, dict(zip(f.TERRITORIES, [3253, 3253, 3253, 3206], strict=True)))
        self.assertEqual(len(prior), 492)
        self.assertTrue(all(f.classify(p)[0] is None for p, t in prior))
