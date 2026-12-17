import gzip
import json
from hashlib import sha256
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import environment_extent_2021 as env


class EnvironmentExtentTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((env.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(env.LEDGER) as stream:
            cls.rows = [json.loads(line) for line in stream if env.PATH.encode() in line]

    def test_scotland_is_the_only_change(self):
        change = env.decision(self.rows)
        self.assertEqual(self.data["decisions"], [change])
        self.assertEqual(change["act"], "ukpga/2021/30")
        self.assertEqual(change["path"], "ukpga/2021/30/section/56")
        self.assertEqual(change["territory"], "scotland")
        self.assertEqual(change["prior"], ["noWholeAuthorityLocated"])
        self.assertEqual(change["start"], ["outsidePublishedExtent"])
        self.assertEqual(change["ordinary"], change["start"])
        self.assertIs(change["reported_later_effects"], True)
        checks = {}
        env.annual(checks)
        for key, value in checks.items():
            self.assertEqual(self.data[key], value)

    def test_prior_identity_territorial_authorities_and_warning_are_required(self):
        for territory, fields in (
            ("scotland", {"path": env.PATH + "/1"}),
            ("scotland", {"whole_days": [env.EW]}),
            ("scotland", {"remainder_days": [env.NI]}),
            ("scotland", {"reported_later_effects": False}),
            ("scotland", {"extent_reading": "unresolvedExtent"}),
            ("scotland", {"start": ["extentUnresolved"]}),
            ("northernIreland", {"start": ["wholeStarted", env.EW]}),
            ("wales", {"whole_days": [env.NI]}),
            ("england", {"territory": "wales"}),
        ):
            with self.subTest(territory=territory, fields=fields), self.assertRaises(ValueError):
                env.decision([r | fields if r["territory"] == territory else r for r in self.rows])
        with self.assertRaises(ValueError):
            env.decision(self.rows + [self.rows[0]])

    def test_narrower_target_extent_must_be_consistent(self):
        root = ET.fromstring(
            '<root RestrictExtent="E+W+S+N.I."><part RestrictExtent="E+W+N.I."><node id="a"/></part></root>'
        )
        self.assertEqual(env.extent(root, "a"), "E+W+N.I.")
        root.set("RestrictExtent", "E+W")
        with self.assertRaises(ValueError):
            env.extent(root, "a")

    def test_same_target_at_each_territorial_stage_and_snapshot(self):
        targets = self.data["target_editions"]
        self.assertEqual(
            [x["edition"] for x in targets], ["enacted", "2021-11-09", "2022-01-09", "2022-02-28", "2026-12-11"]
        )
        self.assertEqual([x["paragraph_matches_insertion"] for x in targets], [False, False, True, True, True])
        self.assertEqual({x["schedule_extent"] for x in targets[1:]}, {"E+W+N.I."})
        self.assertEqual(self.data["published_owner_extent"], "E+W+S+N.I.")
        self.assertEqual(self.data["effects"]["stages"], [["2022-01-09", "for E.W."], ["2022-02-28", "for N.I."]])
        self.assertNotIn(56, [v for group in self.data["part3_exceptions"].values() for v in group])

    def test_sources_and_proof_reproduce(self):
        self.assertEqual(
            sha256(json.dumps(self.data["sources"], sort_keys=True).encode()).hexdigest(), env.MATERIAL
        )
        self.assertEqual(env.proof(self.data), (env.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(env.report(self.data), (env.OUTPUT / "REPORT.md").read_text())
        for name, value in self.data["outputs"].items():
            self.assertEqual(env.digest(env.OUTPUT / name), value)
        self.assertIsNone(self.data["in_force_denominator"])
