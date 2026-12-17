import json
from datetime import date
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.bulk_inputs import digest
from audit.social_housing_2013 import (
    ACT,
    ENGLISH,
    LEG,
    META,
    MODEL,
    OUTPUT,
    PINS,
    PRIMARY,
    WELSH,
    appointments_text,
    limits,
    making_day,
    proof_source,
    subjects,
)
from audit.sources import xml_url


class SocialHousing2013(TestCase):
    def setUp(self):
        self.receipt = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_orders_require_the_corresponding_maker_power_and_territory(self):
        england, wales = self.receipt["orders"]
        self.assertEqual((england["instrument"], wales["instrument"]), (ENGLISH, WELSH))
        self.assertEqual([r["appointed"] for r in (england, wales)], ["2013-10-15", "2013-11-05"])
        for row, other in [(england, wales), (wales, england)]:
            maker, article = row["enabling_words"], row["article/2"]
            self.assertEqual(appointments_text(row["instrument"], maker, article), row["area"])
            for altered, text in [(other["enabling_words"], article), (maker, other["article/2"]),
                                  (maker.replace("12(3)", "12(5)"), article),
                                  (maker, article.replace("(apart from section 12) ", "")),
                                  (maker, article.replace("day after", "day before")),
                                  (maker, article.replace("comes into force", "comes into force for some purposes"))]:
                with self.subTest(altered=altered, text=text), self.assertRaises(ValueError):
                    appointments_text(row["instrument"], altered, text)

    def test_made_day_requires_consistent_print_metadata_and_signature(self):
        root = ET.Element(LEG + "Legislation")
        made = ET.SubElement(root, META + "Made", Date="2013-11-04")
        printed = ET.SubElement(root, LEG + "MadeDate")
        printed.text = "Made 4 November 2013"
        signed = ET.SubElement(root, LEG + "DateSigned", Date="2013-11-04")
        signed.text = "4 November 2013"
        self.assertEqual(making_day(root), date(2013, 11, 4))
        for node in (signed, printed):
            old = node.text
            node.text = "5 November 2013"
            with self.assertRaises(ValueError):
                making_day(root)
            node.text = old
        made.set("Date", "2013-11-05")
        with self.assertRaises(ValueError):
            making_day(root)

    def test_appointed_set_excludes_section_12_and_text_inserted_into_other_acts(self):
        root = ET.Element(LEG + "Legislation")
        schedule = ET.Element(LEG + "Schedule", id="schedule")
        for parent, path, size in [(root, "section", 12), (schedule, "schedule/paragraph", 31)]:
            for n in range(1, size + 1):
                node = ET.SubElement(parent, LEG + "P1", id=f"{path.replace('/', '-')}-{n}",
                                     IdURI=f"http://www.legislation.gov.uk/id/{ACT}/{path}/{n}")
                ET.SubElement(node, LEG + "Pnumber").text = str(n)
        root.append(schedule)
        ET.SubElement(ET.SubElement(schedule, LEG + "BlockAmendment"), LEG + "P1", id="section-15A")
        roots = subjects(root)
        self.assertEqual(roots, self.receipt["appointed_subjects"])
        self.assertNotIn("section/12", roots)
        self.assertEqual(len(roots), 42)
        last = schedule.find(f"{LEG}P1[@id='schedule-paragraph-31']")
        last.set("IdURI", "http://www.legislation.gov.uk/id/ukpga/2013/4/schedule/paragraph/31")
        with self.assertRaises(ValueError):
            subjects(root)
        schedule.remove(last)
        with self.assertRaises(ValueError):
            subjects(root)

    def test_time_limits_depend_on_the_exact_start_wording(self):
        clauses = self.receipt["act"]
        self.assertEqual(limits(clauses), {"knowledge_months": 6, "outer_years": 3})
        for label, old, new in [("section/3/1", "6 months", "7 months"),
                                ("section/3/1", "beginning with", "after"),
                                ("section/3/2", "more than", "at or after")]:
            with self.subTest(label=label, new=new), self.assertRaises(ValueError):
                limits({**clauses, label: clauses[label].replace(old, new)})

    def test_checked_proof_and_receipts(self):
        original = json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"]
        expected = {original["url"]: original["sha256"]}
        for item, pin in PINS.items():
            expected[xml_url(item, "made" if item in (ENGLISH, WELSH) else "enacted")] = pin
        self.assertEqual(self.receipt["sources"], expected)
        self.assertEqual(self.receipt["assent"], "2013-01-31")
        self.assertEqual(self.receipt["model_sha256"], digest(MODEL))
        self.assertEqual(self.receipt["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(proof_source(self.receipt), (OUTPUT / "Checked.lean").read_text())
