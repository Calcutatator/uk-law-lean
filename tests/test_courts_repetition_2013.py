import json
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import courts_repetition_2013 as courts
from audit.bulk_inputs import digest


class CourtsRepetitionTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = courts.read(courts.OUTPUT / "coverage.json")
        cls.previous = courts.read(courts.PREVIOUS)["conflicts"]
        parent, = (r for r in courts.read(courts.ANNUAL / "coverage.json")["acts"] if r["act"] == courts.ACT)
        cls.rules = parent["direct_authorities"]

    def setUp(self):
        self.rows = [{k: v for k, v in r.items() if k != "reviewed_start"}
                     for r in self.previous if r["reviewed_start"] == "unresolved"]

    def test_decisions_preserve_frozen_rows_and_aliases(self):
        decisions = courts.map_decisions(self.previous, self.rows, self.rules)
        self.assertEqual(self.receipt["decisions"], decisions)
        self.assertEqual([r["territory"] for r in decisions], list(courts.TERRITORIES))
        for row in decisions:
            self.assertEqual(row["first_start"], "2013-05-08")
            self.assertEqual(row["reviewed_start"], "unresolved")
            self.assertIn({k: v for k, v in row.items() if k != "first_start"}, self.previous)
        for path, sha in self.receipt["inputs"].items():
            self.assertEqual(digest(Path(path)), sha)

    def test_reject_missing_duplicate_or_changed_territory(self):
        for rows in (self.rows[:-1], [self.rows[0]] * 4, list(reversed(self.rows))):
            with self.assertRaisesRegex(ValueError, "ledger"):
                courts.map_decisions(self.previous, rows, self.rules)
        altered = deepcopy(self.rows)
        altered[3]["extent_reading"] = "unresolvedExtent"
        with self.assertRaisesRegex(ValueError, "historical"):
            courts.map_decisions([dict(r, reviewed_start="unresolved") for r in altered], altered, self.rules)

    def test_each_scope_and_alias_must_be_whole(self):
        for i in self.rows[0]["primary_authority_indexes"]:
            for change in ({"quality": "qualified"}, {"territories": ["wales"]}, {"excluded": [courts.PATH]}):
                rules = self.rules.copy()
                rules[i] = {**rules[i], "authority": {**rules[i]["authority"], **change}}
                with self.assertRaisesRegex(ValueError, "scope"):
                    courts.map_decisions(self.previous, self.rows, rules)

    def test_same_day_shown_before_and_after_the_repetition(self):
        for day in (courts.FIRST, courts.INTERIM, courts.SECOND, str(courts.AS_OF)):
            self.assertEqual(self.receipt["editions"][day]["paragraph_version_start"], courts.FIRST)
        self.assertEqual(self.receipt["extent"]["schedule_8_part"], 1)
        self.assertEqual(self.receipt["extent"]["schedule_24_original_reserved_parts"], [2, 3])
        self.assertEqual(self.receipt["extent"]["effective"], courts.SECOND)

    def test_only_one_literal_overlap(self):
        self.assertEqual(set(self.receipt["may_list"]) & set(self.receipt["october_list"]), {13})
        self.assertEqual(set(self.receipt["october_list"]) - set(self.receipt["published_october_list"]), {13})
        self.assertEqual(len(self.receipt["published_october_list"]), 180)
        notes = self.receipt["notes"]
        self.assertEqual(notes["print_page"], 4)
        self.assertEqual(notes["earlier_table"], ["Schedule 8, paragraphs 1 to 5 and 13", "8th May 2013", "2013/1042"])
        self.assertEqual({k for k, v in notes["later_tables"].items() if v == "split"}, {"uksi/2017/4", "uksi/2017/236"})

    def test_proof_and_parser_receipts(self):
        for path, sha in self.receipt["models"].items():
            self.assertEqual(digest(Path(path)), sha)
        path = courts.OUTPUT / "Checked.lean"
        self.assertEqual(courts.proof(self.receipt), (path.read_text(), 20))
        self.assertEqual(self.receipt["proof_sha256"], digest(path))
        altered = json.loads(json.dumps(self.receipt))
        altered["decisions"][1]["first_start"] = courts.SECOND
        self.assertNotEqual(courts.proof(altered)[0], path.read_text())
