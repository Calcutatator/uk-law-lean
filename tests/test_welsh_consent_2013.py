import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.welsh_consent_2013 import (
    ACT,
    ASSENT,
    EARLY,
    ORDER,
    OUTPUT,
    PHRASE,
    QUOTE,
    TARGET,
    check_prospective,
    check_stages,
    original_words,
    proof_source,
)


class WelshConsentTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def stage_rows(self):
        rows = [{"type": "coming into force", "affecting_act": ACT, "affected_label": f"s. {n}",
                 "stages": [{"day": ASSENT if n in (1, 2, 21, 22) else ""}]} for n in range(1, 23)]
        rows.extend({"type": "coming into force", "affecting_act": ORDER, "affected_label": label,
                     "affecting_label": clause, "stages": [{"day": day, "qualification": scope}]}
                    for label, clause, day, scope in self.result["appointment_stages"])
        return rows

    def test_purpose_limited_stage_cannot_be_promoted_to_whole(self):
        rows = self.stage_rows()
        self.assertEqual(len(check_stages(rows)), 21)
        limited = next(row for row in rows if row.get("affecting_label") == "art. 2(a)")
        limited["stages"][0]["qualification"] = "whole"
        with self.assertRaisesRegex(ValueError, "qualification"):
            check_stages(rows)

    def test_excluded_paragraphs_must_not_inherit_their_parent_start(self):
        for clause, replacement in (("art. 3(d)", "s. 14"), ("art. 2(b)", "s. 15")):
            rows = self.stage_rows()
            row = next(r for r in rows if r.get("affecting_label") == clause)
            row["affected_label"] = replacement
            with self.assertRaisesRegex(ValueError, "scope"):
                check_stages(rows)

    def test_no_assumption_that_a_prospective_amendment_has_commenced(self):
        row = {"type": "inserted", "stages": [{"day": "", "prospective": True}]}
        check_prospective(row)
        row["stages"][0]["day"] = EARLY
        with self.assertRaisesRegex(ValueError, "trigger"):
            check_prospective(row)
        row["stages"] = [{"day": "", "prospective": False}]
        with self.assertRaisesRegex(ValueError, "trigger"):
            check_prospective(row)

    def test_target_preserves_both_plural_and_conjunction(self):
        self.assertNotEqual(original_words(PHRASE), original_words(TARGET))
        self.assertEqual(original_words(PHRASE), QUOTE)
        with self.assertRaises(ValueError):
            original_words(PHRASE + " or " + TARGET)

    def test_four_editions_two_locations_and_one_target_difference(self):
        for letter in ("a", "c"):
            row = self.result["wording"]["section/15/3/" + letter]
            self.assertEqual(row["target_matches"], letter == "a")
            self.assertEqual(row["start"], EARLY)
            for column in ("en_original", "cy_original", "en_dated", "cy_dated"):
                self.assertIn(PHRASE, row[column])

    def test_bilingual_inventory_retains_lower_level_difference(self):
        self.assertEqual(len(self.result["welsh_editions"]), 7)
        for role in ("original", "dated"):
            row = self.result["welsh_editions"]["anaw/2013/1"][role]
            self.assertIn("section-40-5", row["english_only"])
            self.assertEqual(row["embedded_welsh_subsection"]["section-40-5"], "section-40-4")

    def test_every_identifier_difference_is_accounted_for(self):
        from audit.welsh_consent_2013 import check_difference_coverage

        diff = self.result["bilingual_differences"]
        rows = self.result["welsh_editions"]
        self.assertEqual(len(diff["same_display_different_id"]), 6)
        check_difference_coverage(rows, diff["same_display_different_id"])
        with self.assertRaisesRegex(ValueError, "Unclassified"):
            check_difference_coverage(rows, diff["same_display_different_id"][:-1])

    def test_guidance_is_a_consolidation_difference(self):
        g = self.result["bilingual_differences"]["guidance"]
        self.assertEqual(g["classification"], "welshConsolidationOmission")
        self.assertEqual((g["present_on"], g["absent_on"]), ("2021-04-30", "2021-05-01"))
        self.assertIn("roi sylw", g["text"]["cy"])
        self.assertIn("have regard", g["text"]["en"])
        self.assertEqual(g["other_changes_that_day"], ["s. 56", "s. 59"])

    def test_regeneration_ties_source_dates_to_proof(self):
        code, count = proof_source(self.result)
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(code, (OUTPUT / "Checked.lean").read_text())
        self.assertEqual(count, self.result["checks"])
        self.assertLess(self.result["days"]["made"], self.result["days"]["earliest"])
        self.assertLess(self.result["days"]["earliest"], self.result["days"]["first"])
        self.result["days"]["first"] = self.result["days"]["made"]
        self.assertNotEqual(code, proof_source(self.result)[0])
