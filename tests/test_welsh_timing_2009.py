import json
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import welsh_timing_2009 as w


class WelshTiming2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = w.OfficialSources(w.CACHE / "official", offline=True)
        cls.evidence = json.loads((w.OUTPUT / "coverage.json").read_text(encoding="utf-8"))
        cls.acts = [cls.evidence["acts"][owner] for owner in w.ACTS]

    def test_exact_input_and_proof_chain(self):
        for path, digest in self.evidence["inputs"].items():
            self.assertEqual(w.digest(w.ROOT / path), digest)
        for path, digest in self.evidence["dependencies"].items():
            self.assertEqual(w.digest(Path(path)), digest)
        proof = w.OUTPUT / "Checked.lean"
        self.assertEqual(w.digest(proof), self.evidence["proof_sha256"])
        self.assertEqual(w.digest(w.OUTPUT / "REPORT.md"), self.evidence["report_sha256"])
        self.assertEqual(w.report(self.evidence), (w.OUTPUT / "REPORT.md").read_text(encoding="utf-8"))
        self.assertEqual(w.enactments(self.sources), self.evidence["references"]["regime"])
        self.assertIsNone(self.evidence["in_force_denominator"])

    def test_approval_is_the_event(self):
        for owner, row in zip(w.ACTS, self.acts, strict=True):
            self.assertEqual(row["act"], owner)
            self.assertEqual(row["event"], "approvalInCouncil")
            self.assertLess(row["passed"], row["day"])
            self.assertNotEqual(row["metadata_date"], row["day"])
            self.assertFalse(row["unparsed"])
        self.assertEqual([r["day"] for r in self.acts],
                         ["2009-05-13", "2009-06-10", "2009-10-15", "2009-12-09", "2009-12-09"])
        self.assertEqual(self.acts[4]["approval_source"], "bilingual_print")
        self.assertEqual(self.acts[4]["metadata_date"], "2010-03-08")

    def test_complete_scopes_and_mixed_parents(self):
        self.assertEqual(self.evidence["address_counts"], {
            "approval": 49, "twoMonths": 65, "nextDay": 71, "order": 1039, "afterNotice": 128, "mixed": 2})
        self.assertEqual([r["addresses_bound"] for r in self.acts], [38, 41, 5, 71, 30])
        self.assertEqual(self.evidence["totals"]["original_addresses"], 1354)
        self.assertEqual(self.evidence["totals"]["roots"], 26)
        self.assertEqual(self.evidence["totals"]["readings"], 11)
        self.assertEqual([r["day"] for x in self.acts for r in x["bindings"]],
                         ["2009-07-13", "2009-06-10", "2009-10-15", "2009-12-10", "2010-02-09", "2009-12-09"])
        self.assertEqual(self.acts[1]["domain"]["section/51"], "mixed")
        self.assertEqual(self.acts[1]["domain"]["section/51/3"], "order")
        self.assertEqual(self.acts[1]["domain"]["section/51/4"], "approval")
        self.assertEqual(self.acts[4]["domain"]["schedule"], "mixed")
        self.assertEqual(self.acts[4]["domain"]["schedule/paragraph/9"], "order")
        self.assertEqual(self.acts[4]["domain"]["schedule/paragraph/10"], "approval")
        self.assertNotIn("schedule", self.acts[4]["clocks"])
        self.assertNotIn("section/51", self.acts[1]["clocks"])

    def test_clock_conflict_in_one_language_fails(self):
        owner = w.ACTS[4]
        en, cy = [w.authority_passages(self.sources.document(owner, v), owner)[0]
                  for v in ("enacted", "enacted/welsh")]
        w.check_words(5, en, cy)
        cy["section/26/2"] = cy["section/26/2"].replace("10 i 12", "10 i 11")
        with self.assertRaisesRegex(ValueError, "Reassess wording"):
            w.check_words(5, en, cy)

    def test_records_are_reconciled_without_elevating_a_qualified_date(self):
        self.assertEqual(self.evidence["self_effects"], {
            "directDayAgrees": 29, "indirectGateway": 2, "appointmentRequired": 209, "noticeConditionOnly": 17})
        owner = w.ACTS[3]
        notice = self.acts[3]
        self.assertEqual(notice["readings"][1]["outcome"], ["eventUnobserved"])
        self.assertEqual(notice["bindings"][0]["roots"], ["section/1", "section/3", "section/20", "section/21", "schedule"])
        self.assertEqual(notice["domain"]["section/2"], "afterNotice")
        self.assertIsNone(self.evidence["references"]["commissioner"]["noticePublication"])
        self.assertEqual(w.appointment_context()["plenaryAppointment"], "2010-11-17")
        feed = w.changes(self.sources, notice["feed"], owner)
        item = next(e for e in feed if e["affected_label"] == "s. 2" and e["type"] == "coming into force")
        self.assertEqual(item["stages"][0]["day"], "2009-12-10")
        item["stages"][0]["qualification"] = "whole"
        domain = notice["domain"]
        with self.assertRaisesRegex(ValueError, "newspaper date"):
            w.reconcile(owner, [item], domain, list(domain), notice["readings"])

    def test_local_government_range_and_order_gateway(self):
        owner = w.ACTS[1]
        local = self.acts[1]
        self.assertEqual(local["orders_required"], [owner + "/section/53/2"])
        self.assertEqual(local["effect_check"]["gaps"], ["section/51/1", "section/51/2", "section/51/3"])
        feed = w.changes(self.sources, local["feed"], owner)
        item = next(e for e in feed if e["affected_label"] == "s. 51(4)-(7)")
        self.assertEqual(w.read_target(owner, item), w.sections("51/4", "51/5", "51/6", "51/7"))
        altered = deepcopy(item)
        altered["affected_refs"][0]["up_to"] = owner + "/section/51/6"
        with self.assertRaisesRegex(ValueError, "section 51 range"):
            w.read_target(owner, altered)

    def test_original_and_dated_education_omission(self):
        owner = w.ACTS[4]
        original, revised = [[self.sources.document(owner, v) for v in pair] for pair in (
            ("enacted", "enacted/welsh"), (str(w.AS_OF), str(w.AS_OF) + "/welsh"))]
        check = w.printing(self.sources, original, revised)
        self.assertEqual(check, self.evidence["references"]["education"]["publication"])
        self.assertEqual(check["classification"], "xmlOmissionOnly")
        self.assertIsNone(check["versions"]["en"]["original"])
        self.assertIsNone(check["versions"]["en"]["dated"])
        self.assertEqual(check["versions"]["cy"]["dated"], "Ar ôl is-adran (6) mewnosoder—")
        self.assertEqual(check["versions"]["en"]["print"]["pdf_page"], 21)
        welsh = w.element(revised[1], "schedule-paragraph-12")
        welsh.find(w.LEG + "P1para/" + w.LEG + "Text").text = ""
        with self.assertRaisesRegex(ValueError, "amendment instruction"):
            w.printing(self.sources, original, revised)

    def test_amended_gateway_is_not_an_appointment(self):
        change = self.evidence["references"]["education"]["appointmentPower"]
        self.assertEqual(change["publishedDay"], "2011-07-06")
        self.assertFalse(change["independentAppointment"])
        self.assertFalse(change["enablingOrderFeedOnly"]["conditionsChecked"])
        self.assertIn("those provisions as amended", change["languages"]["en"]["datedText"])
        self.assertIn("darpariaethau hynny fel y'u diwygiwyd", change["languages"]["cy"]["datedText"])
        self.assertEqual(self.acts[4]["readings"][-1]["outcome"], ["delegatedAppointment"])
        self.assertEqual(self.acts[4]["domain"]["section/20"], "order")

    def test_binding_copy_and_strict_replay(self):
        owner = w.ACTS[3]
        result = w.bindings(owner, self.evidence)
        result[0]["roots"].append("section/2")
        self.assertNotIn("section/2", w.bindings(owner, self.evidence)[0]["roots"])
        with TemporaryDirectory() as work, TemporaryDirectory() as expected:
            left, right = Path(work), Path(expected)
            (left / "proof").write_text("ok", encoding="utf-8")
            (right / "proof").write_text("ok", encoding="utf-8")
            w.verify_files(left, right)
            (right / "proof").write_text("ok\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Byte mismatch"):
                w.verify_files(left, right)
