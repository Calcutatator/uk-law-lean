from datetime import date
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.provision_changes import change_row, classify_record, compare_editions
from audit.provision_commencement import assess_stage
from audit.sources import META


DAY = date(2026, 12, 11)
PAST = {"Date": "2025-03-20", "Qualification": "wholly in force"}


class ProvisionChangesTests(TestCase):
    def stage(self, **attributes):
        return assess_stage(attributes, DAY)

    def test_later_whole_record_does_not_depend_on_applied_flag(self):
        stages = [self.stage(Prospective="true", Applied="true"),
                  self.stage(**PAST, Applied="false")]
        self.assertEqual(classify_record("removal", "exact", stages), "datedWholeChange")

    def test_applied_without_a_day_is_prospective(self):
        stages = [self.stage(Prospective="true", Applied="true")]
        self.assertEqual(classify_record("removal", "exact", stages), "prospectiveChange")

    def test_word_edit_does_not_establish_a_whole_change(self):
        self.assertEqual(classify_record("wording", "exact", [self.stage(**PAST)]), "wordingChange")

    def test_range_record_cannot_establish_exact_provision_result(self):
        self.assertEqual(classify_record("removal", "unresolved", [self.stage(**PAST)]),
                         "unresolvedTarget")

    def test_remainder_cannot_supply_a_whole_change_date(self):
        stages = [self.stage(Date="2025-04-04", Qualification="in force in so far as not already in force")]
        self.assertEqual(classify_record("removal", "exact", stages), "datedQualifiedChange")

    def test_two_whole_dates_disagree(self):
        stages = [self.stage(**PAST), self.stage(Date="2025-04-04", Qualification="wholly in force")]
        self.assertEqual(classify_record("replacement", "exact", stages), "conflictingDates")

    def test_future_second_whole_date_is_already_a_conflict(self):
        stages = [self.stage(**PAST), self.stage(Date="2027-01-01", Qualification="wholly in force")]
        self.assertEqual(classify_record("replacement", "exact", stages), "conflictingDates")

    def test_qualified_future_date_does_not_displace_dated_whole_followed_by_later_stage(self):
        stages = [self.stage(**PAST), self.stage(Date="2027-01-01", Qualification="for a purpose")]
        self.assertEqual(classify_record("replacement", "exact", stages), "datedWholeChange")

    def test_exact_ref_requires_matching_literal_label(self):
        element = ET.Element(META + "Effect", Type="omitted", AffectedProvisions="s. 220(2)",
                             AffectedURI="https://www.legislation.gov.uk/id/ukpga/2023/30",
                             AffectingURI="https://www.legislation.gov.uk/id/ukpga/2025/8")
        target = ET.SubElement(element, META + "AffectedProvisions")
        point = ET.SubElement(target, META + "Section",
                              URI="https://www.legislation.gov.uk/id/ukpga/2023/30/section/220")
        dates = ET.SubElement(element, META + "InForceDates")
        ET.SubElement(dates, META + "InForce", PAST)
        self.assertEqual(change_row(element, DAY)["result"], "unresolvedTarget")
        point.set("URI", point.get("URI") + "/2")
        self.assertEqual(change_row(element, DAY)["result"], "datedWholeChange")

    def test_explicit_schedule_and_paragraph_can_identify_one_target(self):
        owner = "https://www.legislation.gov.uk/id/uksi/2009/571"
        element = ET.Element(META + "Effect", Type="revoked", AffectedProvisions="Sch. 2 para. 3",
                             AffectedURI=owner, AffectingURI="https://www.legislation.gov.uk/id/uksi/2019/593")
        target = ET.SubElement(element, META + "AffectedProvisions")
        ET.SubElement(target, META + "Section", URI=owner + "/schedule/2")
        ET.SubElement(target, META + "Section", URI=owner + "/schedule/2/paragraph/3")
        self.assertEqual(change_row(element, DAY)["affected_path"], "uksi/2009/571/schedule/2/paragraph/3")
        ET.SubElement(target, META + "Section", URI=owner + "/schedule/2/paragraph/4")
        self.assertEqual(change_row(element, DAY)["target"], "unresolved")

    def test_whole_order_label_is_explicit_with_owner_uri(self):
        element = ET.Element(META + "Effect", Type="revoked", AffectedProvisions="Order",
                             AffectedURI="https://www.legislation.gov.uk/id/uksi/2026/96",
                             AffectingURI="https://www.legislation.gov.uk/id/uksi/2026/142")
        target = ET.SubElement(element, META + "AffectedProvisions")
        target.text = "Order"
        self.assertEqual(change_row(element, DAY)["affected_path"], "uksi/2026/96")
        target.text = "Order (in part)"
        self.assertIsNone(change_row(element, DAY)["affected_path"])

    def test_text_snapshots_distinguish_omission_replacement_and_no_evidence(self):
        before = {"status": "visible", "fingerprint": "123", "extents": ["E+W"]}
        self.assertEqual(compare_editions(before, {**before, "fingerprint": "456"}), "textChanged")
        self.assertEqual(compare_editions(before, before), "sameText")
        self.assertEqual(compare_editions(before, {"status": "omitted", "extents": ["E+W"]}), "omissionShown")
        self.assertEqual(compare_editions(before, {"status": "absentInWholeItem", "extents": []}),
                         "absentFromLaterItem")
        self.assertEqual(compare_editions(before, {"status": "notCaptured", "extents": []}), "incomparable")
        self.assertEqual(compare_editions(before, {**before, "extents": ["S"]}), "incomparable")
