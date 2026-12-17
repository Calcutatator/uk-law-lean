import json
from dataclasses import asdict, replace
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest import TestCase

from audit import police_repetition_2011 as repeat
from audit.bulk_inputs import digest
from audit.sources import xml_url


class PoliceRepetitionTests(TestCase):
    def setUp(self):
        self.result = json.loads((repeat.OUTPUT / "sources.json").read_bytes())
        self.first = (repeat.EARLY, {"url": xml_url(repeat.ITEM, "made"), "sha256": repeat.police.PINS[repeat.ITEM][1]})
        self.second = (repeat.LATER, {"url": xml_url(repeat.ITEM, repeat.JAN), "sha256": repeat.police.REVISED[repeat.JAN]})

    def test_receipt_identity_and_history(self):
        for path, sha in self.result["source_hashes"].items():
            self.assertEqual(digest(Path(path)), sha)
        for key, sha in repeat.EDITION.items():
            self.assertEqual(self.result["official_source_hashes"][xml_url(*key)], sha)
        self.assertEqual(self.result["print"]["pages"], [1, 4, 6])
        self.assertEqual(self.result["publication"][repeat.DEC]["intro_version_starts"], repeat.DEC)
        self.assertEqual(self.result["publication"][repeat.DEC]["intro_version_ends"], repeat.JAN)
        self.assertEqual(self.result["publication"][repeat.JAN]["intro_version_starts"], repeat.JAN)
        self.assertEqual(len(self.result["publication"][repeat.DEC]["commencement_notes"]), 1)
        self.assertEqual(len(self.result["publication"][repeat.JAN]["commencement_notes"]), 2)

    def test_only_the_repeated_intro_is_removed(self):
        untouched = replace(repeat.LATER, included=(repeat.ACT + "/section/84",), excluded=())
        original = [self.second, (untouched, self.second[1])]
        bindings = {repeat.EARLY.clause: [self.first], repeat.LATER.clause: original}
        repeat.adjust(bindings)
        late, other = bindings[repeat.LATER.clause]
        self.assertEqual(late, (replace(repeat.LATER, excluded=(repeat.LAST_SUB, repeat.INTRO)), self.second[1]))
        self.assertEqual(other[0], untouched)
        self.assertEqual(bindings[repeat.EARLY.clause], [self.first])
        self.assertEqual(original[0], self.second)
        for n in range(1, 13):
            path = f"{repeat.S82}/{n}"
            days = [a.day for a in (repeat.EARLY, late[0]) if repeat.police.life.scope_covers(a, path, "england")]
            self.assertEqual(days, [repeat.DEC if n in (1, 12) else repeat.JAN])

    def test_reject_different_sources_dates_purposes_and_territories(self):
        for wrong in ([], [self.first, self.first], [(replace(repeat.EARLY, quality="qualified"), self.first[1])],
                      [(replace(repeat.EARLY, day=repeat.JAN), self.first[1])], [(repeat.EARLY, self.second[1])],
                      [(replace(repeat.EARLY, territories=("england",)), self.first[1])]):
            with self.assertRaisesRegex(ValueError, "independent"):
                repeat.adjust({repeat.EARLY.clause: wrong, repeat.LATER.clause: [self.second]})
        with self.assertRaisesRegex(ValueError, "independent"):
            repeat.adjust({repeat.EARLY.clause: [self.first], repeat.LATER.clause: [(repeat.LATER, self.first[1])]})
        absent = {}
        repeat.adjust(absent)
        self.assertFalse(absent)

    def test_target_amendments_and_transition_are_distinct(self):
        notes = self.result["target_amendments"]
        self.assertEqual(len(notes[repeat.DEC]), 1)
        self.assertIn("82(12)", notes[repeat.DEC][0])
        self.assertEqual(len(notes[repeat.JAN]), 11)
        self.assertEqual(len([v for v in notes[repeat.JAN] if "art. 9(1)(3)" in v]), 10)
        self.assertEqual(notes[repeat.NOV], notes[repeat.JAN])
        self.assertEqual(self.result["article_9_ends"], repeat.NOV)
        self.assertIn("until the coming into force of section 1", self.result["provisions"]["article_9"][0])

    def test_witness_rebuild_and_conflict_rejection(self):
        later = replace(repeat.LATER, excluded=(repeat.LAST_SUB, repeat.INTRO))
        rules = [{"authority": asdict(a)} for a in (repeat.EARLY, later)]
        acts = [{"act": repeat.ACT, "direct_authorities": rules}]
        with TemporaryDirectory() as work:
            proof, receipt = repeat.witness(acts, Path(work))
            self.assertEqual(receipt, self.result["proof"])
            self.assertEqual(proof.read_bytes(), (repeat.OUTPUT / proof.name).read_bytes())
            rules.append({"authority": asdict(repeat.LATER)})
            with self.assertRaisesRegex(ValueError, "repeated reading"):
                repeat.witness(acts, Path(work))

    def test_reject_wrong_edition(self):
        fake = SimpleNamespace(document=lambda item, day: SimpleNamespace(digest="wrong"))
        with self.assertRaisesRegex(ValueError, "historical edition"):
            repeat.edition(fake, repeat.ACT, repeat.JAN)
