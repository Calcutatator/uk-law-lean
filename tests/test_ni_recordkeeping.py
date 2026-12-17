import json
from unittest import TestCase

from audit.ni_recordkeeping import (
    HEALTH,
    HEALTH_REVOKER,
    OUTPUT,
    amendment_periods,
    extract_periods,
    one_start,
    proof_source,
    verify_ending,
)


class NorthernIrelandRecordkeepingTests(TestCase):
    def test_operative_day_is_distinct_from_making(self):
        value = "Made 11th October 1990. These Regulations shall come into operation on 11 th April 1991."
        self.assertEqual(one_start(value), "1991-04-11")
        with self.assertRaises(ValueError):
            one_start("Made 11th October 1990.")

    def test_substitution_requires_both_specific_addresses(self):
        clause = ('7. In regulations 1O(3)(a) and 11 (3)for the words "30 years" there shall be substituted '
                  '"40 years" in both places.')
        self.assertEqual(amendment_periods(clause), [30, 40])
        self.assertEqual(amendment_periods(clause.replace("1O", "10")), [30, 40])
        for bad in (clause.replace("(a)", "(b)"), clause.replace("11 (3)", "11 (4)"),
                    clause.replace("in both places", "in the first instance")):
            with self.subTest(clause=bad), self.assertRaises(ValueError):
                amendment_periods(bad)

    def test_durations_do_not_parse_dates_or_statutory_numbers_as_years(self):
        self.assertEqual(extract_periods("1995 No. 51, reg. 11(3), 40 years. Otherwise five years."), [40, 5])

    def test_revocation_evidence_must_link_the_actual_saving(self):
        row = {"affected_act": HEALTH, "type": "revoked", "affected_label": "Regulations",
               "affecting_act": HEALTH_REVOKER, "affecting_path": f"{HEALTH_REVOKER}/regulation/18/1",
               "savings": [{"path": f"{HEALTH_REVOKER}/regulation/18/2"}], "stages": [{"day": "2003-02-28"}]}
        verify_ending(row, "2003-02-28")
        for change in ({"savings": []}, {"savings": [{"path": f"{HEALTH}/regulation/18/2"}]},
                       {"affecting_path": f"{HEALTH_REVOKER}/regulation/18/2"},
                       {"stages": [{"day": "2003-02-27"}]}, {"affected_label": "reg. 1"}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                verify_ending(row | change, "2003-02-28")

    def test_published_proof_follows_the_checked_source_terms(self):
        evidence = json.loads((OUTPUT / "sources.json").read_bytes())
        proof = (OUTPUT / "Checked.lean").read_text(encoding="utf-8")
        self.assertEqual(proof_source(evidence), proof)
        evidence["modern"]["periods"][HEALTH][3] = 5
        self.assertNotEqual(proof_source(evidence), proof)
