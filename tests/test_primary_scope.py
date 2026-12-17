import unittest
from datetime import date
from hashlib import sha256
from xml.etree import ElementTree

import duckdb

from audit.primary_scope import (
    Assent, LexDate, XMLDate, evidence_from_xml, load_inventory, printed_date, reconcile,
    scope_evidence,
)
from audit.sources import Capture, TNA


AS_OF = date(2026, 12, 11)


class PrimaryScopeTests(unittest.TestCase):
    def test_plausible_modern_year_can_survive_an_exact_date_conflict(self):
        assent = Assent(basis="official_conflict")
        self.assertEqual(scope_evidence("ukpga/1969/24", assent, True, set(), AS_OF),
                         (True, "1969", "identifier_year"))
        self.assertEqual(assent.value, "-")

    def test_premodern_westminster_calendar_alias_is_not_identity_evidence(self):
        assent = Assent("1955-05-06", "lex_metadata")
        self.assertEqual(scope_evidence("ukpga/1955/19", assent, False, set(), AS_OF),
                         (False, "-", "identity_unresolved"))
        self.assertEqual(scope_evidence("ukpga/Eliz2/3-4/19", assent, False, set(), AS_OF),
                         (True, "1955-05-06", "assent_date"))

    def test_conflicting_raw_identity_cannot_borrow_a_calendar_year(self):
        self.assertEqual(scope_evidence("ukpga/1999/3", Assent(), False, {"series_disagrees"}, AS_OF),
                         (False, "-", "identity_unresolved"))
        self.assertEqual(scope_evidence("ukpga/1999/3", Assent(), True, {"series_disagrees"}, AS_OF),
                         (True, "1999", "identifier_year"))

    def test_future_identifier_does_not_supply_year_evidence(self):
        self.assertEqual(scope_evidence("ukpga/2027/1", Assent(), False, set(), AS_OF),
                         (True, "-", "assent_date_missing"))

    def test_conflicting_official_dates_leave_a_gap(self):
        primary = XMLDate("example", "0" * 64, ("0196-05-16",), ("1969-05-16",))
        value = reconcile("ukpga/1969/24", [LexDate("0196-05-16", 1969, "llm_ocr")], [primary], AS_OF)
        self.assertEqual(value.value, "-")
        self.assertEqual(value.basis, "official_conflict")
        self.assertIn("official_dates_disagree", value.issues)
        self.assertIn("implausible_official_date", value.issues)

    def test_concordant_official_date_outweighs_bulk_discrepancy(self):
        primary = XMLDate("example", "0" * 64, ("2010-06-03",), ("2010-06-03",))
        value = reconcile("asp/2010/10", [LexDate("2010-06-04", 2010, "llm_ocr")], [primary], AS_OF)
        self.assertEqual(value.value, "2010-06-03")
        self.assertEqual(value.basis, "official_metadata_and_preliminaries")
        self.assertEqual(value.issues, ("official_and_lex_dates_differ",))

    def test_two_bulk_dates_are_preserved_as_a_conflict(self):
        value = reconcile(
            "ukpga/Geo5/17-18/32",
            [LexDate("1909-10-20", 1927, "llm_ocr"), LexDate("1927-12-22", 1927, "xml")],
            [], AS_OF,
        )
        self.assertEqual(value.value, "-")
        self.assertEqual(value.basis, "lex_conflict")
        self.assertIn("lex_dates_disagree", value.issues)

    def test_month_name_and_validity_in_the_printed_date(self):
        self.assertEqual(printed_date("[30th February 2020] [29th February 2020]"), ("2020-02-29",))

    def test_scottish_passing_and_assent_are_distinct(self):
        value = ("The Bill for this Act of the Scottish Parliament was passed by the Parliament "
                 "on 20th May 2020 and received Royal Assent on 26th May 2020")
        self.assertEqual(printed_date(value), ("2020-05-26",))
        self.assertEqual(printed_date("The Bill was passed by the Parliament on 20th May 2020"), ())

    def test_read_primary_preliminaries_and_ignore_quoted_acts(self):
        root = ElementTree.fromstring("""
            <Legislation xmlns="http://www.legislation.gov.uk/namespaces/legislation"
                xmlns:m="http://www.legislation.gov.uk/namespaces/metadata"
                IdURI="http://www.legislation.gov.uk/id/ukcm/2020/2">
              <m:Metadata><m:PrimaryMetadata><m:EnactmentDate Date="2020-07-22"/></m:PrimaryMetadata></m:Metadata>
              <Primary><PrimaryPrelims>
                <DateOfEnactment>[22nd July 2020]</DateOfEnactment>
                <LongTitle>A Measure passed by the General Synod of the Church of England.</LongTitle>
              </PrimaryPrelims><Body><BlockAmendment><Primary><PrimaryPrelims>
                <DateOfEnactment>[5th May 1986]</DateOfEnactment>
              </PrimaryPrelims></Primary></BlockAmendment></Body></Primary>
            </Legislation>""")
        url = TNA + "/ukcm/2020/2/enacted/data.xml"
        capture = Capture(url, sha256(ElementTree.tostring(root)).hexdigest(), root)

        class Sources:
            def read(self, requested):
                if requested != url:
                    raise ValueError(requested)
                return capture

        candidates, _ = evidence_from_xml(Sources(), {url: capture.digest}, AS_OF)
        self.assertEqual(candidates["ukcm/2020/2"][0].printed_dates, ("2020-07-22",))
        self.assertEqual(candidates["ukcm/2020/2"][0].church_maker, "general_synod")

    def test_inventory_preserves_unlinked_rows_and_ignores_publication_dates(self):
        with duckdb.connect() as conn:
            conn.execute("""
                create table catalogue (act varchar, title varchar, enacted date);
                insert into catalogue values ('ukpga/2002/6', 'Pinned mirror', '2002-03-01');
                create table inventory (act varchar, path varchar);
                insert into inventory values ('asp/2005/1', 'asp/2005/1/section/1');
                create table legislation (id varchar, uri varchar, type varchar, enactment_date varchar,
                                          year bigint, provenance_source varchar, title varchar);
                insert into legislation values
                  ('https://www.legislation.gov.uk/id/ukpga/2000/1',
                   'https://www.legislation.gov.uk/ukpga/2000/1/enacted',
                   'ukpga', '2000-01-01', 2000, 'xml', 'Enacted Act'),
                  ('https://www.legislation.gov.uk/id/ukpga/2000/2',
                   'https://www.legislation.gov.uk/id/ukpga/2000/2',
                   'ukla', '2000-02-01', 2000, 'llm_ocr', 'Uncertain identity');
            """)
            catalogue, lex, identity, unlinked = load_inventory(conn)
        self.assertEqual(len(catalogue), 3)
        self.assertEqual(lex["ukpga/2000/1"][0].value, "2000-01-01")
        self.assertNotIn("ukpga/2002/6", lex)
        self.assertEqual(catalogue["asp/2005/1"]["indexed_divisions"], 1)
        self.assertEqual(unlinked[0]["reason"], "series_disagrees")
        self.assertEqual(identity["ukpga/2000/2"], {"series_disagrees"})


if __name__ == "__main__":
    unittest.main()
