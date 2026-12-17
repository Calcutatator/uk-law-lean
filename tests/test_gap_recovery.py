from unittest import TestCase

from audit.gap_recovery import print_identity, printed_copies
from audit.recovered_dates import printed_opening


class GapRecoveryTests(TestCase):
    def test_pdf_receipt_keeps_the_official_print_identity(self):
        act = "uksi/2026/91"
        path = f"/{act}/pdfs/uksi_20260091_en.pdf"
        entry = {"main": True, "language": "English",
                 "url": "https://files.openlegislation.uk" + path,
                 "source_url": "https://www.legislation.gov.uk" + path}
        self.assertEqual(printed_copies(act, [entry]), [entry])
        mismatched = {**entry, "source_url": entry["source_url"].replace("/91/", "/116/")}
        with self.assertRaisesRegex(ValueError, "print identity"):
            printed_copies(act, [mismatched])

    def test_text_identifies_the_number_on_the_cover(self):
        title = "The On-Street Parking (Amendment) Order (Northern Ireland) 2026"
        page = ("STATUTORY RULES OF NORTHERN IRELAND\n\n2026 No. 18\n\nROAD TRAFFIC\n"
                "The On-Street Parking (Amendment) Order (Northern Ireland)\n2026\nMade 18th February 2026")
        self.assertEqual(print_identity("nisr/2026/18", title, page), "title_and_number_match")
        self.assertEqual(print_identity("nisr/2026/25", title, page), "unverified")

    def test_commencement_is_read_from_the_numbered_text(self):
        text = ("2026 No. 18\nMade - - - 18th February 2026\nComing into operation 10th March 2026\n\n"
                "Citation and commencement\n  1. This Order may be cited as the Example Order 2026\n"
                "and shall come into operation on 11th March 2026.\n\n"
                "  2. An operative rule.\n\nEXPLANATORY NOTE\nThis Order comes into operation on 12th March 2026.")
        result = printed_opening(text, "The Example Order 2026")
        self.assertEqual([(clause.day, clause.kind) for _, clause in result], [("2026-03-11", "namedDay")])
