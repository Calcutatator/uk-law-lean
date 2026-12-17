from datetime import date
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.ni_revocation_tables import column_row
from audit.qualified_removals import preserve_application
from audit.removal_evidence import assessment
from audit.removal_scopes import XHTML, exact_start, table_authority
from audit.secondary_removal_authorities import (
    catalogue_title,
    date_agreement,
    direct_revocation,
    duration_expiry,
    mark_evidence,
    original_expiry,
    revocation_boundary,
)
from audit.secondary_removal_prints import (
    clock_time,
    parse_first_page,
    printed_citation,
)
from audit.sources import LEG


class SecondaryRemovalAuthoritiesTests(TestCase):
    def test_scoped_start_requires_target_and_preserves_exceptions(self):
        words = {"regulation/1/2": ("Subject to paragraph (3), these Regulations come into force on 7 April 2025.",),
                 "regulation/1/3": ("Regulation 34 comes into force on 6 May 2025.",)}
        self.assertEqual(exact_start(words, "regulation/34/a", None, "")["day"], "2025-05-06")
        self.assertEqual(exact_start(words, "regulation/35", None, "")["excludes"], [34])
        del words["regulation/1/3"]
        self.assertIsNone(exact_start(words, "regulation/35", None, ""))
        words = {"regulation/1/2": ("Regulations 2 and 4 come into force on 4 April 2025.",)}
        self.assertIsNone(exact_start(words, "regulation/42", None, ""))
        self.assertIsNone(exact_start(words, "article/4", None, ""))
        self.assertEqual(exact_start(words, "regulation/4/a", None, "")["includes"], [2, 4])

    def test_welsh_table_requires_one_matching_row_with_full_extent_and_governing_clause(self):
        clause = "The Regulations set out in the table of revocations in Schedule 1 are revoked to the extent set out in that Schedule."
        words = {"regulation/2": (clause,)}
        root = ET.Element("body")
        schedule = ET.SubElement(root, LEG + "Schedule", id="schedule-1")
        row = ET.SubElement(schedule, XHTML + "tr")
        ET.SubElement(row, XHTML + "td").text = "The Example Regulations 2026"
        citation = ET.SubElement(ET.SubElement(row, XHTML + "td"), LEG + "Citation",
                                 URI="https://www.legislation.gov.uk/id/wsi/2026/66")
        citation.text = "W.S.I. 2026/66"
        extent = ET.SubElement(row, XHTML + "td")
        args = ("schedule/1", "wsi/2026/66", catalogue_title("The Example Regulations 2026"))
        extent.text = "Regulation 17"
        self.assertIsNone(table_authority(root, words, *args))
        extent.text = "Fully"
        self.assertIsNone(table_authority(root, {}, *args))
        self.assertEqual(table_authority(root, words, *args)["governing_clause"], "regulation/2")
        schedule.append(row)
        self.assertIsNone(table_authority(root, words, *args))

    def test_footer_letters_can_repeat_in_body_but_two_citations_are_ambiguous(self):
        page = "(b) the first Regulations are revoked.\n(b) S.I. 2025/885."
        self.assertEqual(printed_citation(page, "b")["item"], "uksi/2025/885")
        self.assertIsNone(printed_citation(page + "\n(b) S.I. 2025/886.", "b"))

    def test_no_time_inferred_from_an_incompatible_hour_and_meridiem(self):
        with self.assertRaises(ValueError):
            clock_time("15.48 p.m.")
        self.assertEqual(clock_time("12.00 a.m.")["seconds"], 0)
        self.assertEqual(clock_time("12.00 p.m.")["seconds"], 43200)

    def test_partial_or_mistitled_ni_rows_do_not_borrow_the_next_rows_title(self):
        title = "The Example Order 2025"
        number = "nisr/2025/123"
        row = title + "   S.R. 2025 No. 123   "
        self.assertFalse(column_row(row + "Article 3", number, "nisr/2025/116"))
        self.assertFalse(column_row(row + "The whole Order", "nisr/2025/124", "nisr/2025/116"))
        self.assertEqual(column_row(row + "The whole Order", number, "nisr/2025/116")[0][0], title)

    def test_an_agreeing_day_does_not_establish_a_conflicted_or_qualified_removal(self):
        bound = {"day": "2025-03-28", "boundary": "onDay"}
        common = {"authority": "uksi/2025/806", "subject": "uksi/2025/799", "recorded_savings": [],
                  "source_boundary": bound, "source_authority": {"clause": "regulation/2"}}
        rows = [dict(common, identity_review={"issue": "feed_matches_footnote_but_not_operative_title"}),
                dict(common, source_authority={"qualification": "person_specific"}),
                dict(common, recorded_savings=[{"ref": "regulation/4"}]),
                dict(common, source_authority={"clause": "regulation/2"})]
        preserve_application(rows[-1], {"regulation/1/2": ("These Regulations apply in relation to Wales.",)})
        mark_evidence(rows)
        self.assertEqual([r["evidence_class"] for r in rows], ["differentSubject", "personSpecific", "qualified", "qualified"])
        self.assertTrue(all(assessment(r) == "unverified" for r in rows))
        self.assertEqual(date_agreement(bound, bound["day"]), "sameNamedDay")
        self.assertEqual(date_agreement(None, bound["day"]), "evidenceNeeded")
        self.assertEqual(date_agreement(bound, ""), "evidenceNeeded")

    def test_listed_rule_matches_only_its_number(self):
        title = "The Example (Amendment) Regulations (Northern Ireland) 2025"
        path = "regulation/46/f"
        words = {
            "regulation/46": ("The following are revoked—",),
            path: (f"{title} (SR 2025/195).",),
        }
        key = catalogue_title(title + " (revoked)")
        self.assertEqual(direct_revocation(words, path, "nisr/2025/195", key)["operative_intro"], "regulation/46")
        self.assertIsNone(direct_revocation(words, path, "nisr/2025/196", key))

    def test_schedule_revocation_date_comes_from_its_operative_clause(self):
        title = "The Example Regulations 2024"
        path = "schedule/17/paragraph/2/h"
        words = {
            "regulation/1": ("These Regulations come into force on 1 January 2025.",),
            "regulation/139/2": ("The instruments listed in paragraph 2 of Schedule 17 are revoked on 1 January 2026.",),
            "schedule/17/paragraph/2": ("The following instruments are revoked—",),
            path: (f"{title};",),
        }
        authority = direct_revocation(words, path, "uksi/2024/11", catalogue_title(title))
        boundary = revocation_boundary(words, date(2024, 12, 11), authority)
        self.assertEqual(boundary["clause"], "regulation/139/2")
        self.assertEqual(boundary["day"], "2026-01-01")
        self.assertEqual(date_agreement(boundary, "2025-01-01"), "differentDay")

    def test_combined_start_and_expiry_preserves_end_of_day(self):
        words = {"regulation/1": (
            "These Regulations come into force on 1 January 2025 and remain in force until the end of 31 March 2025.",
        )}
        boundary = original_expiry(words, "regulation/1")
        self.assertEqual(boundary["boundary"], "endsDay")
        self.assertEqual(date_agreement(boundary, "2025-04-01"), "recordIsFirstDayAfterExpiry")

    def test_exact_printed_revocation_retains_making_time(self):
        printed = """2026 No. 40
Made - - - - at 3.55 p.m. on 3rd August 2026
Citation and commencement
1. These Regulations may be cited as the Test Revocation Regulations 2026 and they come into
force with immediate effect.
Revocation
2. The Test Regulations 2026(a) are revoked.
Signed by authority of the Secretary of State
(a) S.I. 2026/39.
"""
        authority, boundary = parse_first_page(printed, "regulation/2", "uksi/2026/40", "uksi/2026/39",
                                               catalogue_title("The Test Revocation Regulations 2026"),
                                               catalogue_title("The Test Regulations 2026"))
        self.assertEqual(authority["clause"], "regulation/2")
        self.assertEqual(boundary["day"], "2026-08-03")
        self.assertEqual(boundary["clock"]["seconds"], 57300)
        self.assertEqual(parse_first_page(printed, "regulation/2", "uksi/2026/40", "uksi/2026/33",
                                         catalogue_title("The Test Revocation Regulations 2026"),
                                         catalogue_title("The Test Regulations 2026")), (None, None))

    def test_a_print_expiry_cannot_supply_a_different_instruments_end_date(self):
        printed = """2026 No. 12
Citation, commencement and cessation
1. This Order may be cited as the Test Road Order 2026, comes into force on 26 November 2026
and ceases to have effect on 11 December 2026.
2. No person may use the road in the schedule.
"""
        title = catalogue_title("The Test Road Order 2026")
        authority, boundary = parse_first_page(printed, "article/1", "ssi/2026/12", "ssi/2026/12", title, title)
        self.assertEqual(authority["written_start_day"], "2026-11-26")
        self.assertEqual(boundary["day"], "2026-12-11")
        self.assertEqual(parse_first_page(printed, "article/1", "ssi/2026/12", "ssi/2026/13", title, title), (None, None))

    def test_expiry_with_an_omitted_conjunction_preserves_the_printed_date(self):
        printed = """2026 No. 12
Citation, commencement and cessation
1. This Order may be cited as the Test Road Order 2026 comes into force on 11 February 2026
and ceases to have effect on 28 February 2026.
2. No person may use the road in the schedule.
"""
        title = catalogue_title("The Test Road Order 2026")
        authority, boundary = parse_first_page(printed, "article/1", "ssi/2026/12", "ssi/2026/12", title, title)
        self.assertEqual(authority["shape"], "self_expiry_missing_conjunction")
        self.assertIn("2026 comes into force", authority["wording"])
        self.assertEqual(boundary["day"], "2026-02-28")
        self.assertEqual(date_agreement(boundary, "2026-07-01"), "differentDay")
        other_title = catalogue_title("The Other Road Order 2026")
        self.assertEqual(parse_first_page(printed, "article/1", "ssi/2026/12", "ssi/2026/12", other_title, other_title),
                         (None, None))

    def test_calendar_period_from_leap_day_includes_last_day_without_an_anniversary(self):
        words = {"article/2": ("This Order has effect for a period of 10 years beginning with the day after the date on which it is made.",)}
        _, expiry = duration_expiry(words, "article/2", date(2024, 2, 28))
        self.assertEqual(expiry["term"]["first_day"], "2024-02-29")
        self.assertEqual(expiry["day"], "2034-02-28")
        self.assertEqual(date_agreement(expiry, "2034-03-01"), "recordIsFirstDayAfterExpiry")
