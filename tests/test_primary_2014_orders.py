from datetime import date
import json
from types import SimpleNamespace
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.bulk_inputs import digest
from audit.primary_2014_orders import (
    BANK, FILM, FIRST_NI, NI, OUTPUT, PAYE, SEVEN, TABLES, WELSH, compare_stages, fixed_intro, ni_tables,
    proof_source, readings,
)
from audit.recovered_appointments import Order
from audit.sources import LEG


class ReviewedOrdersTests(TestCase):
    def test_explicit_separator_rendered_without_mutating_xml(self):
        tree = ET.fromstring(f"""<Body xmlns="{LEG[1:-1]}">
            <P1 id="article-3"><Text>2014<Character Name="NonBreakingSpace"/>come</Text></P1>
        </Body>""")
        before = ET.tostring(tree)
        self.assertEqual(fixed_intro(tree), "2014 come")
        self.assertEqual(ET.tostring(tree), before)
        tree.find(".//" + LEG + "Character").set("Name", "Other")
        with self.assertRaisesRegex(ValueError, "separator"):
            fixed_intro(tree)

    def test_ni_table_requires_first_column_and_exact_schedule_order(self):
        tree = ET.Element("Body")
        for i, sections in enumerate(TABLES, 1):
            schedule = ET.SubElement(tree, LEG + "Schedule", id=f"schedule-{i}")
            for first, second in [("Column 1 Provision of the Act", "Column 2 Subject matter"),
                                  *((f"Section {n}", "Section 99") for n in sections)]:
                row = ET.SubElement(schedule, "{http://www.w3.org/1999/xhtml}tr")
                ET.SubElement(row, "cell").text = first
                ET.SubElement(row, "cell").text = second
        self.assertEqual([len(t) for t in ni_tables(tree)], [11, 10])
        tree[0][1][0].text = "Section 99"
        with self.assertRaisesRegex(ValueError, "Column 1"):
            ni_tables(tree)

    def test_ni_remainder_cannot_be_substituted_for_earlier_limited_power(self):
        rows = [{"type": "coming into force", "target": "s. 1", "stages": [["2014-05-01", "qualified"]]}]
        with self.assertRaisesRegex(ValueError, "Effect type"):
            compare_stages(FIRST_NI, rows, ["2014-05-01"])

    def test_welsh_second_schedule_stage_is_held_for_review(self):
        dates = ["2015-12-16", "2015-12-16", "2016-04-01"]
        rows = [{"type": "coming into force", "target": target,
                 "stages": [[dates[0], "qualified"], [dates[2], "remainder"]]}
                for target in ["s. 139", "Sch. 3 para. 29"]]
        self.assertEqual(compare_stages(WELSH, rows, dates), "paragraph29SecondStageNeedsReview")
        rows[1]["stages"].pop()
        with self.assertRaisesRegex(ValueError, "Welsh Schedule"):
            compare_stages(WELSH, rows, dates)

    def test_tax_application_days_are_never_plain_appointments(self):
        for item in (FILM, PAYE):
            order = Order(item, None, None, None, "", date(2014, 1, 1), {})
            self.assertEqual(readings(order), [])
        with self.assertRaisesRegex(ValueError, "Target differs"):
            compare_stages(PAYE, [{"type": "coming into force", "target": "s. 18(1)",
                                  "stages": [["2015-04-06", "qualified"]]}], ["2015-04-06"])

    def test_later_bank_exception_must_remain_separate(self):
        order = Order(BANK, None, None, SimpleNamespace(paths=["section/40/7"]), "", date(2014, 7, 22), {})
        with self.assertRaisesRegex(ValueError, "40"):
            readings(order)

    def test_receipt_rebuilds_boundaries_and_retains_all_seven(self):
        sources = json.loads((OUTPUT / "sources.json").read_bytes())
        orders = json.loads((OUTPUT / "orders.json").read_bytes())
        self.assertEqual(sources["orders_sha256"], digest(OUTPUT / "orders.json"))
        self.assertEqual(sources["capture_sha256"], digest(OUTPUT / "capture.json"))
        for proof in sources["proofs"]:
            self.assertEqual(proof["sha256"], digest(OUTPUT / proof["file"]))
        self.assertEqual({r["item"] for r in orders["orders"] if not r["supplemental"]}, SEVEN)
        code, count = proof_source(orders)
        self.assertEqual((OUTPUT / "Checked.lean").read_text(), code)
        self.assertEqual(count, sources["proofs"][0]["checks"])
        ni, = [r for r in orders["orders"] if r["item"] == NI]
        self.assertTrue(all(a["remainder"] for a in ni["appointments"]))
        self.assertNotIn("section/20", [p for a in ni["appointments"] for p in a["included"]])
