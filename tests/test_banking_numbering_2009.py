import json
from copy import deepcopy
from unittest import TestCase

from audit import banking_numbering_2009 as b


class BankingNumbering2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((b.OUTPUT / "sources.json").read_bytes())
        cls.sources = b.OfficialSources(b.CACHE / "official", offline=True)
        cls.original = cls.sources.document(b.ACT, "enacted")
        cls.dated = cls.sources.document(b.ACT, str(b.AS_OF))

    def test_journal_and_proofs_rebuild_from_official_cache(self):
        self.assertEqual(b.verify(self.sources), self.record)
        self.assertEqual(b.proof(self.record), (b.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(b.report(self.record), (b.OUTPUT / "README.md").read_text())
        self.assertEqual(self.record["address"], "ukpga/2009/1/section/26/3")
        self.assertEqual(self.record["print"]["printed_page"], 13)
        self.assertEqual(self.record["print"]["pdf_page"], 23)
        self.assertEqual(self.record["listed_correction_slips"], 0)

    def test_occurrences_have_different_full_ids_and_the_same_label(self):
        row = self.record
        for edition in [row["enacted"], *row["earlier"], row["dated"]]:
            self.assertEqual(edition["labels"], ["a", "a"])
            self.assertEqual(edition["short_ids"], ["section-26-3-a"] * 2)
            self.assertEqual([p.rsplit("/", 1)[1] for p in edition["uris"]], ["an1", "an2"])
            self.assertEqual(edition["wording"], row["enacted"]["wording"])
            self.assertEqual(len(set(edition["wording"])), 2)

    def test_reject_renumbering_duplicate_uri_and_wrong_section(self):
        for doc in (self.original, self.dated):
            section = b.named(doc.root, "section-26")
            updated = deepcopy(section)
            first, second = b.named(updated, "section-26-3").iter(b.LEG + "P3")
            second.find(b.LEG + "Pnumber").text = "b"
            with self.assertRaises(ValueError):
                b.limbs(updated)
            second.find(b.LEG + "Pnumber").text = "a"
            second.set("IdURI", first.attrib["IdURI"])
            with self.assertRaises(ValueError):
                b.limbs(updated)
            with self.assertRaises(ValueError):
                b.limbs(b.named(doc.root, "section-27"))

    def test_preserve_general_and_limited_appointments(self):
        row = self.record
        self.assertEqual(row["assent"], "2009-02-12")
        self.assertEqual(row["order"]["made"], "2009-02-16")
        self.assertEqual(row["order"]["limited_day"], "2009-02-17")
        self.assertEqual(row["order"]["general_day"], "2009-02-21")
        self.assertEqual(row["start"], row["order"]["general_day"])
        self.assertEqual(row["extent"], "E+W+S+N.I.")
        self.assertEqual(row["controls"][b.ORDER]["entries"], 0)
        order = self.sources.document(b.ORDER, "made")
        target, = b.named(order.root, "schedule-paragraph-1").iter(b.LEG + "Text")
        target.text = target.text.replace("1 to 89", "1 to 25")
        with self.assertRaises(ValueError):
            b.commencement(self.original, self.dated, order)

    def test_subsequent_changes_and_express_saving(self):
        row = self.record
        first, second = row["earlier"]
        self.assertEqual(first["start"], row["start"])
        self.assertEqual(first["end_exclusive"], second["start"])
        self.assertEqual(second["end_exclusive"], row["dated"]["start"])
        self.assertIsNone(row["dated"]["end_exclusive"])
        self.assertEqual(first["consultees"], ["the FSA, and", "the Treasury."])
        self.assertEqual(second["consultees"], ["the PRA,", "the FCA, and", "the Treasury."])
        self.assertEqual(second["original_instrument"], "11(2)")
        self.assertEqual(row["dated"]["original_instrument"], "11(2) or 12(2)")
        self.assertEqual(row["revocation"]["saving"], "ukpga/2023/29/section/1/4")
        self.assertEqual(row["revocation"]["day"], "2023-08-29")
        self.assertEqual(row["amending_act_slips"][b.FINANCE]["target"], "Section 50(2)(b)")
        self.assertEqual(row["amending_act_slips"][b.FSMA]["target"], "Schedule 2, paragraph 33")

    def test_reject_additional_change_to_the_target_even_if_its_label_is_missing(self):
        rows = b.changes(self.sources, b.feed_for(self.sources, b.ACT), b.ACT)
        self.assertEqual(len(rows), 1651)
        self.assertEqual(len(b.section_history(rows)), 4)
        extra = {"affected_label": "", "affected_refs": [{"path": b.ADDRESS}], "stages": []}
        with self.assertRaises(ValueError):
            b.section_history(rows + [extra])

    def test_reject_territorial_narrowing_and_earlier_end(self):
        current = self.sources.document(b.ACT, str(b.AS_OF))
        clause = b.named(current.root, "section-26-3")
        clause.set("RestrictExtent", "E+W")
        with self.assertRaises(ValueError):
            b.version(current, b.EXTENDED, None)
        del clause.attrib["RestrictExtent"]
        clause.set("RestrictEndDate", "2024-01-01")
        with self.assertRaises(ValueError):
            b.version(current, b.EXTENDED, None)
