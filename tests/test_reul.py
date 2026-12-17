from unittest import TestCase

from audit.reul import eu_title_identifier, parse_extent, resolve_citation
from audit.reul_audit import sunset_rows


class ReulSourceTests(TestCase):
    def test_scope_keeps_selected_children_and_ranges(self):
        source = "Regulations 3 to 5, 6(1)(b), (2) and (3), 7, 8, 12 to 19 and 22 to 25 and the Schedule"
        result = parse_extent(source)
        self.assertIn(["regulation", "3"], result)
        self.assertIn(["regulation", "6", "1", "b"], result)
        self.assertIn(["regulation", "6", "2"], result)
        self.assertIn(["regulation", "6", "3"], result)
        self.assertIn(["regulation", "25"], result)
        self.assertIn(["schedule"], result)
        self.assertNotIn(["regulation", "6"], result)
        self.assertNotIn(["regulation", "11"], result)
        self.assertNotIn(["regulation", "20"], result)

    def test_schedule_paragraph_numbers_keep_their_ancestor(self):
        self.assertEqual(parse_extent("In Schedule 7, paragraphs 2(5), 9, 16(5)(a) and 24"),
                         [["schedule", "7", "paragraph", "2", "5"], ["schedule", "7", "paragraph", "9"],
                          ["schedule", "7", "paragraph", "16", "5", "a"], ["schedule", "7", "paragraph", "24"]])

    def test_whole_and_unsupported_wording_are_distinct(self):
        self.assertEqual(parse_extent("The whole Regulations."), [])
        self.assertIsNone(parse_extent("Regulation 3 in so far as it concerns England"))
        self.assertIsNone(parse_extent("Articles 16 to 12"))

    def test_annex_and_part(self):
        self.assertEqual(parse_extent("Annex VIII"), [["annex","VIII"]])
        self.assertEqual(parse_extent("Part 4"), [["part","4"]])

    def test_eu_identity_uses_own_citation_before_related_sources(self):
        title = "Commission Implementing Decision (EU) 2018/222 of 12 February 2018 amending Decision 2009/384/EC"
        refs = ["http://www.legislation.gov.uk/european/decision/2009/0384",
                "http://www.legislation.gov.uk/european/decision/2018/0222"]
        self.assertEqual(resolve_citation(title, refs, True), ("eudn/2018/222", "linkedPrintedIdentifier"))

    def test_old_eu_regulation_number_and_decision_year_have_different_order(self):
        self.assertEqual(eu_title_identifier("Commission Regulation (EC) No 302/2006 of 20 February 2006"),
                         "eur/2006/302")
        self.assertEqual(eu_title_identifier("Commission Decision of 19 July 2002 on notification (2002/702/EC)"),
                         "eudn/2002/702")

    def test_a_link_to_another_act_does_not_establish_identity(self):
        title = "Commission Decision of 2 July 2001 concerning a notification under Decision 1999/360/EC"
        refs = ["http://www.legislation.gov.uk/european/decision/1999/0360"]
        self.assertEqual(resolve_citation(title, refs, True), (None, "unresolvedIdentifier"))

    def test_explicit_uk_si_must_match_the_printed_heading(self):
        title = "National Emission Ceilings Regulations 2018 (S.I. 2018/129)"
        refs = ["http://www.legislation.gov.uk/id/uksi/2018/129"]
        self.assertEqual(resolve_citation(title, refs, False), ("uksi/2018/129", "linkedPrintedIdentifier"))

    def test_part_three_exception_is_geographically_limited(self):
        rows = [{"item": "eur/2014/1144", "scope": []}, {"item": None, "scope": []}]
        exceptions = [{"item": "eur/2014/1144", "part": "uksi/2023/1143/schedule/1/part/3"}]
        matched, unidentified = sunset_rows(rows, exceptions)
        self.assertEqual(matched["section_1"], {"before": "beforeSunset", "GB": "revoked", "NI": "disapplied"})
        self.assertEqual(unidentified["section_1"]["NI"], "needsScopeEvidence")

    def test_duplicate_or_unmatched_exceptions_stop_the_audit(self):
        rows = [{"item": "eur/2014/1144", "scope": []}]
        exceptions = [{"item": "eur/2022/37", "part": "uksi/2023/1143/schedule/1/part/3"}]
        with self.assertRaises(ValueError):
            list(sunset_rows(rows, exceptions))
