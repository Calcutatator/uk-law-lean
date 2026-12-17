import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.finance_timing_2013 import (
    ACT,
    MODEL,
    OUTPUT,
    PERIODS,
    PRIMARY,
    SCH,
    proof_source,
    timing_terms,
)


class FinanceTiming2013(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.clauses = self.result["passages"]

    def reject(self, key, old, new):
        changed = self.clauses[key].replace(old, new, 1)
        self.assertNotEqual(changed, self.clauses[key])
        with self.assertRaises(ValueError):
            timing_terms({**self.clauses, key: changed})

    def test_exact_clock_time_is_required(self):
        self.assertEqual(timing_terms(self.clauses)["tobaccoSecond"], 64800)
        for replacement in ("6 am", "7 pm", "6.30 pm", ""):
            with self.subTest(replacement=replacement):
                self.reject("section/181/2", "6 pm", replacement)

    def test_transitional_exemption_is_paragraph_specific(self):
        terms = timing_terms(self.clauses)
        self.assertEqual((terms["policeStart"], terms["paragraphAStart"]), ("2012-01-16", "2012-11-22"))
        self.reject("section/38/2", "paragraph (a)", "paragraph (b)")
        self.reject("section/38/2", "before", "on or before")

    def test_context_is_required_only_for_the_specified_gaar_test(self):
        self.reject("section/215/1", "on or after", "after")
        self.reject("section/215/2", "section 207(3)", "section 207(2)")
        self.reject("section/215/3", "would not be abusive", "would be abusive")

    def test_relevant_day_and_deemed_start_are_distinct(self):
        self.assertEqual(timing_terms(self.clauses)["months"], 9)
        self.reject(SCH + "1", "11 December 2012", "12 December 2012")
        self.reject(SCH + "2", "first day after", "last day of")
        self.reject(SCH + "2", "9 months", "8 months")
        self.reject(SCH + "2", "beginning immediately after", "beginning with")

    def test_inclusive_substitution_identifies_both_target_paragraphs(self):
        self.reject(SCH + "3", "inclusive", "exclusive")
        self.reject(SCH + "3", "31 March 2013", "30 March 2013")
        self.reject(SCH + "3", "on or before", "before")
        self.reject(SCH + "3", "4(3)", "4(4)")
        self.assertEqual(set(self.result["inserted"]), {
            "CTA 2010 s. 987A", "TMA 1970 Sch. 3ZB para. 1(4)", "TMA 1970 Sch. 3ZB para. 4(3)",
        })

    def test_enacted_source_and_kernel_inputs(self):
        self.assertEqual(self.result["source"], json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"])
        self.assertEqual(self.result["terms"], {**timing_terms(self.clauses), "royalAssent": "2013-07-17"})
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["periods_sha256"], digest(PERIODS))
        self.assertEqual((OUTPUT / "Checked.lean").read_text(), proof_source(self.result))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
