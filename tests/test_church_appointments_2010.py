import json
from copy import deepcopy
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.church_appointments_2010 import (
    CROWN,
    FIRST,
    JULY,
    MISC,
    MODEL,
    OUTPUT,
    REST,
    SEPTEMBER,
    VACANT,
    compare_starts,
    proof_source,
    read_tables,
    roster,
)


class ChurchAppointmentsTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_exact_roster(self):
        targets = roster()
        self.assertEqual(len(targets), 30)
        self.assertEqual(self.result["effect_counts"], {MISC: 41, VACANT: 4, CROWN: 2})
        self.assertEqual(len(self.result["starts"]), 30)
        self.assertNotIn((MISC, "s. 8"), targets)
        self.assertEqual(targets[(MISC, "s. 10(1)(3)")][2], [".cathedrals 1", ".cathedrals 3"])
        self.assertEqual(targets[(MISC, "s. 10(2)")][1], "3")
        self.assertEqual(len({t for row in self.result["starts"] for t in row["terms"]}), 31)

    def test_tables_reject_inserted_section_eight(self):
        words = {"schedule/" + key: [v for k in cells for v in (k, "title")]
                 for key, cells in [("1", JULY), ("2", SEPTEMBER)]}
        self.assertEqual(read_tables(words)["1"], JULY)
        words["schedule/2"] += ["Section 8", "other"]
        with self.assertRaisesRegex(ValueError, "omissions"):
            read_tables(words)

    def test_note_and_feed_cannot_override_remainder(self):
        entry = self.result["instruments"][REST]
        self.assertEqual(entry["made"], entry["note_day"])
        self.assertEqual(entry["appointments"]["2"], "2010-06-11")
        self.assertEqual(entry["note_day"], "2010-06-10")
        row, = [e for e in self.result["starts"] if e["instrument"] == REST]
        self.assertEqual((row["feed_scope"], row["scope"]), ("whole", "remainingOnly"))
        first = self.result["instruments"][FIRST]
        self.assertIn("Measure 2009", first["preamble"])
        self.assertEqual(first["assent"], "2010-03-18")

    def test_missing_extra_or_altered_starts_rejected(self):
        actual = self.result["starts"]
        rows = [{"type": "coming into force", "id": e["id"], "affected_act": e["parent"],
                 "affected_label": e["provision"], "affecting_act": e["instrument"], "affecting_label": e["by"],
                 "attributes": {"AffectedExtent": "E"}, "stages": [{"day": e["day"], "qualification": e["feed_scope"]}]}
                for e in actual]
        orders = self.result["instruments"]
        self.assertEqual(compare_starts(rows, orders), actual)
        altered = deepcopy(rows)
        altered[0]["stages"][0]["day"] = "1900-01-01"
        for bad in [rows[:-1], [*rows, rows[0]], altered]:
            with self.assertRaises(ValueError):
                compare_starts(bad, orders)

    def test_repeal_separate_from_appointment(self):
        repeal = self.result["repeal_of_8"]
        self.assertEqual(repeal["day"], "2014-05-19")
        self.assertEqual(repeal["stages"], ["undatedProspective", "recordedWholeByDay"])
        self.assertNotIn(repeal["effect"], [r["id"] for r in self.result["starts"]])

    def test_receipt_limits_and_kernel_examples(self):
        capture = json.loads((OUTPUT / "capture.json").read_bytes())
        self.assertEqual(len(capture["observed_instrument_changes_searches"]), 5)
        self.assertTrue(all(not r["later_changes_verified"] for r in self.result["instruments"].values()))
        self.assertEqual(capture["source_hashes"], self.result["source_hashes"])
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["model_and_parser_hashes"][str(MODEL)], digest(MODEL))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual((count, code), (self.result["checks"], (OUTPUT / "Checked.lean").read_text()))
        self.assertIn("appointment (.vacancy 4) = .remainingOnly", code)
        self.assertIn("priorNoticeExcludes (some january) = .ruledOut", code)
        self.assertIn("chancellorInWindow chancellorCutoff = true", code)
        changed = deepcopy(self.result)
        changed["starts"][0]["day"] = "2011-01-02"
        self.assertNotEqual(proof_source(changed)[0], code)
