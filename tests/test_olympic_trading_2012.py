import json
from datetime import date
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.olympic_trading_2012 import OUTPUT, calendar, proof_source


class OlympicTradingTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.events = self.result["manual_ceremony_evidence"]
        self.first = date(2012, 7, 22)
        self.last = date(2012, 9, 9)

    def test_calendar_within_external_window(self):
        data = calendar(self.events, self.first, self.last)
        self.assertEqual((data["period_start"], data["period_end"]), ("2012-06-29", "2012-09-14"))
        self.assertEqual((data["days"], data["repeal"]), (50, "2012-09-10"))
        self.assertEqual(data["sundays"], ["2012-07-22", "2012-07-29", "2012-08-05", "2012-08-12",
                                           "2012-08-19", "2012-08-26", "2012-09-02", "2012-09-09"])

    def test_inconsistent_ceremonies_rejected(self):
        for key, stamp in (("olympic_opening", "2012-08-20"), ("paralympic_closing", "2012-09-03")):
            with self.assertRaisesRegex(ValueError, "outside"):
                calendar({**self.events, key: {"date": stamp}}, self.first, self.last)

    def test_weekday_is_independently_verified(self):
        with self.assertRaisesRegex(ValueError, "Sunday"):
            calendar(self.events, date(2012, 7, 21), self.last)

    def test_historical_repeal_scope(self):
        self.assertEqual(self.result["assent"], "2012-05-01")
        self.assertEqual(self.result["repealed_sections"], [1, 2])
        self.assertEqual(self.result["last_notice"], "2012-07-09")
        self.assertEqual(len(self.result["official_source_hashes"]), 6)

    def test_proof_inputs_reproduce(self):
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual(count, self.result["checks"])
        self.assertEqual(code, (OUTPUT / "Checked.lean").read_text())
        self.assertNotEqual(proof_source({**self.result, "sundays": []})[0], code)
