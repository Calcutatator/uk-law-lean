import json
from dataclasses import replace
from pathlib import Path
from unittest import TestCase
from unittest.mock import patch

from audit import police_reform_orders_2011 as police
from audit.bulk_inputs import digest
from audit.sources import xml_url


class PoliceReformOrdersTests(TestCase):
    def setUp(self):
        self.receipt = json.loads((police.OUTPUT / "sources.json").read_bytes())
        self.rules = []
        for record in self.receipt["authorities"]:
            a = police.Authority(**{k: tuple(v) if isinstance(v, list) else v for k, v in record.items() if k != "source"})
            self.rules.append(a)

    def covered(self, path, quality="whole", territory="england"):
        return sorted(a.day for a in self.rules if a.quality == quality and
                      police.life.scope_covers(a, f"{police.ACT}/{path}", territory))

    def test_receipt_identity_and_controls(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(police.__file__)))
        self.assertEqual(set(self.receipt["order_controls"]), set(police.PINS))
        self.assertTrue(all(f["complete"] for f in self.receipt["order_controls"].values()))
        self.assertEqual(self.receipt["groups"], {"whole": 82, "qualified": 33, "remainder": 8})
        self.assertEqual(sum(self.receipt["addresses_before_extent"].values()), 4157)
        self.assertEqual(len(self.receipt["no_unqualified_order_reading"]), 81)

    def test_schedule_expansion_and_against_original(self):
        rows = self.receipt["schedule_1_limbs"]
        words = {r["clause"]: r["words"] for r in rows}
        words[police.PREFIX + "nnn"] = "the following provisions of Schedule 16—"
        decoded = list(police.schedule(words))
        self.assertEqual(len(decoded), 68)
        self.assertEqual(decoded, [(r["clause"], tuple(r["included"]), tuple(r["excluded"]), r["quality"]) for r in rows])
        self.assertEqual([len(a) for k, a, _, _ in decoded if "/nnn/" in k], [38, 11, 253])
        words[police.PREFIX + "iii"] = self.receipt["corrections"][police.PREFIX + "iii"]["made"]
        with self.assertRaisesRegex(ValueError, "corrected appointments"):
            list(police.schedule(words))
        for bad in ("22 to 20", "22, 22", "22, (1)", "(1) and (2)"):
            with self.assertRaises(ValueError):
                police.listed_paragraphs(f"paragraphs {bad} of Part 1;", 1)

    def test_amended_exceptions_use_appointment_edition(self):
        self.assertEqual(self.receipt["schedule_1_at_appointment"]["url"], xml_url(police.THREE, police.DAY))
        for row in self.receipt["authorities"]:
            if row["clause"] == police.THREE + "/article/3":
                self.assertEqual(row["source"], self.receipt["schedule_1_at_appointment"])
        for path in ("schedule/11", "schedule/11/paragraph/2", "schedule/11/paragraph/2/2",
                     "schedule/11/paragraph/4", "schedule/16/paragraph/56", "schedule/16/paragraph/31/2"):
            self.assertEqual(self.covered(path), [])
            self.assertEqual(self.covered(path, "remainder"), ["2012-11-22"])
        for path in ("schedule/11/paragraph/2/1", "schedule/16/paragraph/31/3", "schedule/16/paragraph/291/b"):
            self.assertEqual(self.covered(path), [police.DAY])

    def test_duplicate_whole_dates_are_not_resolved_by_later_remainder(self):
        self.assertEqual(self.covered("section/82/1"), ["2011-12-15", "2012-01-16"])
        self.assertEqual(self.covered("section/82/1", "remainder"), ["2012-11-22"])
        self.assertEqual(self.covered("section/82/2"), ["2012-01-16"])
        self.assertEqual(self.covered("section/82/12"), ["2011-12-15"])
        self.assertEqual(set(self.receipt["conflicts"]), {police.ACT + "/section/82/1"})

    def test_purpose_and_area_limits(self):
        self.assertEqual(self.covered("section/150/2", "qualified", "england"), ["2011-12-19"])
        self.assertEqual(self.covered("section/150/2", "qualified", "wales"), [])
        self.assertEqual(self.covered("section/150/2"), [])
        self.assertEqual(self.covered("section/9", "qualified"), [police.DAY])
        self.assertEqual(self.covered("section/9"), [])
        self.assertEqual(self.covered("section/105/1", "qualified"), ["2012-03-22"])
        self.assertEqual(self.covered("section/105/1", "remainder"), ["2012-04-25"])
        self.assertEqual(self.covered("section/141/1", "remainder"), ["2012-03-30"])
        self.assertEqual(self.covered("section/141/2"), ["2012-03-30"])
        for path in ("section/58", "section/121", "schedule/10/paragraph/12"):
            for quality in ("whole", "remainder"):
                self.assertEqual(self.covered(path, quality), [])
        self.assertEqual(self.covered("section/119"), ["2012-10-31"])

    def test_part1_generic_aliases_do_not_include_assent_subject(self):
        old = tuple(f"{police.ACT}/{p}" for p in ("part/1", *police.sections(*range(1, 103))))
        source = {}
        keys = [police.SEVEN + "/article/2" + suffix for suffix in ("", "/a")]
        bindings = {k: [(police.Authority(k, "2012-11-22", old, (), None, "remainder"), source)] for k in keys}
        with (patch.object(police, "parent"), patch.object(police, "provisions"), patch.object(police, "reference", return_value=source),
              patch.object(police, "made_order", return_value=(None, {})),
              patch.object(police, "day_readings", return_value=("2012-11-22",))):
            police.adjust_bindings(police.ACT, bindings, None, None)
            for k in keys:
                self.assertEqual(len(bindings[k][0][0].included), 101)
                self.assertNotIn(police.ACT + "/section/58", bindings[k][0][0].included)
            bindings[keys[0]] = [(replace(bindings[keys[0]][0][0], included=old, quality="whole"), source)]
            with self.assertRaisesRegex(ValueError, "aliases"):
                police.adjust_bindings(police.ACT, bindings, None, None)

    def test_all_six_changes_required(self):
        changes = self.receipt["later_effects"][police.THREE]
        police.verify_changes(changes)
        for edited in (changes[:5], changes + changes[:1], [{**changes[0], "type": "other"}, *changes[1:]]):
            with self.assertRaisesRegex(ValueError, "changes"):
                police.verify_changes(edited)

    def test_reject_incomplete_or_wrong_control(self):
        for item in police.ORDERS:
            order = {"item": item, "status": "read", "order_change_feed": self.receipt["order_controls"][item],
                     "later_order_effects": self.receipt["later_effects"].get(item, []),
                     "authority_status": "laterOrderEffectsNeedReview" if item == police.THREE else "noLaterOrderEffectRecorded"}
            for reader in (police.supplemental, police.reviewed_changes):
                self.assertEqual(reader("other", [order], None, None), ())
                for update in ({"order_change_feed": {}}, {"status": "unavailable"}, {"authority_status": "other"},
                               {"later_order_effects": ["unexpected"]}):
                    self.assertEqual(reader(police.ACT, [{**order, **update}], None, None), ())
