import json
import re
from collections import Counter
from datetime import date
from pathlib import Path
from unittest import TestCase, skipUnless

from audit.ni_orders_2013 import (
    CHARITIES,
    EXCEPTION,
    JUSTICE,
    REVIEWED,
    WINDOW_ORDERS,
    article,
    supplemental,
)
from audit.primary_cohort import appointment_sources
from audit.primary_cohort_sources import feed_for
from audit.primary_commencement import effect_evidence
from audit.provision_assessment import Stage, agreement, indexed_effects
from audit.recovered_appointments import provisions
from audit.sources import CACHE, OfficialSources

MANIFEST = CACHE / "primary-cohorts/2013/sources.json"
MODEL = Path("UKLaw/Legislation/CriminalJusticeWindows2013.lean")
FIRST = "nisr/2013/162"
CHARITY = "nisr/2015/256"


class NorthernIrelandOrderTests(TestCase):
    def test_exact_temporary_subsection_appointments(self):
        for item, wording, day in ((FIRST, "8 June 2013", "2013-06-08"),
                                   ("nisr/2013/192", "13 July 2013", "2013-07-13"),
                                   ("nisr/2015/296", "10 July 2015", "2015-07-10")):
            text = f"The day for the coming into operation of section 13(1) of the 2013 Act is {wording}."
            self.assertEqual(article(item, text), ("section 13(1)", day, "whole"))
            for bad in (text.replace("13(1)", "13"), text.replace(wording, "8 June 2014"),
                        text[:-1] + " for specified purposes only.", text + " Except in part."):
                with self.subTest(item=item, bad=bad), self.assertRaises(ValueError):
                    article(item, bad)

    def test_educational_endowments_exception_cannot_be_dropped(self):
        text = ("The day appointed for the coming into operation of section 4 of the Charities Act "
                "(Northern Ireland) 2013 (educational endowments) is 1st June 2015, " + EXCEPTION)
        self.assertEqual(article(CHARITY, text), ("section 4", "2015-06-01", "qualified"))
        for bad in (text.replace(", " + EXCEPTION, "."), text.replace("before", "after"),
                    text.replace("section 4", "section 5")):
            with self.assertRaises(ValueError):
                article(CHARITY, bad)

    def test_no_reading_for_filtered_or_already_parsed_orders(self):
        row = {"item": FIRST, "status": "read", "appointments": [], "authority_status": "noLaterOrderEffectRecorded",
               "order_change_feed": {"complete": True}}
        parsed = row | {"appointments": [{"clause": "article/2"}]}
        for orders in ([parsed], [parsed, row], [row | {"authority_status": "orderEffectCoverageIncomplete"}],
                       [row | {"status": "originalUnavailable"}], [row | {"order_change_feed": {}}],
                       [row | {"later_order_effects": ["unresolved"]}], [row | {"item": "nisr/2014/179"}]):
            self.assertEqual(supplemental(JUSTICE, orders, None, None), ())
        self.assertEqual(supplemental(CHARITIES, [row], None, None), ())
        self.assertEqual(supplemental("nia/2013/8", [row], None, None), ())

    def test_lean_dates_match_approved_orders(self):
        model = MODEL.read_text(encoding="utf-8")
        rows = re.findall(r'⟨"(nisr/\d+/\d+)", ⟨(\d+, \d+, \d+), by decide⟩, '
                          r'⟨(\d+, \d+, \d+), by decide⟩, (true|false)⟩', model)
        self.assertEqual(len(rows), len(WINDOW_ORDERS))
        self.assertEqual({row[0] for row in rows}, WINDOW_ORDERS)
        for item, made, appointed, renewal in rows:
            _, clause, _, expected_made, expected_day = REVIEWED[item]
            self.assertEqual(date(*map(int, made.split(","))).isoformat(), expected_made)
            self.assertEqual(date(*map(int, appointed.split(","))).isoformat(), expected_day)
            self.assertEqual(renewal == "true", clause == "13(3)")

    @skipUnless(MANIFEST.is_file(), "Requires the cached 2013 cohort and official source receipts")
    def test_offline_orders_through_actual_appointment_pipeline(self):
        sources = OfficialSources(CACHE / "official", offline=True)
        captures = json.loads(MANIFEST.read_bytes())["orders"]
        for owner in (JUSTICE, CHARITIES):
            original = sources.document(owner, "enacted")
            index = provisions(original)
            items = {i for i, row in REVIEWED.items() if row[0] == owner}
            controls = {item: feed_for(sources, item) for item in items}
            orders = appointment_sources(owner, original, items, captures, controls, sources, index, {})
            pairs = supplemental(owner, [*orders, *orders], index, sources)
            self.assertEqual(len(pairs), len(items))
            for authority, receipt in pairs:
                item = authority.clause.removesuffix("/article/2")
                self.assertEqual(receipt, captures[item])
                self.assertEqual(authority.day, REVIEWED[item][-1])
                target = owner + ("/section/13/1" if owner == JUSTICE else "/section/4")
                self.assertEqual(authority.included, (target,))
                stage = Stage(target, authority.clause, authority.day, ("northernIreland",), "whole")
                self.assertEqual(agreement(stage, (authority,)),
                                 "wholeStartAgrees" if owner == JUSTICE else "scopeUnresolved")
                wider = Stage(owner, authority.clause, authority.day, ("northernIreland",), "whole")
                self.assertEqual(agreement(wider, (authority,)), "scopeUnresolved")
            changed = orders[0] | {"made": "2020-01-01"}
            with self.assertRaisesRegex(ValueError, "making day"):
                supplemental(owner, [changed], index, sources)
            feed = feed_for(sources, owner)
            stages = []
            bindings = {a.clause: [(a, source)] for a, source in pairs}
            row = {"act": owner, "publisher_commencements": effect_evidence(sources, feed)}
            indexed_effects(sources, row, feed, index, {owner + "/" + p for p in index.paths}, bindings,
                            stages.append, lambda _: None, Counter())
            verdicts = [x["agreement"] for x in stages if x.get("claim", {}).get("clause") in bindings]
            self.assertEqual(verdicts, ["wholeStartAgrees"] * 3 if owner == JUSTICE else ["scopeUnresolved"])
