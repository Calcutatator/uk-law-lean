import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.london_appointments_2013 import (
    GAZETTE,
    NOTICES,
    OUTPUT,
    check_join,
    council_review,
    gazette_notice,
    proof_source,
)


class LondonAppointmentsTests(TestCase):
    def test_isolated_join_requires_both_printed_halves(self):
        xml = "without the written consent of thestatutory undertaker in question."
        left = "without the written consent of the"
        right = "Part 2—Highways: miscellaneous 5 statutory undertaker in question. (10)"
        self.assertEqual(check_join(xml, left, right)["kind"], "xmlPageJoin")
        with self.assertRaisesRegex(ValueError, "page break"):
            check_join(xml, left, right.replace("statutory", "statutoryX"))
        with self.assertRaisesRegex(ValueError, "joined word"):
            check_join(xml.replace("thestatutory", "the statutory"), left, right)

    def test_notice_identity_date_and_operational_scope(self):
        number, _, _, _, phrases = NOTICES["barnet"]
        identity = f"{GAZETTE}/id/notice/{number}"
        data = f"""<html IdURI="{identity}">
        <time about="{identity}" content="2023-10-05T14:30:12" property="gaz:hasPublicationDate"/>
        Publication date: 5 October 2023 Edition: The London Gazette Notice ID: {number}
        London Local Authorities and Transport for London Act 2013 {' '.join(phrases)}</html>"""
        row = gazette_notice("barnet", data.encode())
        self.assertEqual(row["routes"], ["skips"])
        self.assertEqual(row["announced"], "2023-11-06")
        self.assertFalse(row["local_newspaper_verified"])
        for bad in (data.replace("4457179", "2469308"), data.replace("2023-10-05", "2023-10-06"),
                    data.replace("part 3", "part 2")):
            with self.assertRaises(ValueError):
                gazette_notice("barnet", bad.encode())

    def test_matching_barnet_minutes_are_still_insufficient(self):
        capture = json.loads((OUTPUT / "capture.json").read_bytes())
        row = council_review(capture["reviewed_decisions"]["barnet"],
                             {"notice": "4457179", "announced": "2023-11-06", "local_newspaper_verified": False})
        self.assertEqual(row["independent_day"], row["announced"])
        self.assertFalse(row["local_newspaper_verified"])

    def test_hackney_disagreement_cannot_be_silently_removed(self):
        review = json.loads((OUTPUT / "capture.json").read_bytes())["reviewed_decisions"]["hackney"]
        row = council_review(review, {"notice": "2662990", "announced": "2017-01-16"})
        self.assertEqual(row["independent_day"], "2017-01-15")
        with self.assertRaisesRegex(ValueError, "conflicting Hackney"):
            council_review(review, {"notice": "2662990", "announced": "2017-01-15"})

    def test_kernel_proof_regenerates_without_local_start_claims(self):
        result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.assertEqual(result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(result["established_local_starts"], [])
        code, count = proof_source(result)
        self.assertEqual(count, result["checks"])
        self.assertEqual(code, (OUTPUT / "Checked.lean").read_text())
        primary = code.split("-- Hypothetical")[0]
        self.assertNotIn(".supported", primary)
        self.assertIn(".conflictingDays", primary)
        self.assertIn(".missingLocalNotice", primary)
