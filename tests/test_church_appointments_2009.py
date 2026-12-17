"""Public-receipt checks and adverse cases for the 2009 Church Measure."""

import gzip
import json
from copy import deepcopy
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import church_appointments_2009 as audit
from audit.bulk_inputs import digest
from audit.sources import LEG


class ChurchAppointments2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = audit.load(audit.OUTPUT / "sources.json")
        cls.summary = audit.load(audit.OUTPUT / "coverage.json")
        cls.orders = cls.receipt["instruments"]
        cls.starts = cls.receipt["starts"]
        with gzip.open(audit.EFFECTS.parent / "changes.jsonl.gz") as stream:
            cls.effects = [
                r["record"] for r in map(json.loads, stream) if r["record"]["affected_act"] == audit.ACT
            ]

    def test_receipt_and_model(self):
        for name, sha in self.summary["dependencies"].items():
            self.assertEqual(digest(Path(name)), sha)
        for name, sha in self.summary["sha256"].items():
            self.assertEqual(digest(audit.OUTPUT / name), sha)
        code, checks = audit.proof_source(self.receipt)
        self.assertEqual(checks, 58)
        self.assertEqual(code, (audit.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(len(self.receipt["source_hashes"]), 14)
        self.assertEqual(len(self.effects), 57)

    def test_first_and_second_instruments(self):
        first, second = (self.orders[k] for k in (audit.FIRST, audit.SECOND))
        self.assertEqual((first["dated"], first["appointed"]), ("2009-06-11", "2009-07-01"))
        self.assertIn("first day of July 2009: Section 2 Section 10 Section 13", first["body"])
        self.assertIn("eleventh day of June 2009 appointed", second["preliminaries"])
        self.assertIn("first day of July 2009", second["preliminaries"])
        self.assertEqual(second["dated"], second["appointed"])
        self.assertEqual(second["appointed"], "2009-11-24")

    def first_document(self):
        evidence = self.orders[audit.FIRST]
        root = ET.Element(LEG + "Legislation")
        ET.SubElement(root, LEG + "SecondaryPrelims").text = evidence["preliminaries"]
        body = ET.SubElement(root, LEG + "Body", RestrictStartDate=evidence["dated"])
        ET.SubElement(body, LEG + "P").text = evidence["body"].split(": Section")[0] + ":"
        items = ET.SubElement(body, LEG + "P")
        for number in (2, 10, 13):
            ET.SubElement(items, LEG + "ListItem").text = f"Section {number}"
        ET.SubElement(body, LEG + "P1group").text = "Dated this " + evidence["body"].split("Dated this ")[1]
        return SimpleNamespace(root=root)

    def test_mutated_date_maker_target_or_power_rejected(self):
        doc = self.first_document()
        self.assertEqual(audit.early(doc, audit.FIRST)["appointed"], "2009-07-01")
        for element, original, replacement in (
            ("P", "first day of July", "eleventh day of June"),
            ("P", "jointly appoint", "recommend"),
            ("P1group", "eleventh", "twelfth"),
            ("SecondaryPrelims", "section 13(2)", "section 12(2)"),
            ("ListItem", "Section 2", "Section 3"),
        ):
            doc = self.first_document()
            node = next(doc.root.iter(LEG + element))
            node.text = node.text.replace(original, replacement)
            with self.assertRaises(ValueError):
                audit.early(doc, audit.FIRST)

    def test_no_assumption_from_unavailable_search(self):
        controls = audit.load(audit.CONTROLS)
        self.assertEqual(set(controls), set(audit.ORDERS))
        for item, search in controls.items():
            audit.verify_search(search, item)
            self.assertFalse(self.orders[item]["later_changes_verified"])
            with self.assertRaises(ValueError):
                audit.verify_search({**search, "complete": True, "error": "", "total_reported": 0}, item)
        self.assertEqual(self.summary["verified_incoming_instrument_searches"], 0)

    def test_records_and_expanded_addresses(self):
        self.assertEqual(len(self.starts), 35)
        self.assertEqual(self.summary["dates_match"], 32)
        self.assertEqual(self.summary["original_targets_by_scope"], {"named": 7, "remainderOnly": 34})
        addresses = {p for r in self.starts for p in r["addresses"]}
        self.assertEqual(len(addresses), 41)
        self.assertNotIn(audit.ACT + "/section/11", addresses)
        for n in range(1, 9):
            (row,) = [r for r in self.starts if f"{audit.ACT}/section/11/{n}" in r["addresses"]]
            self.assertEqual(row["operative_day"], "2010-09-27" if n <= 3 else "2011-01-31")
            self.assertEqual(row["scope"], "named" if n <= 3 else "remainderOnly")
        for n in range(1, 23):
            self.assertEqual(f"{audit.ACT}/schedule/2/paragraph/{n}" in addresses, n not in (6, 10, 12, 13))
        self.assertEqual(self.receipt["repeal"]["day"], "2012-07-01")
        self.assertFalse(self.receipt["repeal"]["savings_resolved"])

    def test_disagreements_and_separate_insertion(self):
        different = [r for r in self.starts if not r["dates_agree"]]
        self.assertEqual([r["target"] for r in different], ["s. 2", "s. 10", "s. 13"])
        self.assertEqual([r["id"] for r in different], self.summary["different_dates"])
        for r in different:
            self.assertEqual(r["operative_day"], "2009-07-01")
            self.assertEqual(r["date_in_feed"], "2009-06-11")
            self.assertIn("11.6.2009", r["dated_annotation"])
        for item in (audit.THIRD, audit.LAST):
            self.assertEqual(
                self.orders[item]["earlier_appointments_table"][1],
                ["Sections 2, 10 and 13", "11th June 2009", "2009/1"],
            )
        insertion = self.receipt["later_insertion"]
        self.assertFalse(insertion["classified_as_appointment"])
        self.assertNotIn(insertion["effect_id"], self.summary["different_dates"])
        self.assertEqual(insertion["qualification"], "retrospective")
        self.assertIn("always had effect", insertion["retrospective_formula"])

    def reconstruct_annotations(self):
        root = ET.Element(LEG + "Legislation")
        for row in self.starts:
            if row["instrument"] != audit.FIRST:
                continue
            group = ET.SubElement(root, LEG + "P1group", RestrictStartDate=row["date_in_feed"])
            p = ET.SubElement(group, LEG + "P1", id="section-" + row["target"].split()[1])
            ET.SubElement(p, LEG + "CommentaryRef", Ref=row["id"])
            note = ET.SubElement(root, LEG + "Commentary", Type="I", id=row["id"])
            note.text = row["dated_annotation"]
            ET.SubElement(note, LEG + "Citation", URI="https://www.legislation.gov.uk/id/" + audit.FIRST)
        return SimpleNamespace(root=root)

    def test_effect_roster_matches_public_ledger(self):
        doc = self.reconstruct_annotations()
        rows = audit.reconcile(self.effects, self.orders, doc)
        self.assertEqual(rows, self.starts)
        for label in ("s. 2", "s. 8", "s. 11(1)-(3)", "Sch. 2 para. 1"):
            effects = deepcopy(self.effects)
            (row,) = [r for r in effects if r["affected_label"] == label and r["type"] == "coming into force"]
            if label == "s. 2":
                row["stages"][0]["day"] = "2009-07-01"
            elif label == "s. 8":
                row["affecting_act"] = audit.FIRST
            elif label == "s. 11(1)-(3)":
                row["affected_refs"][0]["up_to"] = audit.ACT + "/section/11/4"
            else:
                row["attributes"]["Comments"] = "without exception"
            with self.assertRaises(ValueError):
                audit.reconcile(effects, self.orders, doc)

    def test_proof_cannot_retarget_record(self):
        evidence = deepcopy(self.receipt)
        evidence["starts"][0]["addresses"] = [audit.ACT + "/section/1"]
        with self.assertRaises(ValueError):
            audit.proof_source(evidence)

    def test_application_limits(self):
        words = self.receipt["clauses"]
        self.assertIn("declaration in writing", words["section/1/4"])
        self.assertIn("with immediate effect", words["section/1/5"])
        self.assertIn("Royal Peculiar", words["section/9/4"])
        self.assertIn(
            "five years beginning with the day on which this section comes into force", words["section/11/3"]
        )
        self.assertIn("section 1(5) above shall not have effect", words["section/11/6"])
        self.assertIn("a vicar in a team ministry", words["section/11/7"])
        self.assertIn("date specified", words["section/11/7"])
