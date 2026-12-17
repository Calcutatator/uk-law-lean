from datetime import date
from hashlib import sha256
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.published_inventory import TextFacts, catalogue_entries, identifier_kind, link_evidence, text_evidence
from audit.sources import ATOM, LEG, META, OPEN_SEARCH, Capture


def catalogue(*, count=2, second="asp/2026/2", year="2026", next_link="", second_title="Another Act"):
    raw = f'''<feed xmlns="http://www.w3.org/2005/Atom"
        xmlns:open="http://a9.com/-/spec/opensearch/1.1/"
        xmlns:leg="http://www.legislation.gov.uk/namespaces/legislation"
        xmlns:m="http://www.legislation.gov.uk/namespaces/metadata">
        <id>http://www.legislation.gov.uk/primary/2026/data.feed</id>
        <open:Query role="request" leg:type="primary" leg:year="{year}" />
        <open:startIndex>1</open:startIndex><leg:page>1</leg:page>
        <open:totalResults>{count}</open:totalResults>
        <leg:facets><leg:facetTypes>
          <leg:facetType type="UnitedKingdomPublicGeneralAct" value="1" href="https://www.legislation.gov.uk/ukpga/2026/data.feed" />
          <leg:facetType type="ScottishAct" value="1" href="https://www.legislation.gov.uk/asp/2026/data.feed" />
        </leg:facetTypes></leg:facets>
        <entry><id>http://www.legislation.gov.uk/id/ukpga/2026/1</id><title>Example Act</title>
          <m:DocumentMainType Value="UnitedKingdomPublicGeneralAct" /><m:Year Value="2026" /><m:Number Value="1" />
          <m:CreationDate Date="2026-03-03" />
        </entry>
        <entry><id>http://www.legislation.gov.uk/id/{second}</id><title>{second_title}</title>
          <m:DocumentMainType Value="ScottishAct" /><m:Year Value="2026" /><m:Number Value="2" />
        </entry>
        {next_link}
    </feed>'''.encode()
    return Capture("https://www.legislation.gov.uk/primary/2026/data.feed?results-count=200",
                   sha256(raw).hexdigest(), ET.fromstring(raw))


class PublishedInventoryTests(TestCase):
    def test_only_complete_annual_return_establishes_membership(self):
        source = catalogue()
        records = catalogue_entries([source], "primary", 2026, date(2026, 12, 11))
        self.assertEqual(list(records), ["asp/2026/2", "ukpga/2026/1"])
        self.assertEqual(records["ukpga/2026/1"].date, "2026-03-03")
        self.assertEqual(records["asp/2026/2"].date, "")
        with self.assertRaisesRegex(ValueError, "advertised count|facet count"):
            catalogue_entries([catalogue(count=3)], "primary", 2026, date(2026, 12, 11))
        with self.assertRaisesRegex(ValueError, "query"):
            catalogue_entries([catalogue(year="2025")], "primary", 2026, date(2026, 12, 11))

    def test_partial_pages_and_duplicate_registrations_do_not_create_a_count(self):
        next_link = '<link rel="next" href="http://www.legislation.gov.uk/primary/2026/data.feed?page=2" />'
        with self.assertRaisesRegex(ValueError, "page chain"):
            catalogue_entries([catalogue(next_link=next_link)], "primary", 2026, date(2026, 12, 11))
        with self.assertRaisesRegex(ValueError, "Duplicate registration"):
            catalogue_entries([catalogue(second="ukpga/2026/1")], "primary", 2026, date(2026, 12, 11))

    def test_bilingual_titles_preserve_both_strings_under_one_id(self):
        title = '<div xmlns="http://www.w3.org/1999/xhtml"><span xml:lang="en">An Act</span> / <span xml:lang="cy">Deddf</span></div>'
        records = catalogue_entries([catalogue(second_title=title)], "primary", 2026, date(2026, 12, 11))
        self.assertEqual(records["asp/2026/2"].title, "An Act / Deddf")
        self.assertEqual(len(records), 2)

    def test_secondary_range_preserves_a_missing_display_title(self):
        source = catalogue(count=1)
        request = source.root.find(f"{OPEN_SEARCH}Query[@role='request']")
        request.attrib.pop(LEG + "year")
        request.attrib.update({LEG + "type": "secondary", LEG + "start-year": "2005", LEG + "end-year": "2009"})
        first, second = source.root.findall(ATOM + "entry")
        source.root.remove(second)
        facets = source.root.find(f"{LEG}facets/{LEG}facetTypes")
        facets.remove(facets[1])
        facets[0].attrib.update(type="NorthernIrelandStatutoryRule", href="https://www.legislation.gov.uk/nisr")
        identifier = "http://www.legislation.gov.uk/id/nisr/2007/245"
        first.find(ATOM + "id").text = identifier
        first.find(ATOM + "title").text = None
        first.find(META + "Year").set("Value", "2007")
        first.find(META + "Number").set("Value", "245")
        first.find(META + "DocumentMainType").set("Value", "NorthernIrelandStatutoryRule")
        first.remove(first.find(META + "CreationDate"))
        ET.SubElement(first, ATOM + "link", rel="self", href=identifier)
        records = catalogue_entries([source], "secondary", (2005, 2009), date(2026, 12, 11))
        self.assertEqual(list(records), ["nisr/2007/245"])
        self.assertEqual(records["nisr/2007/245"].title, "")

    def test_registered_item_can_have_no_text_or_only_a_fragment(self):
        self.assertEqual(text_evidence(TextFacts()), "no_captured_text")
        self.assertEqual(text_evidence(TextFacts(fragment=True)), "official_fragment_only")
        self.assertEqual(text_evidence(TextFacts(screened_provision=True, fragment=True)), "screened_provision_rows")
        self.assertEqual(text_evidence(TextFacts(dated_revised=True, screened_item=True)), "dated_revised_clml")

    def test_isbn_only_catalogue_entry_is_distinct_from_a_chapter_number(self):
        self.assertEqual(identifier_kind("9780348283952", "", "9780348283952"), "isbn_registration")
        self.assertEqual(identifier_kind("2", "2", ""), "numbered_registration")
        with self.assertRaisesRegex(ValueError, "number disagree"):
            identifier_kind("9780348283953", "", "9780348283953")

    def test_historical_catalogue_preserves_regnal_identity_and_distinguishes_edition_links(self):
        source = catalogue(count=1)
        request = source.root.find(f"{OPEN_SEARCH}Query[@role='request']")
        request.attrib.pop(LEG + "year")
        request.attrib.update({LEG + "start-year": "1200", LEG + "end-year": "1962"})
        first, second = source.root.findall(ATOM + "entry")
        source.root.remove(second)
        facets = source.root.find(f"{LEG}facets/{LEG}facetTypes")
        facets.remove(facets[1])

        regnal_path = "ukpga/Eliz2/11-12/1"
        first.find(ATOM + "id").text = f"http://www.legislation.gov.uk/id/{regnal_path}"
        first.find(META + "Year").set("Value", "1962")
        first.remove(first.find(META + "CreationDate"))
        ET.SubElement(first, ATOM + "link", rel="self", href=f"http://www.legislation.gov.uk/id/{regnal_path}")
        old_edition = f"https://www.legislation.gov.uk/{regnal_path}/1995-03-31/data.xml"
        original_print = f"https://www.legislation.gov.uk/{regnal_path}/pdfs/ukpga_19620001_en.pdf"
        unverified = "https://www.legislation.gov.uk/ukpga/1962/1/2001-01-01/data.xml"
        for url, kind in ((old_edition, "application/xml"), (original_print, "application/pdf"), (unverified, "application/xml")):
            ET.SubElement(first, ATOM + "link", rel="alternate", href=url, type=kind)

        historical = catalogue_entries([source], "primary", (1200, 1962), date(2026, 12, 11))[regnal_path]
        self.assertEqual(historical.identifier_kind, "regnal_registration")
        self.assertEqual(historical.year, 1962)
        self.assertEqual(historical.publication_links.dated_clml, (old_edition,))
        self.assertEqual(historical.publication_links.original_prints, (original_print,))
        self.assertEqual(historical.publication_links.unmatched, (unverified,))
        self.assertEqual(link_evidence(historical.publication_links), "dated_clml_link")
        with self.assertRaisesRegex(ValueError, "query"):
            catalogue_entries([source], "primary", (1200, 1961), date(2026, 12, 11))
