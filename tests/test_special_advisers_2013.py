import json
from types import SimpleNamespace
from unittest import TestCase
from xml.etree import ElementTree

from audit.bulk_inputs import digest
from audit.sources import LEG
from audit.special_advisers_2013 import (
    ACT,
    AMENDED,
    LATER,
    LATER_RULES,
    MODEL,
    ORIGINAL,
    OUTPUT,
    PERIODS,
    TIME,
    TIMING,
    difference,
    groups,
    proof,
    review_dates,
)


def original_shape():
    root = ElementTree.Element(LEG + "Legislation")
    body = ElementTree.SubElement(root, LEG + "Body")
    for n in range(1, 14):
        section = ElementTree.SubElement(body, LEG + "P1", id=f"section-{n}")
        if n == 2:
            for j in range(1, 7):
                ElementTree.SubElement(section, LEG + "P2", id=f"section-2-{j}")
    return SimpleNamespace(root=root)


def with_note(note):
    root = ElementTree.Element(LEG + "Legislation")
    ElementTree.SubElement(root, LEG + "Commentary").text = note
    return SimpleNamespace(root=root)


class SpecialAdvisersTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.annual = json.loads(TIMING.read_bytes())
        self.words = self.result["acts"][ACT]["words"]

    def test_section_two_is_split_and_other_original_sections_have_one_group(self):
        actual = groups(original_shape(), self.words)
        self.assertEqual(self.result["groups"], actual)
        self.assertEqual(len(actual), 18)
        self.assertNotIn("2", actual)
        self.assertEqual([actual[f"2({i})"] for i in range(1, 7)],
                         ["remainder"] * 4 + ["immediate", "ministerialDisclosure"])
        self.assertEqual([n for n in ("6", "11") if actual[n] == "remainder"], ["6", "11"])

    def test_unexpected_and_duplicate_target_rejected(self):
        for target in ("2(6)", "2(7)", "2(5), 2(5)"):
            bad = self.words | {"section/12/1": self.words["section/12/1"].replace("2(5)", target)}
            with self.subTest(target=target), self.assertRaises(ValueError):
                groups(original_shape(), bad)
        shape = original_shape()
        shape.root.find(".//*[@id='section-2-4']").set("id", "section-2-9")
        with self.assertRaises(ValueError):
            groups(shape, self.words)

    def test_publisher_labels_do_not_dispose_of_legal_date(self):
        self.assertFalse(self.result["legal_date_selected"])
        note = self.result["annotation"]
        labels, actual = review_dates(self.words, with_note(note), self.annual)
        self.assertEqual(actual, note)
        self.assertEqual(labels, self.result["dates"])
        self.assertEqual([(r["publisher"], r["exclusion_reading"]) for r in labels],
                         [("2013-08-08", "2013-08-09"), ("2013-09-08", "2013-09-09")])
        self.assertEqual(set(self.result["snapshots"]), {date for row in labels
                         for date in (row["publisher"], row["exclusion_reading"])})

    def test_independent_changes_to_annotation_and_authority_rejected(self):
        note = self.result["annotation"]
        with self.assertRaises(ValueError):
            review_dates(self.words, with_note(note.replace("8.9.2013", "9.9.2013")), self.annual)
        words = self.words | {"section/12/2": self.words["section/12/2"].replace("after the day", "from the day")}
        with self.assertRaises(ValueError):
            review_dates(words, with_note(note), self.annual)
        self.annual["boundary_review"]["resolved"] = True
        with self.assertRaises(ValueError):
            review_dates(self.words, with_note(note), self.annual)

    def test_parallel_versions_respect_normalised_punctuation_but_not_omissions(self):
        old = {"s": ["person’s", "appointment"]}
        self.assertEqual(difference(old, {"s": ["person's appointment"], "t": ["new"]}),
                         {"changed": [], "added": ["t"]})
        self.assertEqual(difference(old, {"s": ["appointment"]})["changed"], ["s"])
        with self.assertRaises(ValueError):
            difference(old, {"t": ["new"]})

    def test_times_and_transitions_remain_separate(self):
        current = self.result["acts"][ACT]
        later = self.result["acts"][LATER]
        self.assertEqual(current["comparison"]["changed"], ["section/7/3"])
        self.assertEqual(len(current["changes"]["effects"]), 5)
        self.assertEqual([x["affected"] for x in later["changes"]["effects"]], ["s. 11"])
        self.assertIn("schedule/paragraph/4", current["words"])
        self.assertNotIn("schedule/paragraph/4", later["words"])
        for record, rules in [(current["words"], ORIGINAL), (later["words"], LATER_RULES),
                              (current["interpretation"]["words"], TIME), (later["interpretation"]["words"], TIME),
                              (self.result["amended_words"], AMENDED)]:
            self.assertEqual(record.keys(), rules.keys())
            for key, fragments in rules.items():
                self.assertTrue(all(x in record[key] for x in fragments))

    def test_model_and_source_receipt_reproduce_the_generated_checks(self):
        path = OUTPUT / "Checked.lean"
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["periods_sha256"], digest(PERIODS))
        self.assertEqual(self.result["proof_sha256"], digest(path))
        expected = path.read_text(encoding="utf-8")
        self.assertEqual(proof(self.result), expected)
        self.result["dates"][0]["exclusion_reading"] = "2013-08-08"
        self.assertNotEqual(proof(self.result), expected)
