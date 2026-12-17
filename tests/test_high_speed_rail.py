import gzip
import json
from collections import Counter
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import high_speed_rail as rail


class HighSpeedRailTests(TestCase):
    @classmethod
    def setUpClass(cls):
        with gzip.open(rail.OUTPUT / "resolutions.jsonl.gz") as stream:
            records = list(map(json.loads, stream))
        cls.days = {(r["path"], r["territory"]): r["start"] for r in records}
        cls.sources = Counter(r["basis"] for r in records)
        cls.aliases = json.loads((rail.OUTPUT / "aliases.json").read_bytes())
        cls.inv = json.loads((rail.OUTPUT / "coverage.json").read_bytes())

    def test_exact_and_unique(self):
        self.assertEqual(len(self.days), self.sources.total())
        self.assertEqual(len(self.days), self.inv["resolved"])
        self.assertEqual(len(self.days), 11508)
        self.assertEqual(self.sources[rail.SI + "/regulation/2"], 96)
        self.assertEqual((rail.OUTPUT / "Checked.lean").read_text(), rail.proof(self.inv))

    def test_historical_dates_do_not_follow_current_edition_date(self):
        for suffix, day in [
            ("section/6", rail.LONDON), ("section/11", rail.ORDER),
            ("schedule/14/paragraph/10", rail.ORDER), ("section/7/2/c", rail.ORDER),
            ("section/49/6A", rail.CREWE), ("schedule/9/paragraph/2/8B", rail.ORDER),
            ("schedule/9/paragraph/2/8B/b", rail.CREWE),
        ]:
            for t in rail.tp.TERRITORIES:
                self.assertEqual(self.days[rail.F + "/" + suffix, t], ["wholeStarted", day])

    def test_renamed_subtrees_are_paired_once(self):
        self.assertEqual(len(self.aliases), 48)
        self.assertEqual(len(set(self.aliases.values())), 48)
        for old, new in self.aliases.items():
            self.assertEqual(new, old.replace("1n1", "1"))
            for territory in rail.tp.TERRITORIES:
                self.assertEqual(self.days[old, territory], self.days[new, territory])

    def test_appointment_excludes_neighbours_and_qualified_dates(self):
        self.assertFalse(rail.under("x/section/111", "x/section/11"))
        stage = {"day": rail.ORDER, "qualification": "whole", "additional_scope": False}
        rows = [{"type": "coming into force", "savings": [], "affecting_path": rail.SI + "/regulation/2",
                 "affected_label": x, "stages": [stage]}
                for x in ["s. 11", *(f"Sch. 14 para. {k}" for k in range(1, 11))]]
        rail.appoint(rows)
        for bad in (rows[:-1], [*rows, rows[0]], [*rows[:-1], rows[0]],
                    [*rows[:-1], dict(rows[-1], stages=[stage | {"additional_scope": True}])]):
            with self.assertRaises(ValueError):
                rail.appoint(bad)

    def test_label_nesting_and_note_must_survive(self):
        def read(tag):
            return ET.fromstring(f'<{tag} xmlns="{rail.LEG[1:-1]}"><Pnumber>1</Pnumber>text</{tag}>')
        self.assertNotEqual(rail.identity(read("P1")), rail.identity(read("P2")))
        with self.assertRaises(ValueError):
            rail.identity(read("P1"), moved_note=True)
