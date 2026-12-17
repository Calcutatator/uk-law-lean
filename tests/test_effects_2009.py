import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import effects_2009 as audit


class ChangesTests(TestCase):
    def test_independent_effect_identifiers(self):
        record = {"id": "i", "attributes": {"URI": "u"}, "affecting_act": "ukpga/2009/1"}
        audit.check_rows([record], 1)
        for changed in ({"id": "j"}, {"attributes": {"URI": "v"}}):
            with self.assertRaises(ValueError):
                audit.check_rows([record, record | changed], 2)

    def test_church_appointments_and_earlier_revisions_stay_separate(self):
        record = {"affected_act": "ukcm/2009/1", "affecting_act": "ukci/2010/8", "type": audit.START}
        self.assertEqual(audit.classification(record, set()), "churchInstrument")
        self.assertEqual(audit.classification(record | {"type": "amendment to earlier commencing SI"}, set()),
                         "changeToEarlierAppointment")
        with self.assertRaises(ValueError):
            audit.classification(record | {"affecting_act": "unexpected/2010/3"}, set())

    def test_ledger_counts_and_batches(self):
        data = audit.read(audit.OUTPUT / "coverage.json")
        inv = data["inventory"]
        self.assertIsNone(data["in_force_denominator"])
        self.assertEqual(set(data["feeds"]), set(audit.read(audit.ROSTER)["acts"]))
        classes, stages, starts = Counter(), Counter(), Counter()
        with gzip.open(audit.OUTPUT / "changes.jsonl.gz") as lines:
            for entry in map(json.loads, lines):
                r = entry["record"]
                classes[entry["classification"]] += 1
                stages.update(s["result"] for s in r["stages"])
                if r["type"] == audit.START:
                    starts.update(s["result"] for s in r["stages"])
        self.assertEqual(classes, inv["classes"])
        self.assertEqual(stages, inv["stages"])
        self.assertEqual(starts, inv["commencement_stages"])
        self.assertEqual(stages.total(), sum(f["stages"] for f in inv["proofs"]))
        for batch in inv["proofs"]:
            self.assertEqual(audit.digest(audit.OUTPUT / "proofs" / batch["file"]), batch["sha256"])
