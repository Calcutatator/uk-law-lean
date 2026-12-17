from xml.etree import ElementTree as ET

from audit.provision_versions import Scope, Variant, index_variants, read_in, restrict
from audit.sources import LEG


def test_concurrent_variant_uses_its_own_extent_and_dates():
    root = ET.fromstring("""
    <Legislation xmlns="http://www.legislation.gov.uk/namespaces/legislation" RestrictExtent="E+W+S">
      <Primary><Body>
        <P1group RestrictExtent="E+W" RestrictStartDate="2020-03-01" RestrictEndDate="2021-03-01"
                 AltVersionRefs="scot">
          <P1 IdURI="https://www.legislation.gov.uk/id/ukpga/2019/1/section/1"><Pnumber>1</Pnumber></P1>
        </P1group>
      </Body></Primary>
      <Versions><Version id="scot">
        <P1group RestrictExtent="S" RestrictStartDate="2019-04-01">
          <P1 IdURI="https://www.legislation.gov.uk/id/ukpga/2019/1/section/1"><Pnumber>1</Pnumber></P1>
        </P1group>
      </Version></Versions>
    </Legislation>""")
    rows, counts = index_variants(root, "ukpga/2019/1", "england+scotland")
    variants = {branch: variant for _, _, branch, variant, _ in rows}
    original, alternative = variants[()], variants[("scot",)]
    assert counts["resolved_alternate_references"] == 1
    assert read_in(original, "2021-02-28", "england") == "displayedWording"
    assert read_in(original, "2021-03-01", "england") == "outsideEditionDates"
    assert read_in(original, "2021-02-28", "wales") == "outsideView"
    assert read_in(alternative, "2021-03-01", "scotland") == "displayedWording"
    assert read_in(alternative, "2021-03-01", "england") == "outsideExtent"
    assert alternative.scope.start == "2019-04-01"


def test_inherited_repeal_and_conflicting_fragment_dates():
    parent = restrict(Scope(), ET.Element(LEG + "Body", RestrictExtent="E+W", Status="Repealed"))
    section = ET.Element(LEG + "P1", RestrictStartDate="2026-01-01", Match="false")
    scope = restrict(parent, section)
    assert read_in(Variant(scope, ("england",), False, False), "2026-12-11", "england") == "repealed"
    section.set("RestrictEndDate", "2025-01-01")
    scope = restrict(parent, section)
    assert read_in(Variant(scope, ("england",), False, False), "2026-12-11", "england") == "requiresEvidence"


def test_an_old_child_can_be_retained_under_a_later_parent_edition():
    parent = restrict(Scope(), ET.Element(LEG + "Body", RestrictExtent="E+W", RestrictStartDate="2025-01-01"))
    child = ET.Element(LEG + "P1", RestrictStartDate="2020-01-01", RestrictEndDate="2023-01-01", Match="false")
    scope = restrict(parent, child)
    assert not scope.issues
    assert read_in(Variant(scope, ("england",), False, False), "2026-12-11", "england") == "outsideEditionDates"


def test_retained_repeal_belongs_to_the_affected_subsection():
    root = ET.fromstring("""
    <Legislation xmlns="http://www.legislation.gov.uk/namespaces/legislation" RestrictExtent="E+W+S+N.I.">
      <Primary><Body>
        <P1 IdURI="https://www.legislation.gov.uk/id/ukpga/1996/31/section/20"><Pnumber>20</Pnumber>
          <P1para>
            <P2><Pnumber>1</Pnumber><P2para><Text>Short title.</Text></P2para></P2>
            <P2><Pnumber><Repeal RetainText="true" Extent="E.W." CommentaryRef="effect">2</Repeal></Pnumber>
                <P2para><Text><Repeal RetainText="true" Extent="E.W." CommentaryRef="effect">Former wording.</Repeal></Text></P2para>
            </P2>
          </P1para>
        </P1>
      </Body></Primary>
    </Legislation>""")
    rows, _ = index_variants(root, "ukpga/1996/31", "")
    readings = {path: (read_in(variant, "2026-12-11", "england"), annotations)
                for path, _, _, variant, annotations in rows}
    assert readings["ukpga/1996/31/section/20"] == ("displayedWording", ())
    assert readings["ukpga/1996/31/section/20/1"] == ("displayedWording", ())
    assert readings["ukpga/1996/31/section/20/2"] == ("retainedWording", (("E.W.", "effect"),))
