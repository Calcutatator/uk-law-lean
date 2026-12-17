import copy
import gzip
import json
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from unittest import TestCase

from audit import tax_appointments_2009 as a


class FinanceAppointments2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(a.REVIEW.read_bytes())
        cls.journal = json.loads((a.OUTPUT / "journal.json").read_bytes())
        cls.routes = cls.data["routes"]
        with gzip.open(a.LEDGER, "rt") as stream:
            cls.records = [r["record"] for r in map(json.loads, stream) if r["classification"] == "anotherAct"]

    def test_exact_published_addresses_and_ids(self):
        expected = {(r["id"], r["attributes"]["URI"], r["affected_refs"][-1]["path"],
                     r["affecting_refs"][-1]["path"]) for r in self.records}
        reviewed = {(r["effect_id"], r["uri"], a.TAX + "/" + r["target"], group["authority"])
                    for group in self.routes.values() for r in group["records"]}
        self.assertEqual(len(reviewed), 122)
        self.assertEqual(expected, reviewed)
        self.assertEqual(self.data["totals"], {"all": 122, "purposeOnly": 118, "associatedSchedule": 4,
                                               "whole": 0, "retroactive": 6, "unique_targets": 50})
        self.assertEqual(Counter(r["affecting_act"] for r in self.records),
                         {a.Y13: 45, a.Y16: 18, a.Y19: 49, a.Y20: 5, a.Y22: 5})

    def test_qualification_rejected_on_strengthening_or_date_shift(self):
        r = next(row for row in self.records if row["affecting_act"] == a.Y20)
        a.qualified_row(r, "intermediary")
        for field, value in [("qualification", "whole"), ("day", "2021-04-05"),
                             ("additional_scope", False), ("prospective", True)]:
            changed = copy.deepcopy(r)
            changed["stages"][0][field] = value
            with self.assertRaises(ValueError):
                a.qualified_row(changed, "intermediary")
        for changed in [{**r, "savings": []}, {**r, "affecting_act": a.Y22}, {**r, "id": "test"}]:
            with self.assertRaises(ValueError):
                a.qualified_row(changed, "intermediary")

    def test_schedules_are_associated_only_for_two_directions(self):
        for name in ("intermediary", "protection"):
            group = self.routes[name]
            self.assertEqual(group["day"], "2021-04-06")
            self.assertEqual([r["target"] for r in group["records"] if r["scope"] == "associatedSchedule"],
                             ["schedule/53", "schedule/54"])
        self.assertEqual(len(self.routes["landInterest"]["records"]), 3)
        self.assertNotEqual(self.routes["intermediary"]["purpose"], self.routes["protection"]["purpose"])
        self.assertTrue(self.routes["protection"]["retrospective"])
        self.assertFalse(self.routes["intermediary"]["retrospective"])

    def test_separate_purpose_and_application_dates(self):
        for name, length in [("landReturns", 27), ("landPayments", 18), ("atedReturns", 27),
                             ("atedPayments", 18), ("apprenticeship", 18), ("penaltyInterest", 1)]:
            self.assertEqual(len(self.routes[name]["records"]), length)
        self.assertEqual(self.routes["penaltyInterest"]["day"], "2014-05-06")
        self.assertEqual(self.routes["landReturns"]["day"], "2019-02-12")
        self.assertEqual(self.routes["landInterest"]["day"], "2019-04-06")
        self.assertEqual(self.routes["apprenticeship"]["day"], "2016-09-15")
        self.assertEqual(self.data["conditions"]["first_levy_year"], "2017-04-06")
        self.assertEqual(self.data["conditions"]["land_other_residential"], "2020-04-06")

    def test_later_controls(self):
        self.assertTrue(all(g["complete"] for g in self.data["feeds"].values()))
        self.assertEqual(sum(r["count"] for r in self.data["feeds"].values()), 1975)
        self.assertEqual(len(self.data["controls"]["section103_applications"]), 12)
        self.assertEqual(len(self.data["controls"]["land_schedule_changes_reserved"]), 14)
        self.assertEqual([self.data["feeds"][k]["count"] for k in (a.FIRST, a.SUN, a.APP)], [0, 0, 0])

    def test_supplemental_window_and_exact_arithmetic(self):
        d = self.data["business"]
        self.assertEqual([d[k] for k in ("window_first", "made", "extension_start", "old_end_exclusive",
                                        "window_end_exclusive", "ceiling_exclusive")],
                         ["2022-01-28", "2022-12-13", "2023-01-05", "2023-01-28", "2024-04-30", "2025-01-29"])
        self.assertEqual(d["aggregate_threshold_pence"], 100_000_000 * 100)
        self.assertTrue(d["strict"])
        self.assertEqual(80_000_000 * (100 - d["reduction_percent"]) * d["rate_percent"], 54_000_000 * 10_000)
        anchor = date(2022, 3, 1)
        end = anchor + timedelta(days=d["filing_period_days"] - 1)
        self.assertEqual(end, date(2022, 3, 30))
        self.assertEqual(end + timedelta(days=d["payment_gap_days"] + 1), date(2022, 4, 15))

    def test_wording_corroboration(self):
        rate, tax = [self.data[k] for k in ("wording", "business_wording")]
        for entry, name, phrase, printed, pdf in [
                (rate, "ukpga/2009/10/section/103/3/e", "is or is not to be take place", 52, 60),
                (tax, "ukpga/2022/3/schedule/10/paragraph/37", "capitals gains tax", 173, 183)]:
            self.assertEqual(entry["address"], name)
            self.assertEqual(entry["extent"], "E+W+S+N.I.")
            self.assertIn(phrase, entry["dated"])
            self.assertEqual(entry["dated"], entry["enacted"])
            self.assertEqual((entry["print"]["printed_page"], entry["print"]["pdf_page"]), (printed, pdf))
            self.assertFalse(entry["correction_linked_in_xml"])
        self.assertEqual(rate["bank_payroll_start"], "2010-08-31")
        self.assertEqual(rate["land_gains_start"], "2019-04-06")
        self.assertIsNone(rate["whole_start"])
        self.assertEqual(tax["default_start"], "2022-02-24")
        self.assertEqual(tax["window_end_exclusive"], "2024-04-30")

    def test_strict_source_identity_when_archive_available(self):
        try:
            docs, _, passed = a.read_sources(a.OfficialSources(a.CACHE / "official", offline=True))
        except FileNotFoundError:
            self.skipTest("Requires archived XML")
        self.assertEqual(a.reconcile(docs, passed, self.records), self.routes)
        duplicate = [*self.records[:-1], self.records[-2]]
        with self.assertRaises(ValueError):
            a.reconcile(docs, passed, duplicate)
        shifted = copy.deepcopy(self.records)
        shifted[0]["affected_refs"][-1]["path"] = a.TAX + "/schedule/55/paragraph/2"
        with self.assertRaises(ValueError):
            a.reconcile(docs, passed, shifted)
        altered = copy.deepcopy(docs[a.Y22, a.DAY])
        a.node(altered, "schedule/10/paragraph/43").text = "another date"
        with self.assertRaises(ValueError):
            a.business({**docs, (a.Y22, a.DAY): altered})

    def test_replay_and_evidence_binding(self):
        for name, pin in self.journal["inputs"].items():
            self.assertEqual(a.digest(Path(name)), pin)
        for name, pin in self.journal["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / name), pin)
        generated = a.proof(self.data)
        self.assertEqual(generated.count("example : "), self.journal["kernel_examples"])
        self.assertEqual(generated, (a.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(a.report(self.data), (a.OUTPUT / "REPORT.md").read_text())
        changed = copy.deepcopy(self.data)
        changed["routes"]["protection"]["records"][-1]["scope"] = "purposeOnly"
        self.assertNotEqual(a.proof(changed), generated)
