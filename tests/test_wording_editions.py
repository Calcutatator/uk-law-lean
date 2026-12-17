import json
from collections import Counter
from hashlib import sha256
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import wording_editions as review
from audit.sources import LEG, Capture


class WordingEditionTests(TestCase):
    def test_local_democracy_only_the_retained_occurrence_is_counted(self):
        rows = review.read(review.OUTPUT / "coverage.json")["rows"]
        local = [r for r in rows if r["address"].startswith("ukpga/2009/20/")]
        self.assertEqual(len(local), 1)
        self.assertEqual(local[0]["address"], "ukpga/2009/20/section/67/4")
        self.assertIn("repealed", local[0]["scope_note"])

    def test_artifacts_match_every_register_occurrence(self):
        data = review.read(review.OUTPUT / "coverage.json")
        rows = review.read(review.REGISTER / "occurrences.json")
        self.assertEqual(len(data["rows"]), len(rows))
        self.assertEqual(data["register_sha256"], review.digest(review.REGISTER / "occurrences.json"))
        for n, (r, w) in enumerate(zip(rows, data["rows"], strict=True), 1):
            self.assertEqual(w["number"], n)
            self.assertEqual((r["address"], r["occurrence"]), (w["address"], w["occurrence"]))
            if w["kind"] == "dated":
                self.assertIn("/" + data["as_of"], w["document_uri"])
                self.assertEqual(w["sha256"], data["sources"][w["source"]])
            if w["kind"] == "made":
                self.assertTrue(w["document_uri"].endswith("/made"))
                self.assertTrue(w["feed"]["complete"])
                self.assertEqual(w["feed"]["unique_entries"], 0)
        self.assertEqual(Counter(r["kind"] for r in data["rows"]), {"dated": 54, "made": 3, "print": 7})
        self.assertTrue(data["rows"][24]["dated_request_returned"].endswith("/made"))
        for file, sha in data["dependencies"].items():
            self.assertEqual(review.digest(Path(file)), sha)
        for file, key in (("REPORT.md", "report_sha256"), ("Checked.lean", "proof_sha256"), ("index.html", "html_sha256")):
            self.assertEqual(review.digest(review.OUTPUT / file), data[key])

    def test_two_references_and_two_tax_sites_retain_scope(self):
        rows = review.read(review.OUTPUT / "coverage.json")["rows"][52:56]
        self.assertEqual([r["element_id"] for r in rows],
                         ["section-15-1", "section-15-3", "section-103-3-e", "schedule-10-paragraph-37"])
        self.assertTrue(all(r["kind"] == "dated" and r["scope_note"] for r in rows))
        self.assertEqual(rows[0]["witness"], rows[1]["witness"])
        self.assertIn("6 October 2011", rows[2]["scope_note"])
        entry = review.read(review.REGISTER / "occurrences.json")[54]["general_commencement"]
        self.assertEqual(entry["general_day"], "2011-10-06")
        self.assertIn("only affected", entry["qualification"])
        self.assertTrue(entry["order"].endswith("uksi/2011/2401/made/data.xml"))
        self.assertIn("30 April 2024", rows[3]["scope_note"])

    def test_search_page_is_self_contained_and_escapes_text(self):
        data = review.read(review.OUTPUT / "coverage.json")
        html = review.page_html(data)
        self.assertEqual(html, (review.OUTPUT / "index.html").read_text())
        self.assertNotIn("<script src=", html)
        self.assertEqual(html.count("<tr data-kind="), len(data["rows"]))
        self.assertEqual(html.count("<aside>"), len(review.NOTES))
        data["rows"][0]["observation"] = "<em>example</em>"
        self.assertIn("&lt;em&gt;example&lt;/em&gt;", review.page_html(data))
        data["rows"][0]["source"] = "https://example.org"
        with self.assertRaises(ValueError):
            review.page_html(data)

    def test_title_wording_is_checked_in_both_receiving_editions(self):
        data = review.read(review.OUTPUT / "coverage.json")
        baseline = (json.dumps(data["rows"][:61], indent=2, ensure_ascii=False) + "\n").encode()
        self.assertEqual(sha256(baseline).hexdigest(),
                         "73d50b2c240703d240c60bb9c0aaac04ff9713e14dd35580c843f16e7743c134")
        page = review.page_html(data)
        addressed = [r for r in data["rows"] if "receiving" in r]
        self.assertEqual([r["number"] for r in addressed], [62, 63])
        self.assertEqual([r["element_id"] for r in addressed], ["section-116-6-a", "section-317"])
        for r, path in zip(addressed, ("ukpga/1998/41/schedule/8A/paragraph/7/2A",
                                      "ukpga/2002/40/schedule/14"), strict=True):
            self.assertEqual(r["witness"], "Digital Markets, Competition and Consumer Act 2024")
            self.assertEqual(r["kind"], "dated")
            target = r["receiving"]
            self.assertEqual(target["address"], path)
            self.assertIn(f'href="{target["url"]}">Receiving Act</a>', page)
            self.assertEqual(set(target["editions"]), {"2025-01-01", data["as_of"]})
            for day, edition in target["editions"].items():
                self.assertIn("/" + day + "/", edition["url"])
                self.assertEqual(data["sources"][edition["url"]], edition["sha256"])
        addressed[0]["receiving"]["url"] = "https://example.org"
        with self.assertRaises(ValueError):
            review.page_html(data)

    def test_dated_request_returning_original_is_not_accepted_as_dated(self):
        owner = "wsi/2018/1302"
        root = ET.Element(LEG + "Legislation", IdURI="http://www.legislation.gov.uk/id/" + owner,
                          DocumentURI=f"http://www.legislation.gov.uk/{owner}/made")
        doc = Capture(review.xml_url(owner, review.DAY), "", root)
        with self.assertRaises(ValueError):
            review.identity(doc, owner, review.DAY)
        review.identity(doc, owner, "made")

    def test_dated_target_does_not_make_the_transition_a_dated_witness(self):
        entry = review.read(review.OUTPUT / "coverage.json")["rows"][63]
        self.assertEqual(entry["kind"], "made")
        self.assertEqual(entry["witness"], "section 409B of FSMA 2023")
        self.assertEqual(entry["review_url"], entry["print"]["url"] + "#page=7")
        self.assertIn("ukpga/2000/8/section/409B/2026-12-11/", entry["target"]["url"])
        self.assertEqual(entry["element_id"], "regulation-15-2")

    def test_repeated_characters_require_adjacent_sibling_labels(self):
        parent = ET.Element("parent")
        body = ET.SubElement(parent, "body")
        for value in ("a", "b", "a"):
            ET.SubElement(ET.SubElement(body, "paragraph"), LEG + "Pnumber").text = value
        with self.assertRaises(ValueError):
            review.duplicate(parent, "a")
        body.remove(body[1])
        self.assertEqual(review.duplicate(parent, "a"), ["a", "a"])
