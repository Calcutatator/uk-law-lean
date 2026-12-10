import unittest
from xml.etree import ElementTree as ET

from audit.clml import read_document
from audit.references import Titles, extract
from audit.sources import Capture, LEG


class ReferenceTests(unittest.TestCase):
    def test_explicit_external_schedule_owner(self):
        source = "ukpga/2025/8/section/1"
        title = Titles([("ukpga/2020/14", "Finance Act 2020")])
        refs = extract("paragraph 2(1) of Schedule 5 to the Finance Act 2020", source, "ukpga/2025/8", title, {})
        self.assertEqual([ref.target for ref in refs], ["ukpga/2020/14/schedule/5/paragraph/2/1"])

    def test_foreign_article_is_not_assumed_to_be_internal_to_an_act(self):
        refs = extract("Article 12 (prohibition of discrimination)", "ukpga/2020/1/section/14", "ukpga/2020/1", Titles([]), {})
        self.assertEqual([ref.target for ref in refs], [None])

    def test_continuation_can_switch_to_sibling_subsection(self):
        act = "uksi/2026/318"
        source = act + "/regulation/2"
        refs = extract("regulation 11(1)(a) and (b), (2) and (3)", source, act, Titles([]), {})
        self.assertEqual([ref.target for ref in refs], [
            act + "/regulation/11/1/a", act + "/regulation/11/1/b",
            act + "/regulation/11/2", act + "/regulation/11/3",
        ])

    def test_caption_and_infinitive_leave_the_numbered_target_intact(self):
        act = "ukpga/2025/8"
        refs = extract("a person required by section 2 (appeal) to make a plan", act + "/section/1", act, Titles([]), {})
        self.assertEqual([ref.target for ref in refs], [act + "/section/2"])

    def test_known_alias_before_an_amendment_qualifier(self):
        act = "ukpga/2025/8"
        older_act = "ukpga/2005/10"
        refs = extract("section 2 of the 2005 Act, as amended by the Finance Act 2025",
                       act + "/section/1", act, Titles([]), {"2005 act": older_act})
        self.assertEqual([ref.target for ref in refs], [older_act + "/section/2"])

    def test_document_uses_numbering_when_an_id_drops_an_ancestor(self):
        root = ET.fromstring(f"""
<Legislation xmlns="{LEG[1:-1]}" IdURI="http://www.legislation.gov.uk/id/ukpga/2021/14">
  <Primary><Body>
    <P1 IdURI="http://www.legislation.gov.uk/id/ukpga/2021/14/section/11">
      <Pnumber>11</Pnumber><P1para>
        <P2 IdURI="http://www.legislation.gov.uk/id/ukpga/2021/14/section/11/2">
          <Pnumber>2</Pnumber><P2para>
            <P3 IdURI="http://www.legislation.gov.uk/id/ukpga/2021/14/section/11/c">
              <Pnumber>c</Pnumber><P3para><Text>Provision text.</Text></P3para>
            </P3>
          </P2para>
        </P2>
      </P1para>
    </P1>
  </Body></Primary>
</Legislation>
""")
        document = read_document(Capture("fixture", "", root), "2026-12-06")
        self.assertEqual(document.targets["ukpga/2021/14/section/11/2/c"][0].status, "present")
        self.assertEqual(document.link_target("section-99"), "ukpga/2021/14/section/99")


if __name__ == "__main__":
    unittest.main()
