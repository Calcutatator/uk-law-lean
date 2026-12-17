import json
from dataclasses import asdict, replace
from pathlib import Path
from unittest import TestCase
from unittest.mock import patch

from audit import localism_orders_2011 as loc
from audit.bulk_inputs import digest


class LocalismOrdersTests(TestCase):
    def setUp(self):
        self.receipt = json.loads((loc.OUTPUT / "sources.json").read_bytes())
        self.rules = [loc.Authority(
            f"{item}/article/{limb}", day,
            tuple(f"{loc.ACT}/{p}" for p in roots), tuple(f"{loc.ACT}/{p}" for p in excluded), areas, quality,
        ) for item in loc.PINS for limb, day, roots, excluded, areas, quality in loc.groups(item)]

    def covered(self, path, territory="england", quality=None):
        return sorted(a.day for a in self.rules if loc.life.scope_covers(a, f"{loc.ACT}/{path}", territory)
                      and (a.quality != "qualified" if quality is None else a.quality == quality))

    def test_receipt_and_source_groups(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(loc.__file__)))
        self.assertEqual(self.receipt["authorities"], json.loads(json.dumps([asdict(a) for a in self.rules])))
        self.assertEqual(self.receipt["groups"], {"whole": 41, "qualified": 17, "remainder": 58})
        self.assertEqual(set(self.receipt["order_controls"]), set(loc.PINS))
        self.assertEqual(sum(self.receipt["addresses_before_extent"].values()), 5082)
        self.assertEqual(sum(sum(n.values()) for n in self.receipt["recorded_stages_by_instrument_and_day"].values()), 1028)

    def test_reserved_welsh_subjects_and_joint_fire_authority(self):
        self.assertEqual(self.covered("section/38"), [])
        self.assertEqual(self.covered("section/38", "wales"), ["2012-01-31"])
        self.assertEqual(self.covered("section/69/8", "wales"), ["2012-01-31"])
        self.assertEqual(self.covered("section/69/8", quality="whole"), ["2011-12-03"])
        self.assertEqual(self.covered("section/69/2", quality="whole"), [])
        self.assertEqual(self.covered("section/69/2"), ["2012-04-01"])
        self.assertEqual(self.covered("section/162/3/b"), [])
        self.assertEqual(self.covered("section/162/3/b", "wales"), ["2012-04-01"])
        for territory in loc.EW:
            self.assertEqual(self.covered("section/9/3", territory), ["2012-04-01"])
            self.assertEqual(self.covered("section/9/2", territory), [])
        for p in ("section/68", "section/148", "section/149"):
            self.assertEqual(self.covered(p, "wales"), [])

    def test_alias_guard_and_unrelated_appointments(self):
        welsh = [(a, {}) for a in self.rules if a.clause.startswith(loc.WALES1)]
        key = loc.WALES1 + "/article/2"
        rows = {key: [(replace(a, clause=key, territories=None), {}) for a, _ in welsh], "other": ["other"]}
        with (patch.object(loc, "parent"), patch.object(loc, "provisions"),
              patch.object(loc, "candidates", return_value=welsh)):
            loc.adjust_bindings(loc.ACT, rows, None, None)
            self.assertEqual([a.territories for a, _ in rows[key]], [loc.CY, loc.CY])
            self.assertEqual(rows["other"], ["other"])
            rows[key][0] = (replace(rows[key][0][0], day="2012-02-01"), {})
            with self.assertRaisesRegex(ValueError, "alias"):
                loc.adjust_bindings(loc.ACT, rows, None, None)

    def test_geographical_scope_and_conservative_exclusions(self):
        self.assertEqual(self.covered("section/128/1", "scotland"), ["2012-04-01"])
        self.assertEqual(self.covered("section/128/2", "scotland"), [])
        self.assertEqual(self.covered("section/129", "scotland"), [])
        self.assertEqual(self.covered("section/50", "northernIreland"), ["2012-05-31"])
        for p in ("section/88", "section/88/6", "section/89/2/b/ii", "section/103", "section/108/1"):
            self.assertEqual(self.covered(p), [])
        self.assertEqual(self.covered("section/88/5"), ["2012-09-21"])
        self.assertEqual(self.covered("section/88/5", "wales"), [])

    def test_qualified_starts_and_later_bounds(self):
        self.assertEqual(self.covered("section/116", quality="qualified"), ["2012-04-06", "2012-08-03"])
        self.assertEqual(self.covered("section/116"), ["2013-04-06"])
        self.assertEqual(self.covered("section/26"), [])
        self.assertEqual(self.covered("section/27/6/k"), [])
        self.assertEqual(self.covered("section/27/7"), ["2012-07-01"])
        self.assertEqual(self.covered("section/150/3"), ["2013-01-15"])
        self.assertEqual(self.covered("section/150/2"), ["2012-01-15"])

    def test_unavailable_controls_and_wrong_status(self):
        for item in loc.PINS:
            order = {"item": item, "status": "read", "order_change_feed": self.receipt["order_controls"][item],
                     "later_order_effects": self.receipt["later_effects"].get(item, []),
                     "authority_status": "laterOrderEffectsNeedReview" if item in loc.CHANGES else "noLaterOrderEffectRecorded"}
            for reader in (loc.supplemental, loc.reviewed_changes):
                self.assertEqual(reader("elsewhere", [order], None, None), ())
                for update in ({"order_change_feed": {}}, {"status": "unavailable"}, {"authority_status": "other"},
                               {"later_order_effects": ["unexpected", "extra"]}):
                    self.assertEqual(reader(loc.ACT, [{**order, **update}], None, None), ())

    def test_changes_reject_shifted_target_or_date(self):
        self.assertEqual(set(self.receipt["later_effects"]), set(loc.CHANGES))
        for item, (change,) in self.receipt["later_effects"].items():
            for update in ({"affected_label": "art. 2"}, {"affecting_path": "other"}, {"stages": []}):
                with self.assertRaisesRegex(ValueError, "later changes"):
                    loc.check_change(item, {**change, **update}, None)
