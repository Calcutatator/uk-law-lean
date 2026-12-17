import json
from fractions import Fraction
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.bulk_inputs import digest
from audit.consumer_insurance_2012 import (
    DECISION_PIN,
    LEG,
    MATH,
    MODEL,
    OMITTED,
    OUTPUT,
    PARA,
    PERIODS,
    PINS,
    appointment,
    compare_passages,
    formula,
    proof_source,
    report,
)


class ConsumerInsurance2012(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.dated = self.result["common_passages"]
        self.enacted = {**self.dated, **self.result["omitted_passages"]}

    def test_treasury_appointment(self):
        intro, articles = self.result["preamble"], self.result["articles"]
        self.assertEqual(appointment(intro, articles), "2013-04-06")
        with self.assertRaises(ValueError):
            appointment(intro.replace("Treasury", "Secretary of State"), articles)
        for text, other in [("2 to 11", "2 to 10"), ("1 and 2", "1"), ("6th April", "7th April")]:
            with self.subTest(text=text), self.assertRaises(ValueError):
                appointment(intro, {**articles, "article/2": articles["article/2"].replace(text, other)})

    def test_edition_changes_are_bounded(self):
        removed = compare_passages(self.enacted, self.dated)
        self.assertTrue(OMITTED <= removed.keys())
        self.assertEqual(len(self.result["effects"]["verified_subjects"]), 31)
        self.assertEqual(len(self.result["effects"]["omissions"]), 2)
        self.assertEqual(self.result["effects"]["order"]["unique_entries"], 0)
        with self.assertRaises(ValueError):
            compare_passages(self.enacted, {**self.dated, "section/2/5": self.enacted["section/2/5"]})
        with self.assertRaises(ValueError):
            compare_passages(self.enacted, {**self.dated, "section/6/2": "Different terms"})

    def test_timing_and_remedy_qualifications_fail_closed(self):
        for key, old, new in [
            ("section/12/4", "after the Act", "before the Act"),
            ("section/12/4", "varied or extended", "varied"),
            ("section/2/3", "is capable of being", "is"),
            ("section/5/2/a", "and", "or"),
            ("section/5/5", "unless", "if"),
            (PARA + "2/b", "unfair", "fair"),
            (PARA + "5", "must return", "may return"),
            (PARA + "6", "if the insurer so requires", ""),
            (PARA + "7", "higher premium", "lower premium"),
            (PARA + "9/5", "may not", "may"),
            (PARA + "9/8", "before termination", "after termination"),
            (PARA + "11", "reasonably", ""),
            (PARA + "16/a", "whoever paid", "whoever received"),
        ]:
            changed = self.enacted[key].replace(old, new)
            self.assertNotEqual(changed, self.enacted[key])
            with self.subTest(key=key), self.assertRaises(ValueError):
                compare_passages({**self.enacted, key: changed}, {**self.dated, key: changed})

    def test_fraction_requires_numerator_denominator_and_percentage(self):
        xml = f"""<Legislation xmlns="{LEG[1:-1]}" xmlns:m="{MATH[1:-1]}">
            <P1 id="schedule-1-paragraph-8"><Formula><m:math>
            <m:mi>X</m:mi><m:mo>=</m:mo><m:mfrac>
            <m:mi>Premium actually charged</m:mi><m:mi>Higher premium</m:mi>
            </m:mfrac><m:mo>×</m:mo><m:mi>100</m:mi></m:math></Formula></P1></Legislation>"""
        self.assertEqual(formula(ET.fromstring(xml)), self.result["formula"])
        for old, new in [("100", "10"), ("charged", "paid"), ("mfrac", "mrow"), ("×", "÷")]:
            with self.subTest(old=old), self.assertRaises(ValueError):
                formula(ET.fromstring(xml.replace(old, new)))

    def test_decision_reconciles_using_unrounded_ratio(self):
        decision = self.result["ombudsman"]
        self.assertEqual(decision["sha256"], DECISION_PIN)
        actual = Fraction(*decision["exact_pre_excess_pounds"])
        self.assertEqual(actual, 14955 * Fraction(17093, 24696))
        self.assertEqual(round(actual), decision["net_before_excess_pounds"])
        self.assertEqual(round(14955 - actual), decision["deduction_pounds"])
        self.assertNotEqual(round(14955 * Fraction(692, 1000)), round(actual))

    def test_checked_files(self):
        self.assertEqual([s["sha256"] for s in self.result["sources"]], list(PINS.values()))
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["periods_sha256"], digest(PERIODS))
        for filename, key, render in (("Checked.lean", "proof", proof_source), ("REPORT.md", "report", report)):
            self.assertEqual((OUTPUT / filename).read_text(), render(self.result))
            self.assertEqual(self.result[key + "_sha256"], digest(OUTPUT / filename))
