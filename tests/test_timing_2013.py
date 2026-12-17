import json
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.bulk_inputs import digest
from audit.reviewed_timing_2013 import HOUSING, LOCAL, ORIGINALS, readings
from audit.scottish_assent_2013 import FOI, FRANCHISE, bill_history, metadata
from audit.sources import LEG, META, TNA, Capture
from audit.welsh_public_audit_2013 import OUTPUT, check_events, wording

ROOT = Path("results/2026-12-11/primary-2013")


class Timing2013Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.coverage = json.loads((ROOT / "primary-timing/coverage.json").read_bytes())
        cls.acts = cls.coverage["acts"]

    def test_receipt_reconciles_source_and_proof_files(self):
        data = self.coverage
        self.assertEqual(len(self.acts), data["registrations"])
        self.assertEqual(sum(data["counts"].values()), sum(len(v["readings"]) for v in self.acts.values()))
        self.assertTrue(all(v["readings"] for v in self.acts.values()))
        self.assertEqual(digest(ROOT / "primary-sources.json"), data["source_capture_sha256"])
        for path, sha in data["timing_source_hashes"].items():
            self.assertEqual(digest(Path(path)), sha, path)
        for proof in data["proofs"]:
            self.assertEqual(digest(ROOT / "primary-timing" / proof["file"]), proof["sha256"])

    def test_dated_editions_and_known_gaps(self):
        data = json.loads((ROOT / "dated-sources.json").read_bytes())
        self.assertEqual(data["original_capture_sha256"], self.coverage["source_capture_sha256"])
        self.assertEqual(data["reader_sha256"], digest(Path("audit/provision_versions.py")))
        self.assertEqual(data["by_act"].keys(), self.acts.keys())
        gaps = []
        for act, row in data["by_act"].items():
            if "error" in row:
                self.assertIn("404", row["error"])
                gaps.append(act)
                continue
            edition = row["edition"]
            self.assertEqual(edition["act"], act)
            self.assertEqual(edition["edition_selector"], data["as_of"])
            self.assertEqual(edition["scope"], "whole")
            self.assertEqual(edition["self_uri"].replace("http://", "https://"), row["url"])
            self.assertEqual(len(row["sha256"]), 64)
        self.assertEqual(set(gaps), {f"ukla/2013/{i}" for i in range(1, 8)})

    def test_feed_totals_and_other_authorities(self):
        data = self.coverage["effect_inventory"]
        self.assertEqual(data["by_act"].keys(), self.acts.keys())
        self.assertEqual(sum(data["by_act"].values()), sum(data["types"].values()))
        self.assertEqual(sum(data["by_act"].values()), data["total"])
        self.assertEqual(data["other_cited_authorities"].keys(), self.coverage["church_review"]["as_made"].keys())
        self.assertFalse(self.coverage["church_review"]["later_changes_verified"])

    def test_wrong_version_cannot_use_assent_default(self):
        item = "ukla/2013/7"
        for version, sha in (("enacted", "changed"), ("2026-12-11", ORIGINALS[item])):
            capture = Capture(f"{TNA}/{item}/{version}/data.xml", sha, ET.Element("root"))
            with self.assertRaisesRegex(ValueError, "Review the original text again"):
                readings(item, capture, None, {}, [], {})

    def test_passage_is_not_assent_and_records_must_match(self):
        html = (f'<a href="{TNA}/{FRANCHISE}/contents">Act</a>'
                "The Bill was passed on 27 June 2013 and became an Act on 7 August 2013")
        self.assertEqual(bill_history(FRANCHISE, html), ("2013-06-27", "2013-08-07"))
        with self.assertRaises(ValueError):
            bill_history(FOI, html)
        with self.assertRaises(ValueError):
            bill_history(FRANCHISE, html + html)

    def test_ambiguous_metadata_is_rejected(self):
        root = ET.Element("root")
        group = ET.SubElement(ET.SubElement(root, META + "Metadata"), META + "PrimaryMetadata")
        capture = Capture("test", "", root)
        self.assertIsNone(metadata(capture))
        for day in ("2013-07-29", "2013-08-07"):
            ET.SubElement(group, META + "EnactmentDate", Date=day)
        with self.assertRaises(ValueError):
            metadata(capture)

    def test_original_metadata_retained_and_saving_checked(self):
        reviews = self.coverage["scottish_assent_review"]
        self.assertIsNone(reviews[FOI]["assent"]["metadata_day"])
        self.assertEqual(reviews[FRANCHISE]["assent"]["metadata_day"], "2013-07-29")
        self.assertEqual(reviews[FRANCHISE]["next_day"], "2013-08-08")
        self.assertEqual(reviews[FRANCHISE]["application_from"], "2013-10-01")
        self.assertEqual(reviews[FRANCHISE]["cessation"], "2015-01-01")
        qualified = [r["affected"] for r in reviews[FOI]["changes"] if r["stages"][0]["additional_scope"]]
        self.assertEqual(qualified, ["s. 5"])

    def test_no_whole_default_for_housing_or_fixed_penalty_implementation(self):
        default, *appointments = self.acts[HOUSING]["readings"]
        self.assertEqual(default["included"], ["section/12"])
        self.assertEqual({r["in_relation_to"] for r in appointments}, {"England", "Wales"})
        self.assertTrue(all(r["excluded"] == ["section/12"] for r in appointments))
        for item, path in LOCAL.items():
            gate, = [r for r in self.acts[item]["readings"] if r["clause"] == path]
            self.assertEqual(gate["outcome"], ["eventUnobserved"])
            self.assertTrue(gate["council_resolution_also_required"])

    def test_date_roles_stay_separate(self):
        self.assertTrue(all(r["rule"]["role"] == "temporalApplication"
                            for r in self.acts["ukpga/2013/12"]["readings"] if r["clause"]))
        tax, = [r for r in self.acts["ukpga/2013/29"]["readings"] if r["clause"] == "schedule/9/paragraph/6/2"]
        self.assertEqual(tax["outcome"], ["dated", "deemedCommencement", "2013-04-06"])
        for row in self.coverage["boundary_review"]["dates"]:
            self.assertNotEqual(row["publisher"], row["exclusion_reading"])
            reading, = [r for r in self.acts["nia/2013/8"]["readings"] if r["clause"] == row["clause"]]
            self.assertEqual(reading["outcome"], ["unresolvedWording"])


class WelshSavingTests(TestCase):
    def test_mixed_print_and_english_print_support_one_finding(self):
        record = json.loads((OUTPUT / "sources.json").read_bytes())
        self.assertEqual(record["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(record["reader_sha256"], digest(Path("audit/welsh_public_audit_2013.py")))
        self.assertEqual(record["prints"]["mi"]["pages"], {"87": "we", "88": "en"})
        self.assertIn("with respect that person", record["texts"]["en"])
        self.assertIn("o ran y person", record["texts"]["we"])
        rows = json.loads((ROOT.parent / "wording-register/occurrences.json").read_bytes())
        self.assertEqual([r["address"] for r in rows].count(record["address"]), 1)

    def test_missing_or_duplicate_nodes_stop_the_review(self):
        root = ET.Element("root")
        doc = Capture("test", "", root)
        with self.assertRaises(ValueError):
            wording(doc)
        for _ in range(2):
            ET.SubElement(root, LEG + "P2", id="schedule-3-paragraph-13-3")
        with self.assertRaises(ValueError):
            wording(doc)

    def test_qualified_omission_cannot_be_collapsed_into_the_early_appointment(self):
        record = json.loads((OUTPUT / "sources.json").read_bytes())
        rows = [{"affected_label": label, "affecting_label": clause, "type": "coming into force",
                 "affecting_act": "wsi/2013/1466", "stages": [{"day": day}]} for label, clause, day in record["events"]]
        self.assertEqual(len(check_events(rows)), 4)
        with self.assertRaises(ValueError):
            check_events([r for r in rows if r["affecting_label"] != "art. 2(x)"])
