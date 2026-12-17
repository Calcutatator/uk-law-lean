import unittest
from datetime import date
from xml.etree import ElementTree as ET

from audit.appointed_commencement import ProvisionIndex
from audit.commencement_catalogue import (
    APPOINTING_PREFIX,
    chapter_column,
    order_extent,
    read_appointments,
    schedule_column_citations,
)
from audit.recovered_appointments import Order, citation_and_qualifier
from audit.sources import Capture

DC_TITLE = "{http://purl.org/dc/elements/1.1/}title"


class AppointedCommencementTests(unittest.TestCase):
    def test_welsh_appointment_omits_subparagraph_b(self):
        # W.S.I. 2026/78 art. 2(i) refers to a range within s. 28(1),
        # followed by two entire subsections at the next level up.
        index = ProvisionIndex(("section/28", "section/28/1", "section/28/1/a",
                                "section/28/1/b", "section/28/1/c", "section/28/1/d",
                                "section/28/1/e", "section/28/1/f", "section/28/1/g",
                                "section/28/2", "section/28/3"), {})
        self.assertEqual(index.resolve("section 28(1)(a) and (c) to (g), (2) and (3)"),
                         ("section/28/1/a", "section/28/1/c", "section/28/1/d", "section/28/1/e",
                          "section/28/1/f", "section/28/1/g", "section/28/2", "section/28/3"))

    def test_parenthetical_qualification_cannot_disappear_as_a_heading(self):
        with self.assertRaisesRegex(ValueError, "qualification"):
            citation_and_qualifier("section 28(1) (except for paragraph (b));")

    def test_schedule_paragraph_shorthand_stays_in_the_schedule(self):
        # S.S.I. 2026/357, schedule Part 1, paragraph 32 of schedule 3.
        index = ProvisionIndex(("schedule/3/paragraph/32/1", "schedule/3/paragraph/32/2",
                                "schedule/3/paragraph/32/3/a/i", "schedule/3/paragraph/32/3/c",
                                "schedule/3/paragraph/32/4", "section/32/3/a/c"), {})
        self.assertEqual(index.resolve("Paragraph 32(1), (2), (3)(a)(i) & (c) and (4) of schedule 3"),
                         index.paths[:-1])

    def test_nested_subsections_keep_their_parent_and_qualifier(self):
        # S.I. 2026/3 reg. 2(9)(b) has a narrower purpose than reg. 2.
        index = ProvisionIndex(("section/18/2", "section/18/3", "section/18/4",
                                "section/18/10", "section/18/11", "section/19/2"), {})
        citation, scope = citation_and_qualifier(
            "subsections (2) to (4), (10) and (11), for the purposes of making regulations.",
            "section/18",
        )
        self.assertEqual(index.resolve(citation), index.paths[:-1])
        self.assertEqual(scope, "for the purposes of making regulations")

    def test_interleaved_headings_preserve_the_section_range(self):
        index = ProvisionIndex(("section/51", "section/52", "section/53", "section/54"), {})
        citation, owner = citation_and_qualifier(
            "Sections 51 (duty to monitor) to 53 (reviews relevant to quality of tertiary education) of the Act"
        )
        self.assertEqual(index.resolve(citation), index.paths[:3])
        self.assertEqual(owner, "of the Act")

    def test_confirmed_heading_can_contain_qualification_words(self):
        heading = "Regulations subject to affirmative resolution procedure"
        index = ProvisionIndex(("section/88",), {}, {"section/88": heading})
        self.assertEqual(citation_and_qualifier(f"Section 88 ({heading})", index=index), ("Section 88", ""))
        with self.assertRaisesRegex(ValueError, "qualification"):
            citation_and_qualifier("Section 88 (subject to approval)", index=index)

    def test_part_scope_includes_only_its_linked_schedules(self):
        index = ProvisionIndex(
            ("part/5", "section/90", "section/90/1", "section/149", "section/149/2", "section/149/3", "section/152",
             "schedule/7", "schedule/11", "schedule/12"),
            {"part/5": ("section/90", "section/149")},
            schedule_references={
                "schedule/7": "Section 90(1)",
                "schedule/11": "Section 149(2) and (3)",
                "schedule/12": "Section 152",
            },
        )
        self.assertEqual(index.part_scope("Part 5"), ("part/5", "section/90", "section/149", "schedule/7", "schedule/11"))

    def test_schedule_column_groups_keep_their_own_scope(self):
        index = ProvisionIndex(
            ("schedule/1", "schedule/1/part/3", "schedule/1/part/4", "schedule/1/paragraph/8",
             "schedule/1/paragraph/10", "schedule/1/paragraph/11", "schedule/1/paragraph/11/1", "schedule/1/paragraph/11/2"),
            {"schedule/1/part/3": ("schedule/1/paragraph/8",),
             "schedule/1/part/4": ("schedule/1/paragraph/10", "schedule/1/paragraph/11")},
        )
        self.assertEqual(schedule_column_citations("Schedule 1, Part 3 and Part 4 paragraphs 10, 11(1)", index),
                         ["part 3 of schedule 1", "paragraphs 10, 11(1) of schedule 1"])
        with self.assertRaisesRegex(ValueError, "outside Part 4"):
            schedule_column_citations("Schedule 1, Part 3 and Part 4 paragraphs 8, 11(1)", index)

    def test_dated_appointment_prefix_accepts_two_digits_and_ordinals(self):
        for day in ("26 February 2026", "31st October 2026", "1 April 2026"):
            with self.subTest(day=day):
                self.assertIsNotNone(APPOINTING_PREFIX.match(f"{day} is the day appointed"))

    def test_scotland_only_appointment_keeps_its_own_application(self):
        # S.I. 2022/1187 separates the Scottish fixed penalty rules from
        # licence surrender changes in England, Wales and Scotland.
        extent = ("These Regulations extend and apply to England and Wales and Scotland, "
                  "except Regulations 4(b) and 5, which apply to Scotland only.")
        words = {
            "regulation/3": (extent,),
            "regulation/4/a": ("sections 91 to 96, and Schedules 9 and 10;",),
            "regulation/4/b": ("section 97.",),
            "regulation/5": ("Section 54 of the RTOA comes into force on 30th November 2022.",),
        }
        self.assertEqual(order_extent(words, "regulation/4/a"), ("england", "wales", "scotland"))
        self.assertEqual(order_extent(words, "regulation/4/b"), ("scotland",))
        self.assertEqual(order_extent(words, "regulation/5/1"), ("scotland",))
        with self.assertRaisesRegex(ValueError, "narrower territorial clause"):
            order_extent(words, "regulation/4")

    def test_application_can_be_narrower_than_extent(self):
        words = {
            "regulation/1/2": ("These Regulations extend to England and Wales.",),
            "regulation/1/3": ("These Regulations apply in relation to premises in England only.",),
        }
        self.assertEqual(order_extent(words, "regulation/2"), ("england",))

    def test_listed_regulations_exclude_northern_ireland(self):
        # S.I. 2017/991 reg. 1(3) limits reg. 2(l) alongside other entries.
        words = {"regulation/1/3": ("Regulations 2(a), (d), (l), (t) and (v) do not extend to Northern Ireland.",)}
        for label in ("a", "d", "k", "l", "t", "v"):
            words[f"regulation/2/{label}"] = ("an appointment;",)
        self.assertEqual(order_extent(words, "regulation/2/l"), ("england", "wales", "scotland"))
        self.assertIsNone(order_extent(words, "regulation/2/k"))

    def test_a_territorial_clause_can_split_one_appointment_list(self):
        # S.I. 2018/78 reg. 1(3)(e) limits part of reg. 3(aa).
        order_xml = Capture("https://www.legislation.gov.uk/uksi/2018/78/made/data.xml", "test", ET.Element("Legislation"))
        ET.SubElement(order_xml.root, DC_TITLE).text = "The Criminal Finances Act 2017 (Commencement No. 4) Regulations 2018"
        index = ProvisionIndex(("schedule/1", "schedule/1/paragraph/6", "schedule/1/paragraph/14"), {})
        words = {
            "regulation/1/2": ("“the Act” means the Criminal Finances Act 2017.",),
            "regulation/1/3": ("The following provisions in these Regulations do not extend to Northern Ireland—",),
            "regulation/1/3/e": ("regulation 3(aa) so far as it relates to paragraph 14 of Schedule 1 to the Act.",),
            "regulation/3": ("The following provisions of the Act come into force on 31st January 2018—",),
            "regulation/3/aa": ("paragraphs 6 and 14 of Schedule 1;",),
        }
        order = Order("uksi/2018/78", order_xml, order_xml, index, "", date(2018, 1, 20), words)
        stages, unresolved = read_appointments(order, "Criminal Finances Act 2017")
        self.assertEqual(unresolved, [])
        self.assertEqual([(stage["included"], stage["territories"]) for stage in stages],
                         [(["schedule/1/paragraph/6"], None),
                          (["schedule/1/paragraph/14"], ("england", "wales", "scotland"))])
        self.assertIn("regulation/1/3/e", stages[1]["wording"])

    def test_a_named_territory_before_date_applies_to_the_schedule_members(self):
        order_xml = Capture("https://www.legislation.gov.uk/uksi/2021/724/made/data.xml", "test", ET.Element("Legislation"))
        ET.SubElement(order_xml.root, DC_TITLE).text = "The Criminal Finances Act 2017 (Commencement No. 5) Regulations 2021"
        index = ProvisionIndex(("schedule/1", "schedule/1/paragraph/14", "schedule/1/paragraph/24"), {})
        words = {
            "regulation/1/2": ("“the Act” means the Criminal Finances Act 2017.",),
            "regulation/3": ("The following provisions in Schedule 1 to the Act come into force in Northern Ireland "
                             "on 28th June 2021—",),
            "regulation/3/b": ("paragraphs 14 and 24.",),
        }
        order = Order("uksi/2021/724", order_xml, order_xml, index, "", date(2021, 6, 25), words)
        (stage,), unresolved = read_appointments(order, "Criminal Finances Act 2017")
        self.assertEqual(unresolved, [])
        self.assertEqual(stage["territories"], ("northernIreland",))
        self.assertEqual(stage["included"], ["schedule/1/paragraph/14", "schedule/1/paragraph/24"])
        self.assertEqual(stage["day"], "2021-06-28")

    def test_chapter_column_checks_the_section_range_and_preserves_its_exception(self):
        paths = ("section/38", "section/39", "section/40", "section/41")
        index = ProvisionIndex(paths, {}, chapters={"part/1/chapter/4": paths[:3]})
        self.assertEqual(chapter_column("Chapter 4 of Part 1 (sections 38 to 40)", index), ("sections 38 to 40", ""))
        self.assertEqual(chapter_column("Chapter 4 of Part 1 (sections 38 to 40) except section 39(2)", index),
                         ("sections 38 to 40", "except section 39(2)"))
        with self.assertRaisesRegex(ValueError, "stated section range differs"):
            chapter_column("Chapter 4 of Part 1 (sections 38 to 41)", index)


if __name__ == "__main__":
    unittest.main()
