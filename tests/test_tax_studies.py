import json
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import income_tax_rates as income
from audit import tax_parts, tax_publications, wording_editions
from audit.bulk_inputs import digest
from audit.sources import LEG


def receipt(module):
    return json.loads((module.OUTPUT / "coverage.json").read_bytes())


def child(parent, level, label, content=""):
    node = ET.SubElement(parent, LEG + f"P{level}")
    ET.SubElement(node, LEG + "Pnumber").text = label
    ET.SubElement(node, LEG + "Text").text = content
    return node


class InsertionTests(TestCase):
    def test_receiving_labels_are_checked_in_context(self):
        original = child(ET.Element("original"), 1, "10")
        a = child(original, 2, "1")
        child(a, 3, "a", "matches")
        child(a, 3, "b", "moved")
        later = child(ET.Element("later"), 1, "10")
        above = child(later, 2, "1")
        matched = child(above, 3, "a", "matches")
        moved = child(child(later, 2, "2"), 3, "b", "moved")
        result = dict(tax_parts.compare_clauses(original, later))
        self.assertEqual(result[matched], "numberedClause")
        self.assertEqual(result[moved], "ambiguousOrAdded")
        self.assertEqual(result[above], "changedAtInsertion")
        self.assertEqual(result[later], "changedAtInsertion")

    def test_nested_amendment_and_repeated_numbers_are_not_inherited(self):
        s = child(ET.Element("parent"), 1, "10")
        a = child(s, 2, "1", "first")
        b = child(s, 2, "1", "second")
        quoted = child(ET.SubElement(s, LEG + "BlockAmendment"), 2, "2")
        result = dict(tax_parts.compare_clauses(s, s))
        self.assertNotIn(quoted, result)
        self.assertEqual(result[a], "ambiguousOrAdded")
        self.assertEqual(result[b], "ambiguousOrAdded")

    def test_prior_address_and_ambiguous_first_edition_do_not_pass(self):
        node = ET.Element("node")
        for before, original in (({"a": 1}, {}), ({}, {"a": 1})):
            self.assertEqual(tax_parts.reconcile_node(node, "wholeSection", "a", "2020-01-01",
                                                      {}, before, original, {}), "priorAddress")
        self.assertEqual(tax_parts.reconcile_node(node, "changedAtInsertion", "a", "2020-01-01",
                                                  {}, {}, {}, {}), "changedAtInsertion")
        duplicate = {"a": [(node, None), (node, None)]}
        self.assertEqual(tax_parts.reconcile_node(node, "wholeSection", "a", "2020-01-01",
                                                  duplicate, {}, {}, {}), "ambiguousFirstEdition")

    def test_wrong_qualification_on_known_effect_fails(self):
        owner, ref = tax_parts.RETRO
        spec = json.loads(tax_parts.CONFIG.read_bytes())[owner]["insertions"][ref]
        stage = {"attributes": dict(spec["timing"]), "day": "2014-04-01"}
        record = {"id": spec["effect"], "type": "inserted", "affected_act": spec["target"],
                  "affecting_act": owner, "affecting_refs": [{"attributes": {"Ref": ref}}],
                  "attributes": {"Applied": "true"}, "stages": [stage]}
        self.assertEqual(tax_parts.check_record([record], owner, ref, spec, "2014-07-17")[0], "2014-04-01")
        stage["attributes"]["OtherQualification"] = "unreviewed"
        with self.assertRaises(ValueError):
            tax_parts.check_record([record], owner, ref, spec, "2014-07-17")

    def test_first_review_and_later_edits_remain_separate(self):
        data = receipt(tax_parts)
        studies, owners = data["studies"], list(data["by_owner"].values())
        self.assertEqual(len(studies), 11)
        self.assertEqual(sum(len(s["instructions"]) for s in studies.values()), 42)
        self.assertEqual(sum(r["alreadyReviewed"] for r in owners), 12320)
        self.assertEqual(sum(r["changedSinceInsertion"] for r in owners), 2716)
        self.assertEqual(sum(r["changedSinceInsertion"] + r["sameDatedText"] for r in owners), data["resolved"])


class TaxSourceTests(TestCase):
    def test_rate_order_year_and_component_are_not_interchangeable(self):
        words = ("For the tax year 2027-28 the savings rates of income tax are as follows— "
                 "the savings basic rate is 22%, the savings higher rate is 42%, "
                 "and the savings additional rate is 47%.")
        self.assertEqual(income.triple(words, 2027, "savings"), [22, 42, 47])
        for bad in (words.replace("higher", "basic"), words.replace("savings", "property"),
                    words.replace("2027-28", "2026-27"), words + " 0%"):
            with self.assertRaises(ValueError):
                income.triple(bad, 2027, "savings")

    def test_annual_scope_and_generated_examples(self):
        data = receipt(income)
        by_year = {(r["year"], r["series"]): r["percent"] for r in data["annual_rates"]}
        self.assertEqual(len(by_year), 34)
        for series, first in (("main", 2015), ("default", 2017), ("savings", 2017)):
            for y in range(first, 2027):
                self.assertEqual(by_year[y, series], [20, 40, 45])
        self.assertEqual({k: v for (y, k), v in by_year.items() if y >= 2027},
                         {"savings": [22, 42, 47], "property": [22, 42, 47]})
        self.assertEqual(income.proof(data), (income.OUTPUT / "Checked.lean").read_text())

    def test_wording_and_publication_compared_separately(self):
        publications, rates = receipt(tax_publications), receipt(income)
        self.assertEqual(len(publications["wording"]["slips"]), 2)
        f = publications["formula"]
        self.assertEqual(f["dated"], ["MR", "MR", "AR"])
        self.assertEqual(f["required"], ["AR"] * 3)
        self.assertEqual(f["classification"], "revisedPublication")
        self.assertEqual(tax_publications.proof(publications), (tax_publications.OUTPUT / "Checked.lean").read_text())
        rows = receipt(wording_editions)["rows"]
        addresses = [r["address"] for r in rows]
        for finding in (publications["wording"], rates["wording"]):
            self.assertEqual(addresses.count(finding["address"]), 1)
            self.assertNotIn(finding["receiving_address"], addresses)
        self.assertNotIn("ukpga/2010/4/section/357A/3", addresses)
        self.assertEqual([r["element_id"] for r in rows[57:61]],
                         ["schedule-4-paragraph-52-3", "section-6-9", "section-126-8", "schedule-17-paragraph-57"])
        self.assertTrue(all(r["kind"] == "dated" and r["scope_note"] for r in rows[57:61]))

    def test_dependency_and_result_digests(self):
        for module in (tax_publications, income, tax_parts):
            record = receipt(module)
            for path, sha in record["dependencies"].items():
                self.assertEqual(digest(Path(path)), sha, path)
            for path, sha in record["outputs"].items():
                self.assertEqual(digest(module.OUTPUT / path), sha, path)
