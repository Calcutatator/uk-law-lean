import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.enterprise_appointments_2013 import (
    ACT,
    MODEL,
    OUTPUT,
    PERIODS,
    PINS,
    PRIMARY,
    act_terms,
    order_terms,
    proof_source,
)


class EnterpriseAppointments2013(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.terms = self.result["terms"]

    def test_two_month_reservation_is_section_wide(self):
        words = self.result["act"]
        self.assertEqual(act_terms(words), self.terms["twoMonthList"])
        for path, old, new in (
            ("103/1/b", "24", "23"),
            ("103/2/a", "Part 1", "Part 2"),
            ("15/5", "52", "51"),
            ("103/1/i", "so far as is necessary", "in all cases"),
            ("103/2", "2 months", "3 months"),
            ("103/2/b", "15,", "15(1) to (9),"),
            ("103/3", "and (2)", ""),
            ("103/4", "different purposes", "all purposes"),
            ("102/2/a", "23(3)", "15(10)"),
            ("15/8", "each House", "either House"),
            ("15/10", "34", "35"),
        ):
            key = "section/" + path
            with self.subTest(path=path), self.assertRaises(ValueError):
                act_terms({**words, key: words[key].replace(old, new)})

    def test_order_is_specific_and_the_power_is_distinct(self):
        preamble = self.result["preamble"]
        articles = self.result["articles"]
        terms = order_terms(preamble, articles)
        self.assertEqual(terms, {"appointed": "2013-07-29", "sections": [14, 15, 23], "subsection": 10})
        with self.assertRaises(ValueError):
            order_terms(preamble.replace("103(3)", "15(1)"), articles)
        for key, old, new in (("article/2", "July", "June"), ("article/2/b", "(10)", "(9)"),
                              ("article/2/b", "section 15", "part of section 15")):
            with self.subTest(key=key), self.assertRaises(ValueError):
                order_terms(preamble, {**articles, key: articles[key].replace(old, new)})

    def test_recipient_supports_both_phases(self):
        target = self.result["recipient"]
        self.assertEqual(set(target["insertions"]), {"4A", "4B"})
        self.assertEqual(target["citations"], [ACT + "/section/" + p for p in ("15/10", "103/1/i", "103/2")])
        self.assertEqual([self.terms[k] for k in ("assent", "remainder", "made", "appointed")],
                         ["2013-04-25", "2013-06-25", "2013-07-04", "2013-07-29"])
        self.assertTrue(self.result["order_changes"]["complete"])
        self.assertEqual(self.result["order_changes"]["unique_entries"], 0)

    def test_inputs_and_kernel_receipts(self):
        self.assertEqual(self.result["sources"][0], json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"])
        self.assertEqual([s["sha256"] for s in self.result["sources"][1:]], list(PINS.values()))
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["periods_sha256"], digest(PERIODS))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual((OUTPUT / "Checked.lean").read_text(), proof_source(self.result))
