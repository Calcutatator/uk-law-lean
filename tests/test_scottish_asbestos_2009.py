import copy
import json
from datetime import date
from pathlib import Path
from unittest import TestCase

from audit import scottish_asbestos_2009 as a


class ScottishAsbestosTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(a.REVIEW.read_bytes())
        cls.journal = json.loads((a.OUTPUT / "journal.json").read_bytes())

    def test_commencement_and_retrospective_scope(self):
        timing = self.data["timing"]
        self.assertEqual(timing["assent"], "2009-04-17")
        self.assertEqual(timing["by_assent"], ["4(1)", "5"])
        self.assertEqual(timing["by_order"], ["1", "2", "3", "4(2)", "4(3)"])
        self.assertEqual(timing["appointments"][a.ACT]["day"], "2009-06-17")
        self.assertEqual(timing["interpretation_cutover"], "2010-06-04")
        self.assertEqual(timing["extent"], "S")

    def test_effects_and_transition(self):
        control = self.data["controls"]
        self.assertEqual(set(control["feeds"]), set(a.FEEDS))
        self.assertTrue(all(r["complete"] for r in control["feeds"].values()))
        self.assertEqual({i: control["feeds"][i]["count"] for i in [a.ACT, a.ORDER, a.P]},
                         {a.ACT: 3, a.ORDER: 0, a.P: 234})
        self.assertEqual([r["affected"] for r in control["selected"] if r["authority"] == a.ACT], ["s. 17", "s. 18"])
        relative, = [r for r in control["selected"] if r["affected"] == "s. 18(5)"]
        self.assertEqual(relative["day"], "2011-07-07")
        self.assertEqual(relative["commencement_refs"], ["ssi/2011/268/article/4"])
        self.assertIn("asp/2011/7/section/17", relative["qualifying_refs"])
        self.assertEqual(self.data["limitation"]["relative_transition"], "2006-05-04")

    def test_strict_scope(self):
        sources = a.OfficialSources(a.CACHE / "official", offline=True)
        try:
            actual = {k: a.changes(sources, a.feed_for(sources, k), k) for k in (a.ACT, a.P, *a.APPOINTMENTS)}
        except FileNotFoundError:
            self.skipTest("Requires archived changes")
        self.assertEqual(a.selected_effects(actual, self.data["timing"]), self.data["controls"]["selected"])
        for case in range(3):
            changed = copy.deepcopy(actual)
            if case == 0:
                changed[a.ACT][0]["stages"][0]["qualification"] = "part"
            if case == 1:
                relative, = [r for r in changed[a.P] if r["affected_label"] == "s. 18(5)"]
                for stage in relative["stages"]:
                    stage["commencing_savings"] = []
            if case == 2:
                changed[a.ORDER] = [{"new": "revocation"}]
            with self.assertRaises(ValueError):
                a.selected_effects(changed, self.data["timing"])

    def test_omission_inclusive_count_and_partial_overlap(self):
        dates = self.data["timing"]["omission"]
        start, end = [date.fromisoformat(dates[k]) for k in ("first", "last")]
        self.assertEqual((end - start).days + 1, dates["days_inclusive"])
        self.assertEqual(dates["days_inclusive"], 610)
        illustration = self.data["prints"]["Explanatory Note"]["illustration"]
        trigger, filed = [date.fromisoformat(illustration[k]) for k in ("hypothetical_trigger", "hypothetical_start_of_action")]
        self.assertEqual((filed - trigger).days, 1140)
        self.assertEqual((filed - trigger).days - ((min(end, filed) - start).days + 1), 1049)

    def test_distinct_quoted_addresses(self):
        axa = self.data["judgments"][a.AXA]
        paths = self.data["prints"]["Print Version"]["matched_in_order"]
        self.assertEqual(len(set(paths)), 24)
        self.assertEqual(axa["quoted_act"]["matched_in_order"], paths)
        self.assertEqual(axa["selected"]["13"]["pdf_pages"], [7, 8, 9])
        words = {"1": "a", "2": "b", "3": "a"}
        self.assertEqual(a.compare_act(words, "A. B. A."), ["1", "2", "3"])
        for altered in ["A B", "B A A", "A A B"]:
            with self.assertRaises(ValueError):
                a.compare_act(words, altered)

    def test_judgments(self):
        axa, wales = [self.data["judgments"][k] for k in [a.AXA, a.WALES]]
        self.assertEqual(axa["citation"], "[2011] UKSC 46")
        self.assertTrue(axa["findings"]["dismissInsurers"])
        self.assertTrue(axa["findings"]["allowClaimantParticipation"])
        self.assertFalse(axa["findings"]["article6Renewed"])
        self.assertEqual(wales["citation"], "[2015] UKSC 3")
        self.assertTrue({"61", "63", "70", "71", "139"} <= wales["selected"].keys())
        self.assertNotIn("findings", wales)

    def test_paragraph_numbering_rejects_missing_intermediate(self):
        pages = ["", "", "\n".join(f"{n}. word" for n in range(1, 141))]
        a.paragraphs(pages, a.WALES)
        with self.assertRaises(ValueError):
            a.paragraphs([*pages[:2], pages[2].replace("70. word", "71. word")], a.WALES)

    def test_independent_generated_bytes(self):
        for name, pin in self.journal["inputs"].items():
            self.assertEqual(a.digest(Path(name)), pin)
        for name, pin in self.journal["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / name), pin)
        lean = a.proof(self.data)
        self.assertEqual(lean.count("example : "), self.journal["kernel_examples"])
        self.assertEqual(lean, (a.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(a.report(self.data), (a.OUTPUT / "REPORT.md").read_text())
        changed = copy.deepcopy(self.data)
        changed["judgments"][a.AXA]["findings"]["fairBalance"] = False
        self.assertNotEqual(a.proof(changed), lean)
