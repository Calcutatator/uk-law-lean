import json
from pathlib import Path
from unittest import TestCase

from audit import ni_numbering_2009 as ni


class NorthernIrelandNumbering2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(ni.REVIEW.read_bytes())
        cls.journal = json.loads((ni.OUTPUT / "journal.json").read_bytes())

    def test_one_numbering_defect_in_three_editions(self):
        self.assertTrue(self.data["include"])
        self.assertEqual(self.data["occurrences"], 1)
        self.assertIsNone(self.data["unique_target"])
        for edition in ("original", "on_appointment", "dated"):
            source = self.data[edition]
            self.assertEqual(source["window"], ni.WINDOW)
            self.assertEqual(source["labels"], [9, 9])
            self.assertEqual(len(source["siblings"]), 51)
            self.assertEqual(len(set(source["siblings"])), 50)
            self.assertEqual([x["uri"].split("/")[-1] for x in source["entries"]], ["9n1", "9n2"])
            self.assertEqual([x["target"] for x in source["entries"]], [18, 19])
            self.assertEqual(source, self.data["original"])

    def test_print_reader_rejects_repaired_number_or_wrong_page(self):
        page = """Health and Social Care (Reform) Act (Northern Ireland) 2009 SCH. 6
        (8) In Article 17
        (9) In Article 18 (schemes)—
        (9) Omit Article 19 (joint committees).
        (10) In Article 21
        46"""
        self.assertEqual(ni.print_window(page), self.data["print"]["window"])
        self.assertEqual((self.data["print"]["pdf_page"], self.data["print"]["printed_page"]), (48, 46))
        for bad in [page.replace("(9) Omit", "(10) Omit"), page.replace("46", "47"),
                    page.replace("Article 19", "Article 20")]:
            with self.assertRaises(ValueError):
                ni.print_window(bad)

    def test_substitutions_keep_distinct_wording(self):
        original = self.data["original"]["entries"][0]["words"]
        edits = ni.substitutions(original)
        self.assertEqual(edits[3], (ni.OLD, "body"))
        self.assertEqual(edits[5], (ni.OLD, ni.NEW))
        self.assertNotIn(2, edits)
        for bad in [original.replace("(3)", "(2)"), original.replace("the Regional Agency", "another body"),
                    original.replace("“body”", "“the body”"), self.data["original"]["entries"][1]["words"]]:
            with self.assertRaises(ValueError):
                ni.substitutions(bad)

    def test_appointment_and_later_controls(self):
        controls = self.data["controls"]
        self.assertEqual(self.data["appointment"]["day"], "2009-04-01")
        self.assertEqual(self.data["appointment"]["territory"], "N.I.")
        self.assertEqual(len(controls["appointments"]), 7)
        self.assertEqual(len(controls["target_effects"]), 8)
        self.assertEqual(set(controls["later_omissions"]), {"Sch. 6 para. 3(49)", "Sch. 6 para. 3(50)(b)"})
        self.assertTrue(all(f["complete"] for f in controls["feeds"].values()))
        self.assertEqual(sum(f["unique_entries"] for f in controls["feeds"].values()), 950)
        for key in ["s. 32", "s. 33", "Sch. 6 para. 3", "Sch. 7"]:
            effect = controls["appointments"][key]
            self.assertEqual((effect["item"], effect["day"], effect["clause"]), (ni.ORDER, ni.START, "art. 2"))
        self.assertEqual(controls["appointments"]["Sch. 1 para. 11"]["day"], ni.TRANSFER)

    def test_target_reconstruction(self):
        snapshots = self.data["target"]["snapshots"]
        self.assertEqual(snapshots[ni.BEFORE], {"article18": ["servicesBoard"], "article19": True})
        self.assertFalse(snapshots[ni.START]["article19"])
        self.assertEqual(snapshots[ni.START]["article18"], snapshots[ni.EVE]["article18"])
        self.assertEqual(snapshots[ni.EVE]["article18"], ["regionalBoard", "localCommissioningGroup", "regionalAgency"])
        self.assertEqual(snapshots[ni.TRANSFER]["article18"], ["regionalAgency"])
        self.assertEqual(snapshots[ni.DAY], {"article18": ["regionalAgency"], "article19": False})

    def test_dual_authority_for_article_19(self):
        self.assertEqual(self.data["target"]["parallel_repeal"]["repeal"], "Article 19.")
        paths = self.data["controls"]["target_effects"]["art. 19"]["source_paths"]
        self.assertIn(ni.ADDRESS + "/9", paths)
        self.assertIn(ni.ACT + "/schedule/7", paths)
        self.assertNotIn(self.data["dated"]["entries"][1]["uri"].split("/id/")[1], paths)

    def test_uncertain_or_competing_date_rejected(self):
        valid = {"day": ni.START, "qualification": "whole"}
        row = {"id": "test", "affecting_act": ni.ORDER, "affecting_label": "art. 2",
               "type": "coming into force", "affecting_refs": [], "stages": [valid]}
        args = (ni.ORDER, "art. 2", "coming into force", ni.START)
        self.assertEqual(ni.checked_effect(row, *args)["day"], ni.START)
        for stages in [[], [dict(valid, qualification="qualified")], [dict(valid, day=ni.BEFORE)],
                       [valid, dict(valid, day=ni.TRANSFER)]]:
            with self.assertRaises(ValueError):
                ni.checked_effect(dict(row, stages=stages), *args)

    def test_hashes_and_replay(self):
        for path, digest in self.journal["inputs"].items():
            self.assertEqual(ni.digest(Path(path)), digest)
        for name, digest in self.journal["outputs"].items():
            self.assertEqual(ni.digest(ni.OUTPUT / name), digest)
        source = ni.proof(self.data)
        self.assertEqual(source, (ni.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(source.count("example : "), self.journal["kernel_examples"])
        self.assertEqual(ni.report(self.data), (ni.OUTPUT / "REPORT.md").read_text())
