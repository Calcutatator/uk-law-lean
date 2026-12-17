"""Checks over public receipts. Full official-source replay is a separate CLI check."""

import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import coronavirus_followup_2020 as audit
from audit.bulk_inputs import digest


class CoronavirusFollowupTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = json.loads((audit.OUTPUT / "sources.json").read_bytes())
        cls.coverage = json.loads((audit.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(audit.OUTPUT / "resolutions.jsonl.gz") as stream:
            cls.rows = list(map(json.loads, stream))
        with gzip.open(audit.ANNUAL / "lifecycle.jsonl.gz") as stream:
            cls.prior = [r for r in map(json.loads, stream) if r["act"] == audit.ACT]
        cls.table = {}
        for cite, clause in cls.sources["print"]["section_100"].items():
            for key in clause["scope"]:
                cls.table[key] = (int(cite.split("(")[1][0]), cite)

    def event(self, relative, territory):
        subject = audit.subject(f"{audit.ACT}/{relative}")
        result = audit.classify(self.table, *subject, territory)
        return result[0] if result else "hold"

    def test_hashes_and_basis(self):
        for name, sha in self.coverage["sha256"].items():
            self.assertEqual(digest(audit.OUTPUT / name), sha)
        for name, sha in self.sources["annual_inputs"].items():
            self.assertEqual(digest(audit.ANNUAL / name), sha)
        self.assertEqual(digest(Path(audit.__file__)), self.coverage["reader_sha256"])
        self.assertEqual(self.sources["address_counts"], {"original": 4966, "first_day": 4660, "review_day": 1687})
        self.assertEqual(self.sources["effects_count"], 590)
        self.assertEqual(self.sources["commencement_stages"], 112)
        self.assertTrue(all(v["control"]["entries"] == 0 for v in self.sources["instruments"].values()))
        self.assertEqual(len(self.sources["print"]["section_100"]), 77)

    def test_exact_join_and_proof(self):
        pending = {(r["path"], r["territory"]): r["start"] for r in self.prior if r["start"][0] in audit.UNKNOWN}
        self.assertEqual(len(pending), 17749)
        proposals = {}
        for row in self.rows:
            self.assertEqual(row.keys(), {"act", "path", "territory", "prior", "start", "basis"})
            self.assertEqual(row["act"], audit.ACT)
            k, t = row["path"], row["territory"]
            self.assertEqual(pending.pop((k, t)), row["prior"])
            self.assertNotIn(k, audit.LATER | audit.ALIASES)
            rule, cite = audit.classify(self.table, *audit.subject(k), t)
            self.assertEqual(row["basis"], cite)
            self.assertEqual(audit.reading(rule), row["start"])
            proposals[k, t] = rule
        self.assertEqual(len(proposals), 16052)
        self.assertEqual(len(pending), 1697)
        self.assertEqual(Counter(proposals.values()), self.coverage["by_rule"])
        groups = Counter()
        for row in self.prior:
            if row["start"][0] not in audit.UNKNOWN:
                continue
            k, t = row["path"], row["territory"]
            subject = ("withheld", "") if k in audit.LATER | audit.ALIASES else audit.subject(k)
            groups[*subject, t, row["start"][0], proposals.get((k, t), "hold")] += 1
        self.assertEqual(len(groups), 902)
        self.assertEqual(audit.lean(groups, self.coverage), (audit.OUTPUT / "Checked.lean").read_text())

    def test_publication_does_not_widen_a_subsection(self):
        self.assertEqual(len(self.sources["broad_annotations"]), 27)
        self.assertEqual(self.event("section/77/3", audit.N), "outside")
        self.assertEqual(self.event("section/77/2", audit.N), "assent")
        self.assertEqual(self.event("section/37/3/a", audit.S), "outside")
        self.assertEqual(self.event("section/37/3/a", audit.N), "assent")
        self.assertEqual(self.event("section/54/b", audit.S), "assent")
        self.assertEqual(self.event("section/54/a", audit.S), "outside")
        self.assertEqual(self.event("section/55/a", audit.S), "outside")
        self.assertEqual(self.event("section/55/b", audit.S), "assent")
        self.assertEqual(self.event("section/78", audit.S), "outside")
        self.assertEqual(self.event("section/78", audit.N), "assent")

    def test_extent_and_application_are_different(self):
        for t in audit.TERRITORIES:
            for n in (21, 22):
                self.assertEqual(self.event(f"schedule/{n}/paragraph/1", t), "assent")
        for group in self.sources["application_dates"].values():
            self.assertIn("beginning with the day after", group["definition"])
            self.assertIn("during the relevant period", group["rule"])
        self.assertEqual(self.event("section/82/12", audit.W), "assent")
        self.assertEqual(self.event("section/83/7", audit.N), "assent")

    def test_parent_held_open_when_limb_extents_differ(self):
        for key in audit.MIXED:
            for t in audit.TERRITORIES:
                self.assertIsNone(audit.classify(self.table, key, "", t))
        self.assertEqual(self.event("schedule/24/paragraph/7", audit.N), "outside")
        self.assertEqual(self.event("schedule/24/paragraph/8", audit.N), "assent")
        self.assertEqual(self.event("schedule/24/paragraph/11", audit.N), "outside")
        with self.assertRaises(ValueError):
            audit.subject(audit.ACT + "/schedule/24/paragraph/14")

    def test_deferred_subjects_never_fall_back_to_assent(self):
        self.assertEqual(self.event("section/9", audit.W), "hold")
        self.assertEqual(self.event("section/25", audit.N), "hold")
        self.assertEqual(self.event("schedule/7/paragraph/8", audit.N), "outside")
        self.assertEqual(self.event("schedule/7/paragraph/19", audit.N), "hold")
        self.assertEqual(self.event("schedule/7/paragraph/19", audit.E), "outside")
        self.assertEqual(self.event("schedule/9/paragraph/1", audit.S), "hold")
        self.assertEqual(self.event("schedule/9/paragraph/1", audit.E), "outside")

    def test_ni_order_purpose_limit(self):
        self.assertEqual(self.event("section/10/4", audit.N), "hold")
        for n in range(1, 23):
            expect = "northern" if n <= 10 or n in (19, 22) else "hold"
            self.assertEqual(self.event(f"schedule/11/paragraph/{n}", audit.N), expect)
        self.assertEqual(self.event("schedule/11/paragraph/20/1", audit.N), "hold")
        self.assertEqual(self.event("schedule/11", audit.N), "hold")

    def test_welsh_appointment_boundaries(self):
        for n in range(1, 20):
            expect = "welshNine" if n in (1, 2, 11, 12, 13) else "hold"
            self.assertEqual(self.event(f"schedule/8/paragraph/{n}", audit.W), expect)
            self.assertEqual(self.event(f"schedule/8/paragraph/{n}", audit.E), "hold")
        self.assertEqual(self.event("section/10/1", audit.E), "hold")
        self.assertEqual(self.event("section/10/1", audit.W), "welshNine")
        self.assertEqual(self.event("section/10/2", audit.W), "outside")
        self.assertIn("9 a.m.", self.sources["instruments"][audit.WALES]["wording"]["regulation/2"])

    def test_different_care_appointments(self):
        for t, here, other, expect in ((audit.E, 18, 19, "englandCare"), (audit.W, 19, 18, "welshCare")):
            self.assertEqual(self.event("section/15", t), expect)
            self.assertEqual(self.event(f"schedule/12/paragraph/{here}", t), expect)
            self.assertEqual(self.event(f"schedule/12/paragraph/{other}", t), "hold")
            self.assertEqual(self.event("schedule/12", t), "hold")
        self.assertEqual(self.event("section/16", audit.S), "scottish")

    def test_immediate_after_making_is_day_only(self):
        order = self.sources["instruments"][audit.UK1]
        self.assertNotIn("Time", order["made"])
        self.assertIn("immediately after", order["wording"]["regulation/2"])
        self.assertEqual(order["made"]["Date"], audit.DAYS["immediate"])
        self.assertEqual(self.event("section/18/3", audit.N), "immediate")
        self.assertEqual(self.event("section/18/3", audit.W), "outside")
        self.assertEqual(self.event("schedule/13/paragraph/10", audit.S), "immediate")
        self.assertEqual(self.event("schedule/13/paragraph/9", audit.S), "outside")

    def test_reject_stale_or_missing_evidence(self):
        k = audit.ACT + "/section/1"
        editions = ({k: []}, {k: [{"extent": audit.TERRITORIES}]}, {})
        row = {
            "act": audit.ACT,
            "path": k,
            "territory": audit.E,
            "start": ["extentUnresolved"],
            "whole_days": [],
            "remainder_days": [],
        }
        self.assertEqual(audit.transition(self.table, editions, row)["start"], ["wholeStarted", audit.ASSENT])
        for bad in (
            {"act": "other"},
            {"territory": "unsupported"},
            {"start": ["wholeStarted", "2020-03-26"]},
            {"remainder_days": [audit.ASSENT]},
            {"whole_days": [audit.ASSENT]},
        ):
            with self.assertRaises(ValueError):
                audit.transition(self.table, editions, {**row, **bad})
        for bad in (({}, {}, {}), ({k: []}, {}, {}), ({k: []}, {k: [{"extent": (audit.S,)}]}, {})):
            with self.assertRaises(ValueError):
                audit.transition(self.table, bad, row)
        self.assertIsNone(audit.transition(self.table, editions, {**row, "start": ["wholeStarted", audit.ASSENT]}))
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            audit.reconcile(editions, self.table, [row, row])

    def test_printed_letter_alignment(self):
        titles = [
            "England and Wales, Scotland and Northern Ireland",
            "England and Wales and Scotland only",
            "England and Wales and Northern Ireland only",
            "England and Wales only",
            "Scotland only",
            "Northern Ireland only",
        ]
        text = ""
        for i, title in enumerate(titles, 1):
            text += f"({i}) The following provisions extend to {title}— "
            for j in range(len(audit.SECTION100[i])):
                letter = chr(97 + j)
                text += (
                    f"({letter}) " + self.sources["print"]["section_100"][f"s.100({i})({letter})"]["print"] + " "
                )
        self.assertEqual(audit.extent_table(text)[0], self.table)
        for altered in (
            text.replace("(k) section 38(1)", "(j) section 38(1)"),
            text.replace("section 38(2)", "section 38(1)").replace("Schedule 17", "Schedule 18"),
            text.replace("section 38(1)", "section 37(1)"),
            text.replace("Scotland only—", "Scotland—"),
        ):
            with self.assertRaises(ValueError):
                audit.extent_table(altered)
