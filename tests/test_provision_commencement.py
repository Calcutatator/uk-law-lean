import unittest
from datetime import date
from unittest.mock import Mock, call
from xml.etree import ElementTree as ET

from audit.collect_effects import collect_feed, effects_in_entry, next_page
from audit.primary_cohort_sources import feed_for
from audit.provision_commencement import (
    assess_stage,
    atomic_label_path,
    cited_provision_and_parents,
    days_named_in_authority,
    effect_record,
    stage_term,
)
from audit.sources import ATOM, META, OPEN_SEARCH, TNA, Capture

AS_OF = date(2026, 12, 11)


class CommencementEvidenceTests(unittest.TestCase):
    def test_atom_effect_is_nested_inside_the_content(self):
        entry = ET.fromstring(f'''<entry xmlns="{ATOM[1:-1]}" xmlns:m="{META[1:-1]}">
          <content type="application/xml"><m:Effect Type="coming into force"/></content>
        </entry>''')
        self.assertEqual(len(effects_in_entry(entry)), 1)

    def test_effect_uris_distinguish_entries_with_the_same_atom_id(self):
        path = "/changes/affected/ukpga/2026/20/data.feed"
        url = TNA + path + "?results-count=100"
        root = ET.fromstring(f'''<feed xmlns="{ATOM[1:-1]}" xmlns:m="{META[1:-1]}"
            xmlns:o="{OPEN_SEARCH[1:-1]}">
          <o:totalResults>2</o:totalResults><o:startIndex>1</o:startIndex>
          <entry><id>shared</id><content><m:Effect URI="{TNA}/id/effect/a"/></content></entry>
          <entry><id>shared</id><content><m:Effect URI="{TNA}/id/effect/b"/></content></entry>
        </feed>''')
        sources = Mock()
        sources.read.return_value = Capture(url, "capture-hash", root)
        self.assertFalse(collect_feed(sources, path)["complete"])
        checked = collect_feed(sources, path, effect_uri_identity=True)
        self.assertTrue(checked["complete"])
        self.assertEqual(checked["unique_entries"], 2)
        root.findall(f"{ATOM}entry/{ATOM}content/{META}Effect")[1].set("URI", TNA + "/id/effect/a")
        self.assertFalse(collect_feed(sources, path, effect_uri_identity=True)["complete"])
        self.assertFalse(collect_feed(sources, path, atom_and_effect_identity=True)["complete"])

        # A published effect URI can recur for a different Atom record.
        root.findall(ATOM + "entry")[1].find(ATOM + "id").text = "another-record"
        checked = collect_feed(sources, path, atom_and_effect_identity=True)
        self.assertTrue(checked["complete"])
        self.assertEqual(checked["unique_entries"], 2)

    def test_primary_feed_retries_with_smaller_pages_after_timeouts(self):
        act = "anaw/2017/1"
        url = f"{TNA}/changes/affected/{act}/data.feed"
        root = ET.fromstring(f'''<feed xmlns="{ATOM[1:-1]}" xmlns:m="{META[1:-1]}"
            xmlns:o="{OPEN_SEARCH[1:-1]}">
          <o:totalResults>2</o:totalResults><o:startIndex>1</o:startIndex>
          <entry><id>shared</id><content><m:Effect URI="{TNA}/id/effect/a"/></content></entry>
          <entry><id>shared</id><content><m:Effect URI="{TNA}/id/effect/b"/></content></entry>
        </feed>''')
        source = Mock()
        wide_url = f"{url}?results-count=100"
        small_url = f"{url}?results-count=50"
        source.read.side_effect = [TimeoutError(), TimeoutError(), Capture(small_url, "capture-hash", root)]
        recovered = feed_for(source, act)
        self.assertTrue(recovered["complete"])
        self.assertEqual(recovered["unique_entries"], 2)
        self.assertEqual(source.read.call_args_list, [call(wide_url), call(wide_url), call(small_url)])

    def test_exact_schedule_child_is_distinct_from_its_parent(self):
        self.assertEqual(atomic_label_path("ukpga/2006/49", "Sch. 1 para. 25(2)(b)"),
                         "ukpga/2006/49/schedule/1/paragraph/25/2/b")
        self.assertIsNone(atomic_label_path("ukpga/2006/49", "Sch. 1 paras. 25-32"))
        self.assertIsNone(atomic_label_path("ukpga/2006/49", "s. 3 except (2)"))

    def test_editorial_application_is_independent_of_commencement(self):
        self.assertEqual(assess_stage({"Applied": "true", "Prospective": "true"}, AS_OF)["result"],
                         "undatedProspective")
        self.assertEqual(assess_stage({"Applied": "false", "Date": "2025-11-06",
                                       "Qualification": "wholly in force"}, AS_OF)["result"],
                         "recordedWholeByDay")

    def test_partial_and_future_leasehold_stages(self):
        earlier = {"Date": "2026-11-06", "Qualification": "for E. for specified purposes"}
        later = {"Date": "2027-04-01", "Qualification": "Other",
                 "OtherQualification": "in force in so far as not already in force for E."}
        self.assertEqual(assess_stage(earlier, AS_OF)["result"], "datedQualifiedStage")
        self.assertEqual(assess_stage(later, AS_OF)["result"], "futureDatedStage")

    def test_missing_and_invalid_are_preserved(self):
        self.assertEqual(assess_stage({}, AS_OF)["result"], "missingDate")
        self.assertEqual(assess_stage({"Date": "2026-11-31"}, AS_OF)["result"], "conflictingDate")
        self.assertEqual(assess_stage({"Date": "2024-12-01", "Prospective": "true"}, AS_OF)["result"],
                         "conflictingDate")

    def test_replay_requires_normalized_lean_inputs(self):
        stage = assess_stage({"Date": "2024-12-01", "Qualification": "wholly in force"}, AS_OF)
        self.assertIn("2024, 12, 1", stage_term(stage))
        for field, raw in [("day", "2024-02-31"), ("qualification", "unknown"), ("result", "unknown"),
                           ("additional_scope", "false")]:
            with self.subTest(field=field), self.assertRaises(ValueError):
                stage_term({**stage, field: raw})

    def test_source_scope_is_not_inferred_for_a_range(self):
        effect = ET.fromstring(f'''<Effect xmlns="{META[1:-1]}" Type="coming into force" EffectId="x"
            AffectedURI="{TNA}/id/ukpga/2025/10" AffectingURI="{TNA}/id/uksi/2025/2"
            AffectedProvisions="ss. 5-9" AffectingProvisions="reg. 2"
            AffectedTerritorialApplication="England">
          <AffectedProvisions><SectionRange URI="{TNA}/id/ukpga/2025/10/section/5"
              UpTo="{TNA}/id/ukpga/2025/10/section/9"/></AffectedProvisions>
          <AffectingProvisions><Section URI="{TNA}/id/uksi/2025/2/regulation/2"/></AffectingProvisions>
          <InForceDates><InForce Date="2025-05-01" Qualification="wholly in force"/></InForceDates>
        </Effect>''')
        record = effect_record(effect, AS_OF)
        self.assertIsNone(record["affected_path"])
        self.assertEqual(record["affected_refs"][0]["up_to"], "ukpga/2025/10/section/9")
        self.assertEqual(record["stages"][0]["result"], "datedQualifiedStage")

    def test_redirect_to_another_feed_is_rejected(self):
        path = "/changes/affected/ukpga/2025/10/data.feed"
        self.assertEqual(next_page(TNA + path, "http://www.legislation.gov.uk" + path + "?page=2", path),
                         TNA + path + "?page=2")
        with self.assertRaises(ValueError):
            next_page(TNA + path, "/changes/affected/ukpga/2025/11/data.feed?page=2", path)

    def test_exact_authority_and_its_enclosing_commencement_clause(self):
        self.assertEqual(cited_provision_and_parents("uksi/2026/1128/regulation/3/b", "uksi/2026/1128"),
                         ["uksi/2026/1128/regulation/3/b", "uksi/2026/1128/regulation/3"])
        self.assertEqual(days_named_in_authority("The provisions come into force on 1st April 2027"),
                         {"2027-04-01": "date_in_operative_clause"})
        self.assertEqual(days_named_in_authority("The order was made on 1st April 2027"), {})
        self.assertEqual(days_named_in_authority("This Part comes into force on the day on which this Act is passed",
                                                "2025-04-03"),
                         {"2025-04-03": "assent_expression_with_matching_source_dates"})
