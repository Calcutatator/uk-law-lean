import xml.etree.ElementTree as ET
from unittest import TestCase

from audit import amendment_targets as targets

NS = targets.LEG.strip("{}")
ID = "http://www.legislation.gov.uk/id/ukpga/2099/1"


def parse(body):
    root = ET.fromstring(f'<Legislation xmlns="{NS}">{body}</Legislation>')
    return root, {c: p for p in root.iter() for c in p}


def para(n, inner, level=1, ref=None):
    ref = ref or f"schedule/1/paragraph/{n}"
    return f'<P{level} IdURI="{ID}/{ref}"><Pnumber>{n}</Pnumber><P{level}para>{inner}</P{level}para></P{level}>'


class Targets(TestCase):
    reader = targets.Reader({"Police Act 1997": "ukpga/1997/50", "Crime (Scotland) Act 2001": "asp/2001/9"})

    def node(self, root, ref):
        return next(e for e in root.iter() if e.get("IdURI") == f"{ID}/{ref}")

    def test_names_refs_and_unidentified_enactments(self):
        read = self.reader.read
        self.assertEqual(read("In section 93 of the Police Act 1997, omit subsection (2)"),
                         ({"ukpga/1997/50"}, ("section/93",), False))
        self.assertEqual(read("In section 4 of the Widgets Act 1988 (c. 12) insert"), ({"ukpga/1988/12"}, ("section/4",), False))
        self.assertTrue(read("In section 4 of the Widgets Act 1988 insert")[2])
        self.assertTrue(read("In section 12 of that Act, at the end insert")[2])
        self.assertTrue(read("In section 5 of ITA 2007 omit subsection (3)")[2])
        self.assertEqual(read("Omit subsection (2) (meaning in Act of the term)"), (set(), (), False))
        self.assertEqual(read("In Part II, in Schedule 3, in paragraph 4 omit it"), (set(), ("schedule/3",), False))
        self.assertEqual(read("In section 5 of, and Schedule 2 to, the Police Act 1997 (which amends section 9) omit it")[1],
                         ("schedule/2", "section/5"))
        self.assertTrue(targets.OPERATIVE.search("in subsection (1), for “a” substitute “b”"))
        self.assertTrue(targets.OPERATIVE.search("Section 4 is repealed."))
        self.assertEqual(read("Sections 146(4) and 147(3) of the Police Act 1997 are repealed")[1], ("section/146", "section/147"))
        self.assertEqual(read("In sections 3 to 5 of the Police Act 1997 omit it")[1], ("section/3", "section/4", "section/5"))
        self.assertTrue(read("In sections 5A to 5C of the Police Act 1997 omit it")[2])
        self.assertTrue(targets.MODIFIES.search("regulation 116(1) has effect as if for “a” there were substituted “b”"))
        self.assertFalse(targets.OPERATIVE.search("power in the case of the commencement of the repeal of provision"))

    def test_context_is_inherited_only_from_an_unbroken_opening(self):
        root, parent = parse(
            '<Schedule IdURI="%s/schedule/1"><ScheduleBody>' % ID
            + para(1, "<Text>The Police Act 1997 is amended as follows.</Text>")
            + para(2, "<Text>In section 93—</Text>" + para("a", "<Text>omit “x”, and</Text>", 3, "schedule/1/paragraph/2/a"))
            + para(3, "<Text>In section 7 of the Crime (Scotland) Act 2001 omit subsection (1).</Text>")
            + para(4, "<Text>Omit section 94.</Text>")
            + "</ScheduleBody></Schedule>")
        resolve = lambda ref: self.reader.resolve(self.node(root, ref), parent)
        self.assertEqual(resolve("schedule/1/paragraph/2/a"), (({"ukpga/1997/50"}, ("section/93",)), "lead"))
        self.assertEqual(resolve("schedule/1/paragraph/3"), (({"asp/2001/9"}, ("section/7",)), "own"))
        self.assertEqual(resolve("schedule/1/paragraph/4"), (None, "earlierNamesAnother"))

    def test_headings_and_quoted_words(self):
        root, parent = parse(
            '<Schedule IdURI="%s/schedule/1"><ScheduleBody><P1group><Title>Police Act 1997</Title>' % ID
            + para(5, "<Text>After section 93 insert—</Text><BlockAmendment><Text>The Secretary of State and the "
                      "Crime (Scotland) Act 2001</Text></BlockAmendment>")
            + "</P1group><P1group><Title>Obscure Act 1950</Title>" + para(6, "<Text>Omit section 2.</Text>")
            + "</P1group></ScheduleBody></Schedule>")
        resolve = lambda ref: self.reader.resolve(self.node(root, ref), parent)
        self.assertEqual(resolve("schedule/1/paragraph/5"), (({"ukpga/1997/50"}, ("section/93",)), "heading"))
        self.assertEqual(resolve("schedule/1/paragraph/6"), (None, "headingUnknown"))

    def test_extent_needs_one_published_label(self):
        extents = targets.Extents(None, {})
        extents.cache["ukpga/1997/50"] = {"": {"E+W", "S"}, "ukpga/1997/50/section/93": {"E+W"},
                                          "ukpga/1997/50/part/3": {"E+W", "S"}}
        extents.cache["asp/2001/9"] = {"": {"S"}}
        self.assertEqual(extents.of("ukpga/1997/50", ("section/93",)), {"england", "wales"})
        self.assertIsNone(extents.of("ukpga/1997/50", ("part/3",)))
        self.assertIsNone(extents.of("ukpga/1997/50", ()))
        self.assertIsNone(extents.of("ukpga/1997/50", ("section/999",)))
        self.assertEqual(extents.of("asp/2001/9", ("section/7",)), {"scotland"})
        self.assertIsNone(extents.of("ukpga/1950/1", ()))
        extents.cache["ukpga/1995/46"] = {"": {"E+W+S+N.I.", "S", "E+W+S"}, "ukpga/1995/46/section/1": {"E+W+S+N.I."},
                                          "ukpga/1995/46/section/2": {"S"}, "ukpga/1995/46/section/3": {"E+W+S"}}
        self.assertIsNone(extents.of("ukpga/1995/46", ("section/1",)))
        self.assertEqual(extents.of("ukpga/1995/46", ("section/2",)), {"scotland"})
        self.assertIsNone(extents.of("ukpga/1995/46", ("section/3",)))
        self.assertIsNone(extents.of("ukpga/1995/46", ("section/2", "section/3")))
        self.assertIsNone(targets.territories("E+W+EU"))

    def test_number_lists(self):
        self.assertEqual(targets.numbers("113 and 114, "), {"113", "114"})
        self.assertEqual(targets.numbers("3, 5 to 7 and 9A"), {"3", "5", "6", "7", "9A"})
        self.assertEqual(targets.numbers("66(3) to"), {"66"})
        self.assertIsNone(targets.numbers("5A to 5C"))
