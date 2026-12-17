import json
from copy import deepcopy
from unittest import TestCase
from unittest.mock import patch
from xml.etree import ElementTree as ET

from audit import ni_orders_2010 as ni


class NorthernIrelandOrders2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(ni.REVIEW.read_bytes())
        cls.acts = cls.data["acts"]
        cls.orders = cls.data["orders"]

    def group(self, chapter, path):
        target, limb = ni.unit(chapter, path)
        row, = [g for g in self.acts[f"nia/2010/{chapter}"]["groups"]
                if g["subject"] == list(target) and g["limb"] == limb]
        return row

    def test_population(self):
        self.assertEqual(set(self.acts), {f"nia/2010/{i}" for i in range(1, 17)})
        self.assertEqual(set(self.orders), set(ni.DOCS))
        self.assertEqual(len(self.orders), 18)
        self.assertEqual(sum(a["effects_count"] for a in self.acts.values()), 666)
        self.assertEqual(sum(a["appointment_count"] for a in self.acts.values()), 341)
        self.assertEqual([o for o, d in self.acts.items() if not d["orders"]],
                         [f"nia/2010/{i}" for i in (5, 6, 8, 11, 15)])
        self.assertEqual(self.data["counts"]["authorities"], {"whole": 17, "qualified": 14, "remainder": 8})
        self.assertEqual(self.data["counts"]["partition"], {"wholeStarted": 450, "fullyStartedBy": 1112,
                                                            "direct": 627, "noWholeAuthorityLocated": 227})
        for owner, act in self.acts.items():
            self.assertTrue(act["effects"]["complete"])
            if "groups" not in act:
                self.assertIn(int(owner.split("/")[-1]), ni.BUDGET)
                continue
            self.assertEqual(sum(g["count"] for g in act["groups"]), act["addresses"])
            self.assertEqual(sum(act["counts"].values()), act["addresses"])
            self.assertFalse(any(g["direct"] and g["stages"] for g in act["groups"]))

    def test_orders_and_effects_are_not_duplicates(self):
        identities = set()
        for item, order in self.orders.items():
            self.assertTrue(order["changes"]["complete"])
            self.assertEqual(order["changes"]["path"], f"/changes/affected/{item}/data.feed")
            self.assertEqual(order["xml"]["sha256"], ni.DOCS[item][1])
            self.assertEqual(order["owner"], ni.owner_of(item))
            self.assertEqual(len(order["appointments"]), len(list(ni.scopes(item))))
            for effect in order["published_appointments"]:
                self.assertNotIn(effect["id"], identities)
                identities.add(effect["id"])
                self.assertGreaterEqual(effect["day"], order["made"])
        self.assertEqual(len(identities), 341)
        self.assertEqual(self.data["counts"]["published_to_reviewed"],
                         {"whole:whole": 96, "whole:remainder": 132, "qualified:qualified": 64,
                          "remainder:remainder": 49})

    def test_conservative_remainders(self):
        self.assertEqual(self.group(1, "section/6")["result"], "fullyStartedBy")
        self.assertEqual(self.group(2, "section/30")["stages"],
                         [[247, "2012-06-22", "qualified"], [262, "2012-07-01", "remainder"]])
        self.assertEqual(self.group(2, "section/6")["stages"], [[262, "2012-07-01", "remainder"]])
        self.assertEqual(self.group(7, "section/3/7")["stages"], [])
        self.assertTrue(self.group(7, "section/3/7")["direct"])
        self.assertEqual(self.group(7, "section/3/2/f")["day"], "2011-08-01")
        self.assertFalse(self.group(7, "section/3")["day"])
        self.assertEqual(self.group(16, "schedule")["result"], "fullyStartedBy")
        reservations = self.acts["nia/2010/2"]["same_day_reservations"]
        self.assertEqual(len(reservations), 46)
        self.assertIn(("s. 3(4)", "omitted"), {(r["affected_label"], r["type"]) for r in reservations})
        self.assertIn("substituted for s. 12", {r["type"] for r in reservations})

    def test_split_schedules_and_sections(self):
        self.assertEqual(self.group(3, "section/1/1")["day"], "2010-04-10")
        self.assertEqual(self.group(3, "section/1/5")["day"], "2010-04-12")
        self.assertEqual(self.group(3, "section/1")["result"], "noWholeAuthorityLocated")
        for path in ("section/6/3", "section/10", "section/21", "section/38/3", "schedule/2"):
            self.assertEqual(self.group(10, path)["day"], "")
        self.assertEqual(self.group(10, "section/6/4")["day"], "2010-09-13")
        self.assertEqual(self.group(10, "section/31")["day"], "2013-03-17")
        self.assertEqual(self.group(10, "section/20")["day"], "2013-06-17")
        self.assertEqual(self.group(14, "schedule/2/paragraph/6/2")["day"], "2017-09-04")
        self.assertTrue(self.group(14, "schedule/2/paragraph/6/3")["direct"])
        self.assertFalse(self.group(14, "section/8/1")["day"])

    def test_welfare_purpose_dates_and_limits(self):
        self.assertEqual(self.group(13, "section/13")["stages"],
                         [[327, "2010-09-23", "qualified"], [327, "2010-10-15", "qualified"],
                          [327, "2011-04-11", "remainder"]])
        self.assertEqual(self.group(13, "section/12/4")["result"], "fullyStartedBy")
        self.assertEqual(self.group(13, "section/12/5/a")["day"], "2011-12-16")
        self.assertEqual(self.group(13, "section/12/5/b")["day"], "2011-12-16")
        for p in ("section/12/5/c", "section/12/5", "section/11/5", "section/26/1", "section/26/2",
                  "section/26/3", "section/34/1", "schedule/4"):
            self.assertFalse(self.group(13, p)["day"])
        self.assertEqual(self.group(13, "section/32/1")["result"], "fullyStartedBy")
        self.assertTrue(self.group(13, "section/32/3")["direct"])

    def test_entries_below_canonical_addresses(self):
        tables = self.data["tables"]
        self.assertEqual([r["row"] for r in tables["roads"] if r["day"] == "2017-09-04"], [3, 4, 10])
        self.assertEqual([r["order"] for r in tables["forestry"]], [309, None, 309, 309, 309, 31, 309, 309])
        self.assertEqual({sub: item for n, sub, item in tables["forestry_1953"] if n == 14},
                         {"1B": 309, "1C": 309, "1": 31, "1A": 31, "2": 31, "3": 31, "4": 31})
        self.assertEqual([r["row"] for r in tables["welfare"] if r["limb"]], [5, 13, 21, 22, 23, 24, 25, 27, 29])
        self.assertEqual(tables["welfare"][-1]["members"], {"6(3)": False, "13": True, "14(3)": True})

    def test_wording_distinguishes_print_from_xml(self):
        for k in ("wording", "housing", "welfare"):
            data = self.data[k]
            self.assertEqual(data["print"]["pdf_page"], 1)
            self.assertEqual(data["print"]["sha256"], ni.PRINTS[data["item"]][0])
            self.assertEqual(data["resources"]["sha256"], ni.PRINTS[data["item"]][1])
            self.assertEqual(data["correction_slips_listed"], 0)
            self.assertEqual(data["edition"], "asMadeOnly")
        self.assertIn("Animal Act", self.data["wording"]["title_as_printed"])
        self.assertIn("Animals Act", self.data["wording"]["article_1_2"])
        self.assertEqual(self.data["housing"]["wrong_link"], "ukpga/2010/9")
        self.assertEqual(self.data["housing"]["correct_link"], "nia/2010/9")
        phrase = self.data["welfare"]["phrase"]
        self.assertEqual(phrase.count("("), phrase.count(")") + 1)

    def test_housing_override_cannot_authorise_other_text(self):
        root = ET.Element("root", {"IdURI": f"{ni.TNA}/id/{ni.HOUSING}", "DocumentURI": f"{ni.TNA}/{ni.HOUSING}/made"})
        secondary = ET.SubElement(root, ni.LEG + "Secondary")
        pre = ET.SubElement(ET.SubElement(secondary, ni.LEG + "SecondaryPrelims"), ni.LEG + "SecondaryPreamble")
        pre.text = self.orders[ni.HOUSING]["preamble"]
        ET.SubElement(pre, ni.LEG + "FootnoteRef", {"Ref": "note"})
        note = ET.SubElement(root, ni.LEG + "Footnote", {"id": "note"})
        link = ET.SubElement(note, ni.LEG + "Citation", {"URI": f"{ni.TNA}/id/ukpga/2010/9"})
        link.text = "2010 c.9"
        ET.SubElement(secondary, ni.LEG + "ExplanatoryNotes").text = (
            "sections 1 to 17 of the Housing (Amendment) Act (Northern Ireland) 2010")
        self.assertTrue(ni.verified_parent("nia/2010/9", ni.HOUSING, root))
        self.assertFalse(ni.verified_parent("ukpga/2010/9", ni.HOUSING, root))
        self.assertFalse(ni.verified_parent("nia/2010/9", ni.WELFARE, root))
        pre.text = pre.text.replace("section 19", "section 20")
        self.assertFalse(ni.verified_parent("nia/2010/9", ni.HOUSING, root))

    def test_unverified_controls_supply_nothing(self):
        sample = {"item": ni.ANIMAL, "parent": "nia/2010/1", "status": "read",
                  "authority_status": "noLaterOrderEffectRecorded", "later_order_effects": [],
                  "order_change_feed": self.orders[ni.ANIMAL]["changes"]}
        for difference in ({"later_order_effects": ["change"]}, {"authority_status": "orderEffectCoverageIncomplete"},
                           {"order_change_feed": {"complete": False}}, {"status": "enablingCitationUnresolved"},
                           {"order_change_feed": self.orders[ni.HOUSING]["changes"]}, {"order_change_feed": None}):
            self.assertEqual(ni.supplemental("nia/2010/1", [sample | difference], None, None), ())
        self.assertEqual(ni.supplemental("nia/2010/9", [sample], None, None), ())
        self.assertEqual(ni.supplemental("nia/2010/6", [], None, None), ())
        later = [{"type": "amended", "affecting_act": "nisr/2010/123"}]
        with patch.object(ni, "changes", return_value=later), self.assertRaises(ValueError):
            ni.verified_control(None, ni.HOUSING, {})

    def test_published_date_mismatch_and_unexplained_qualification_fail(self):
        source = self.orders[ni.ANIMAL]
        spec, = source["appointments"]
        owner = source["owner"]
        path = f"{owner}/section/1"
        article = f"{ni.ANIMAL}/article/2"
        rule = ni.Authority(article, spec["day"], (path,), (), ni.NI, "remainder")
        published = {"id": "test", "affected_label": "s. 1", "affected_act": owner, "affecting_act": ni.ANIMAL,
                     "affecting_refs": [{"path": article}], "affected_refs": [{"path": path, "up_to": ""}],
                     "stages": [{"day": spec["day"], "qualification": "whole",
                                 "invalid_date": False, "prospective": False}]}
        self.assertEqual(ni.reconcile(ni.ANIMAL, [published], [rule])[0]["reviewed"], "remainder")
        for change in ({"qualification": "qualified"}, {"day": "2010-03-13"}, {"prospective": True}):
            bad = deepcopy(published)
            bad["stages"][0].update(change)
            with self.assertRaises(ValueError):
                ni.reconcile(ni.ANIMAL, [bad], [rule])
        with self.assertRaises(ValueError):
            ni.reconcile(ni.ANIMAL, [], [rule])

    def test_range_expansion_rejects_mismatched_paths(self):
        row = {"affected_act": "nia/2010/3", "affected_refs": [
            {"path": "nia/2010/3/section/1/1", "up_to": "nia/2010/3/section/1/4"}]}
        self.assertEqual(ni.targets(row), [f"nia/2010/3/section/1/{i}" for i in range(1, 5)])
        row["affected_refs"][0]["up_to"] = "nia/2010/3/section/2/4"
        with self.assertRaises(ValueError):
            ni.targets(row)
        altered = deepcopy(self.orders)
        altered[ni.ANIMAL]["words"]["article/3/2"] = "Other text"
        with self.assertRaises(ValueError):
            ni.transition_clauses(altered)

    def test_reproducibility(self):
        for file, key, build in (("Checked.lean", "proof_sha256", ni.proof),
                                 ("REPORT.md", "report_sha256", ni.report)):
            self.assertEqual(build(self.data), (ni.OUTPUT / file).read_text())
            self.assertEqual(ni.digest(ni.OUTPUT / file), self.data[key])
