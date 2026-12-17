import json
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import patch

from audit import finance_scope_2012 as finance
from audit.bulk_inputs import digest


class FinanceScopeTests(TestCase):
    def setUp(self):
        self.result = json.loads((finance.OUTPUT / "sources.json").read_bytes())
        self.table = finance.scope_table()
        self.words = {k: "plain text" for k in self.table}
        self.words.update(self.result["host_timing_phrases"])
        self.words.update(self.result["application_examples"])

    def test_partition_and_reader_matches_receipt(self):
        self.assertEqual(self.result["reader_sha256"], digest(Path(finance.__file__)))
        self.assertEqual(len(self.result["included"]), 226)
        self.assertEqual(len(self.result["reserved"]), 42)
        for key, (accept, basis) in self.table.items():
            self.assertEqual(self.result["included" if accept else "reserved"][key], basis)
        self.assertEqual(self.result["except"], list(finance.EXCEPTIONS))
        self.assertEqual(sum(self.result["paths_by_group"].values()), 4450)
        self.assertEqual(sum(self.result["published_starts_by_schedule"].values()), 84)
        with patch.dict(finance.SCOPES, {"overlap": (148,)}), self.assertRaisesRegex(ValueError, "Overlapping"):
            finance.scope_table()

    def test_excluded_schedules_sections_and_straddling_exceptions(self):
        for path in ("section/148/1", "section/178", "section/149/1", "section/179/1",
                     "schedule/17/paragraph/37/1", "schedule/24/paragraph/24", "schedule/24/paragraph/65"):
            self.assertTrue(finance.selected(self.table, path), path)
        for path in ("section/218", "section/223/2", "section/182", "section/27", "section/230",
                     "schedule/24", *finance.EXCEPTIONS, "schedule/24/paragraph/66/2",
                     "schedule/32/paragraph/21/a", "schedule/36", "schedule/38"):
            self.assertFalse(finance.selected(self.table, path), path)

    def test_timing_words_and_periods_cannot_silently_change(self):
        self.assertEqual(finance.check_clauses(self.words, self.table), self.result["host_timing_phrases"])
        for key in ("section/148/1", "section/148/2", "section/149/1", "section/178", "section/179/1",
                    "section/1/6", "schedule/24/paragraph/66/2", "section/218/2", "section/223/2"):
            with self.subTest(path=key), self.assertRaises(ValueError):
                finance.check_clauses({**self.words, key: "no date"}, self.table)
        for path in ("section/111/2", "section/147", "section/177", "schedule/17/paragraph/37/1"):
            with self.subTest(path=path), self.assertRaisesRegex(ValueError, "commencement words"):
                finance.check_clauses({**self.words, path: "comes into force tomorrow"}, self.table)

    def test_other_act_or_changed_edition(self):
        self.assertEqual(finance.defaults("ukpga/2012/13", None, None, None, None), ())
        wrong = SimpleNamespace(digest="unreviewed")
        with self.assertRaisesRegex(ValueError, "Original Act changed"):
            finance.defaults(finance.ACT, wrong, None, None, None)
        with self.assertRaisesRegex(ValueError, "Assent-day edition changed"):
            finance.historical_guard(wrong, None, self.table)
        with self.assertRaisesRegex(ValueError, "Interpretation Act"):
            finance.check_basis(None, {"parliamentAct": ("ukpga/1978/30/section/4/a", "")})

    def test_feed_and_conflicting_appointments(self):
        for changed in ({"complete": False, "unique_entries": 359}, {"complete": True, "unique_entries": 360}):
            with patch.object(finance, "feed_for", return_value=changed), self.assertRaises(ValueError):
                finance.publisher_guard(None, self.table)
        control = {"complete": True, "unique_entries": 359}
        # Schedule 24 has only partial coverage, so its root is blocked by the inventory check.
        for label, message in (("s. 178", "contrary commencement"), ("Sch. 24 para. 1", "Changed commencement"),
                               ("Sch. 17 para. 37", "contrary commencement")):
            record = {"affected_act": finance.ACT, "affected_label": label, "type": "coming into force"}
            with (patch.object(finance, "feed_for", return_value=control),
                  patch.object(finance, "raw_effects", return_value=[(None,)]),
                  patch.object(finance, "effect_record", return_value=record),
                  self.assertRaisesRegex(ValueError, message)):
                finance.publisher_guard(None, self.table)
