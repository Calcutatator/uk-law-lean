import gzip
import json
from collections import Counter
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import commencement_followups as aggregate
from audit import finance_followup_2014 as f


def clock(path):
    return f.route(f.subject(f.ACT + "/" + path))[:2]


class Finance2014(TestCase):
    def test_part_three(self):
        self.assertEqual(clock("section/155/3"), (f.EXACT, f.ASSENT))
        self.assertEqual(clock("section/164"), (f.BOUND, "2014-12-01"))
        self.assertEqual(clock("section/164/1"), (f.EXACT, f.ASSENT))
        self.assertEqual(clock("section/164/2"), (f.EXACT, "2014-12-01"))
        self.assertEqual(clock("section/196"), (f.HOLD, ""))
        for n in (27, 31):
            self.assertEqual(clock(f"schedule/28/paragraph/{n}"), (f.EXACT, "2014-12-01"))
        for n in (28, 29, 30):
            self.assertEqual(clock(f"schedule/28/paragraph/{n}"), (f.HOLD, ""))

    def test_deemed_clock_differs_from_application(self):
        self.assertEqual(clock("section/47"), (f.EXACT, "2014-04-06"))
        self.assertEqual(clock("section/77/1"), (f.BOUND, "2014-07-17"))
        self.assertEqual(clock("schedule/8/paragraph/234"), (f.EXACT, "2014-04-06"))
        self.assertEqual(clock("schedule/16"), (f.EXACT, "2014-04-01"))
        self.assertEqual(clock("schedule/24/paragraph/8"), (f.EXACT, "2014-04-28"))
        self.assertEqual(clock("schedule/9/paragraph/43"), (f.EXACT, "2015-04-06"))
        self.assertEqual(clock("schedule/9/paragraph/44"), (f.EXACT, f.ASSENT))
        self.assertEqual(clock("schedule/9"), (f.BOUND, "2015-04-06"))
        self.assertEqual(clock("schedule/22/paragraph/23"), (f.EXACT, f.ASSENT))
        self.assertEqual(clock("schedule/7/paragraph/6/3"), (f.BOUND, "2014-09-01"))
        self.assertEqual(clock("schedule/7/paragraph/6/4"), (f.BOUND, f.ASSENT))
        self.assertEqual(clock("schedule/17/paragraph/1"), (f.BOUND, "2014-07-18"))

    def test_partial_orders(self):
        for path in [
            "schedule/38",
            "schedule/38/paragraph/16",
            "schedule/38/paragraph/16/8/a",
            "schedule/38/paragraph/16/10",
            "schedule/38/paragraph/16/10/a",
            "schedule/38/paragraph/16/11",
            "schedule/21/paragraph/3",
            "schedule/4/paragraph/17",
            "schedule/18/paragraph/8",
        ]:
            self.assertEqual(clock(path), (f.HOLD, ""), path)
        self.assertEqual(clock("schedule/38/paragraph/16/10/b"), (f.EXACT, f.ASSENT))
        self.assertEqual(clock("schedule/4/paragraph/1"), (f.BOUND, "2014-08-22"))
        self.assertEqual(clock("section/32/3"), (f.BOUND, f.ASSENT))
        self.assertEqual(clock("section/18/4"), (f.BOUND, "2015-04-06"))
        with self.assertRaises(ValueError):
            clock("section/236A")

    def test_guardrails(self):
        initial = {
            "act": f.ACT,
            "path": f.ACT + "/section/155",
            "territory": "england",
            "start": [f.HOLD],
            "extent_reading": "insidePublishedExtent",
            "whole_days": [],
            "remainder_days": [],
            "reported_later_effects": True,
        }
        decision = f.route(f.subject(initial["path"]))
        for update in (
            {"reported_later_effects": False},
            {"whole_days": [f.ASSENT]},
            {"start": [f.EXACT, "2015-04-06"]},
            {"start": [f.EXTENT]},
            {"act": "ukpga/2014/25"},
            {"start": ["conflictingWholeDates"]},
        ):
            with self.assertRaises(ValueError):
                f.revised({**initial, **update}, decision)
        self.assertIsNone(f.revised({**initial, "start": [f.EXACT, f.ASSENT]}, decision))

    def test_numbered_identity(self):
        def sample(label, body):
            return ET.fromstring(f'<P2 xmlns="{f.LEG[1:-1]}"><Pnumber>{label}</Pnumber><Text>{body}</Text></P2>')

        t = f.fingerprint(sample("2", "A “term”"))
        self.assertEqual(t, f.fingerprint(sample("2", 'A " term "')))
        self.assertNotEqual(t, f.fingerprint(sample("3", "A “term”")))
        self.assertNotEqual(t, f.fingerprint(sample("2", "A “term”.")))
        base = f.ACT + "/section/242/"
        self.assertEqual(
            f.inserted_paths({"affected_refs": [{"path": base + "1A", "up_to": base + "1C"}]}),
            [base + "1A", base + "1B", base + "1C"],
        )
        with self.assertRaises(ValueError):
            f.inserted_paths({"affected_refs": [{"path": base + "1A", "up_to": f.ACT + "/section/243/1C"}]})

    def test_actual_ledger_matches_pinned_baseline(self):
        result = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(result["initial"], 26740)
        self.assertEqual(result["remaining"], 1272)
        for name, expected in result["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / name), expected)
        self.assertEqual(f.proof(result), (f.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(f.report(result), (f.OUTPUT / "REPORT.md").read_text())
        by_key = {}
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as lines:
            for record in map(json.loads, lines):
                key = aggregate.validate(record, (f.ACT,))
                self.assertNotIn(key, by_key)
                by_key[key] = record
        self.assertEqual(Counter(x["start"][0] for x in by_key.values()), {f.EXACT: 23036, f.BOUND: 2432})
        self.assertEqual(Counter(x["prior"][0] for x in by_key.values()), {f.HOLD: 24716, f.EXTENT: 752})
        self.assertEqual(by_key[f.ACT + "/section/236A", "scotland"]["start"], [f.EXACT, "2021-06-10"])
        self.assertNotIn((f.ACT + "/schedule/34A/paragraph/25", "england"), by_key)
        self.assertNotIn((f.ACT + "/section/300", "northernIreland"), by_key)
        with gzip.open(f.LEDGER) as lines:
            for line in lines:
                if f.ACT.encode() not in line:
                    continue
                row = json.loads(line)
                key = row["path"], row["territory"]
                if key in by_key:
                    self.assertEqual(aggregate.match(by_key.pop(key), row), ["laterEffectNeedsReview"])
        self.assertFalse(by_key)
