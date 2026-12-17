from unittest import TestCase
from unittest.mock import Mock
from xml.etree import ElementTree as ET

from audit.societies_2014 import ACT, OLD_TITLE, PRINT_URL, TITLE, correction_check, reference, repeal_table
from audit.sources import Capture, LEG, TNA


class SocietiesTests(TestCase):
    def test_schedule_seven_continued_row_belongs_to_the_2010_act(self):
        def doc(span):
            return Capture("example", "digest", ET.fromstring(f"""
                <Schedule xmlns="{LEG[1:-1]}" id="schedule-7">
                  <table xmlns="http://www.w3.org/1999/xhtml">
                    <tr><td>Industrial and Provident Societies Act 1965 (c. 12)</td><td>The whole Act.</td></tr>
                    <tr><td rowspan="{span}">{OLD_TITLE} (c. 7)</td><td>Sections 1 and 2.</td></tr>
                    <tr><td>Section 4.</td></tr>
                  </table>
                </Schedule>"""))

        repeal_table(doc(2))
        with self.assertRaisesRegex(ValueError, "two-row repeal"):
            repeal_table(doc(1))

    def test_original_print_does_not_exclude_a_later_correction(self):
        sources = Mock()
        page = Capture(f"{TNA}/{ACT}/resources", "pinned", ET.fromstring(f"""
            <html>
              <h1 id="pageTitle">{TITLE}</h1>
              <div id="content">
                Correction slips if issued will be listed separately.
                <a href="{PRINT_URL.removeprefix(TNA)}">Original PDF</a>
                There are no associated documents for this legislation.
              </div>
            </html>"""))
        sources.read.return_value = page
        doc = Capture("example", "digest", ET.fromstring("<Legislation/>"))
        self.assertEqual(correction_check(sources, reference(page), [doc])["correction_slips_listed"], 0)
        ET.SubElement(doc.root, "{http://www.legislation.gov.uk/namespaces/metadata}CorrectionSlip")
        with self.assertRaisesRegex(ValueError, "correction slips"):
            correction_check(sources, reference(page), [doc])
