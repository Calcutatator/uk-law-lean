"""Date open provisions from the commencement instrument clause that the changes feed points to.

The feed only says where to look. A date is taken only when the instrument's own words, at that clause, bring the
whole provision into force on one stated day with nothing left unread."""
import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import amendment_targets as targets
from . import territory_reopenings as reopen
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources
from .tax_parts import evidence

tp = reopen.tp
ROOT = tp.span.ROOT
BASE = reopen.OUTPUT
OUTPUT = ROOT / "order-clauses"
SELF = Path("audit/order_clauses.py")
LEDGER = "resolutions.jsonl.gz"
OPEN = "noWholeAuthorityLocated"
INSTRUMENTS = {"uksi": None, "ukci": None, "wsi": "wales", "ssi": "scotland", "nisr": "northernIreland"}
DEVOLVED = {"wsi": {"anaw", "asc", "mwa"}, "ssi": {"asp"}, "nisr": {"nia"}}
MONTHS = ("January", "February", "March", "April", "May", "June", "July", "August", "September", "October",
          "November", "December")
DATE = re.compile(rf"\b(\d{{1,2}})(?:st|nd|rd|th)?\s*({'|'.join(MONTHS)})\s*(\d{{4}})\b")
MADE = re.compile(r"\bthe (?:(\d+)(?:st|nd|rd|th) )?day after (?:the day on which )?(?:these Regulations are|this Order is) made\b",
                  re.I)
ALREADY = re.compile(r",?\s*\b(?:(?:in )?so far as|insofar as|to the extent(?: that)?)"
                     r"(?: it is| they are| that provision is| those provisions are)? not already"
                     r"(?: in force| in operation| commenced)(?: on that date)?"
                     r"(?: as a result of section \d+[A-Z]*(?:\(\d+\))* of the Act| \(see section \d+[A-Z]*(?:\(\d+\))*\)(?: of the Act)?\)?)?"
                     r"\b,?|,?\s*\bfor all remaining purposes\b,?",
                     re.I)
RESTRICT = re.compile(r"\b(so far|except|other than|relat\w+|only|purposes?|extent|but|apart|not|save|subject|applies"
                      r"|applying|respect|cases?|insofar|where|when|if|until|unless)\b", re.I)
BOUNDING = re.compile(
    r",?\s*\b(?:that (?:are|is) not (?:already|yet) in (?:force|operation)"
    r"|(?:to the extent )?that (?:it )?has not been commenced before(?= \d)"
    r"|(?:in )?so far as (?:it is |they are )?not (?:yet |then )?in (?:force|operation)"
    r"|for (?:all )?(?:remaining|other) purposes)\b,?", re.I)
EXCEPT = re.compile(r",?\s*\b(?:except(?: for)?|other than|with the exception of|excluding|apart from)\s+", re.I)
LIMITS = re.compile(r"\b(so far|except|other than|only|extent|but|apart|save|insofar|until|unless|different)\b", re.I)
OPENS = re.compile(r"(?:and |or )?(?:relat\w+|for (?:the|all|certain|some|any)? ?purposes?|not|subject|applies|applying|in respect|"
                   r"in (?:the )?cases?|in relation|as it|as they|in its|in their|where|when|if|which|being|to be|with)\b", re.I)
SHORT = r"\((?:\d+[A-Z]*|[a-z]{1,2}|[ivxl]+)\)"
NUMBER = rf"\d+[A-Z]*(?:{SHORT})*"
LIST = rf"((?:{NUMBER}|to|and|,|\s)+)"
PARAGRAPHS = re.compile(rf"\bparagraphs? {LIST}of (?:[Ss]chedule (\d+[A-Z]*)|(the [Ss]chedule))")
REFS = (("section", re.compile(rf"\b[Ss]ections? {LIST}")), ("schedule", re.compile(rf"\b[Ss]chedules? {LIST}")),
        ("part", re.compile(rf"\bParts? {LIST}")))
GENERAL_DAY = re.compile(
    r"This Act comes into force on (\d{1,2} \w+ \d{4})(?: and has effect— (?:[a-c] for [a-z ]+ tax purposes, for "
    r"(?:accounting periods ending on or after that day|the tax year \d{4}-\d{2} and subsequent tax years|"
    r"chargeable periods beginning on or after \d{1,2} \w+ \d{4})(?:, and|,| and)? ?)+\.?"
    r"|, immediately after section \d+ of the [A-Z][A-Za-z ,()-]+ Act \d{4}(?: \([^()]*\))?\.)$")
GENERAL_REST = (
    re.compile(r"Subsection \(1\) does not apply to the following provisions \(which therefore come into force on the day on "
               r"which this Act is passed\)—"),
    re.compile(r"Subsection \(1\) is subject to Schedule \d+\.$"),
    re.compile(r"The reference in subsection \(1\)\(a\) to corporation tax includes amounts due or chargeable as if they were "
               r"corporation tax\.$"),
)
SUBJECT = re.compile(r"This Act comes into force ?,? ?\(?(?:subject to|except as (?:provided|mentioned) (?:by|in)|but this "
                     r"is subject to) subsections? \(\d+\)(?: (?:and|to) \(\d+\))?\)?\.?")
HARMLESS = re.compile(r"(?:Different days may be appointed|Regulations under (?:this section|subsection \(\d+\))|"
                      r"The power to make regulations under (?:this section|subsection \(\d+\))|This Act may be cited|"
                      r"The Secretary of State may by regulations make transitional|This Act extends)(?!\w)[^;]*$")
UNNAMED = re.compile(r"\bany (?:other )?provisions?\b|\bso far as\b|\bto the extent\b|\bprovisions? (?:which|that)\b|"
                     r"\bChapter\b|\bamendments?\b|\brepeals?\b", re.I)
WIDER = re.compile(r"\b(?:this|that) (?:Act|Part|Chapter)\b[^.]{0,80}\bcom(?:e|es|ing) into (?:force|operation)|"
                   r"\bcom(?:e|es|ing) into (?:force|operation)\b[^.]{0,200}\b(?:Part|Chapter)\b", re.I)
SAYS_WHEN = re.compile(r"com(?:e|es|ing) into (?:force|operation)|appointed day|such day as|commencement|"
                       r"ha(?:s|ve) effect (?:in relation to|for|from|on|as)|shall have effect|\bappoint", re.I)
INNER = re.compile(r"\bPart (\w+) of (?:[Ss]chedule (\d+[A-Z]*)|the [Ss]chedule)")
SOLE = re.compile(r"\bthe [Ss]chedule\b")
ALLOWED = set("the day days appointed for coming into force operation of following provisions provision is are come "
              "comes will shall on and to this these as hereby be act measure a an in which that say sections any all those "
              "date".split())
HEADING = re.compile(r"\b(?:commencement|coming|into|force|operation|short|title|citation|extent|and|interpretation|"
                     r"application|transitional|transitory|provisions?|savings?|etc|final|general|repeals?|consequential|"
                     r"amendments?|minor|supplementary|of|this|act)\b|[,.;:()]", re.I)
PARTIAL = re.compile(r"\bso far as\b|\bin so far as\b|\bfor the purposes?\b|\bto the extent\b|\binsofar\b", re.I)
POSITIVE = ("wholeStarted", "fullyStartedBy")


def under(path, root):
    return path == root or path.startswith(root + "/")


def day_of(match):
    return date(int(match.group(3)), MONTHS.index(match.group(2)) + 1, int(match.group(1))).isoformat()


def strip_brackets(text):
    """Remove descriptive brackets, keeping provision designators. None if a bracket restricts what is commenced."""
    bound = False
    while True:
        found = [m for m in re.finditer(r"\([^()]*\)", text) if not re.fullmatch(SHORT, m.group(0))]
        if not found:
            return text, bound
        for m in found:
            inner = m.group(0)[1:-1]
            if ALREADY.fullmatch(inner.strip()) or ALREADY.fullmatch(", " + inner.strip()):
                bound = True
            elif (LIMITS.search(inner) or OPENS.match(inner.strip())) and not re.fullmatch(r"see [^()]*", inner.strip()):
                return None, bound
        text = re.sub(r"\((?!(?:\d+[A-Z]*|[a-z]{1,2}|[ivxl]+)\))[^()]*\)", " ", text)


def tokens(listing):
    return re.findall(rf"{NUMBER}|to|and", listing)


class Act:
    """The enacted structure of one Act: its addresses in document order and its commencement wording."""

    def __init__(self, act, doc):
        self.act, self.digest = act, doc.digest
        self.root, self.parent = doc.root, {c: p for p in doc.root.iter() for c in p}
        self.text, self.whole, self.silent = None, False, None
        self.rule, self.free = False, set()
        self.assent = next((e.get("Date") for e in doc.root.iter() if e.tag.endswith("}EnactmentDate")), None)
        self.clauses = []
        self.before = evidence(doc, act)
        self.order = list(self.before)
        self.title = targets.squash(next((e.text for e in doc.root.iter("{http://purl.org/dc/elements/1.1/}title")
                                          if e.text), "")).rstrip(".")
        self.parts = {}
        for part in doc.root.iter(LEG + "Part"):
            uri = part.get("IdURI", "")
            if f"/id/{act}/part/" in uri and "/schedule/" not in uri:
                self.parts[uri.split("/part/")[1]] = {
                    "/".join(e.get("IdURI").split("/id/")[1].rstrip("/").split("/")[:5]) for e in part.iter(LEG + "P1")
                    if e.get("IdURI", "").startswith(f"http://www.legislation.gov.uk/id/{act}/section/")}
        self.inner = {}
        for part in doc.root.iter(LEG + "Part"):
            found = re.search(rf"/id/{re.escape(act)}/schedule(?:/(\w+))?/part/(\w+)$", part.get("IdURI", ""))
            if found:
                self.inner[found.group(1) or "", found.group(2)] = sorted({
                    q for e in part.iter(LEG + "P1") if "/paragraph/" in e.get("IdURI", "")
                    for q in ["/".join(e.get("IdURI").split("/id/")[1].rstrip("/").split("/")[:7 if found.group(1) else 6])]
                    if q in self.before})
        words = []
        for group in doc.root.iter(LEG + "P1group"):
            title = group.find(LEG + "Title")
            if title is not None and re.search(r"commencement|coming into force|coming into operation",
                                               "".join(title.itertext()), re.I):
                words.append(" ".join(group.itertext()))
        self.staged = None if not words else bool(PARTIAL.search(" ".join(words)))
        # Provisions whose commencement the Act itself divides by purpose, function or area.
        self.split, self.unread = set(), False
        for group in doc.root.iter(LEG + "P1group"):
            title = group.find(LEG + "Title")
            heading = "".join(title.itertext()) if title is not None else ""
            starts = (re.search(r"\bcommencement\b|\bcoming into force\b|\bcoming into operation\b", heading, re.I)
                      and not re.sub(HEADING, "", heading).strip()
                      and all("/section/" in n.get("IdURI", "") for n in group.iter() if targets.is_prov(n)))
            if starts:
                self.clauses += [n for n in group.iter() if targets.is_prov(n)]
                for node in group.iter():
                    if targets.is_prov(node) and PARTIAL.search(targets.own(node)[0]):
                        named = self.tops(targets.own(node)[0]) or self.tops(" ".join(node.itertext()))
                        self.unread |= named is None
                        self.split |= named or set()
            # Sections and Schedules of which the extent section singles out a part.
            if re.search(r"\bextent\b", heading, re.I):
                self.split |= self.tops(" ".join(group.itertext()), parts_only=True) or set()
        self.amending = reopen.amending(self.before, act)

    def starts(self):
        """Readings of the Act's own commencement clauses, and the sections and Schedules its unread clauses name."""
        if self.text is None:
            read_ok, contested, blocked = [], set(), False
            for node in self.clauses:
                if any(k is not node and targets.is_prov(k) for k in node.iter()):
                    continue
                found, _ = read(self, node, self.parent, "", None, own=True)
                if found:
                    read_ok.append((node.get("IdURI").split("/id/")[1].rstrip("/"), found))
                else:
                    named = self.tops(" ".join(chain(node, self.parent)))
                    blocked |= named is None
                    contested |= named or set()
            self.text = (read_ok, contested, blocked)
        return self.text

    def general(self):
        """(day, clause) where one section starts the whole Act on a stated day, any exception starting on passing."""
        tops = [n for n in self.clauses if n.tag == LEG + "P1"]
        if len(tops) != 1 or not self.assent:
            return None
        parts = [n for n in tops[0] .iter() if n.tag == LEG + "P2"] or tops
        texts = [re.sub(r"^\w+ ", "", targets.squash(" ".join(n.itertext()))) for n in parts]
        first = GENERAL_DAY.match(texts[0])
        if not first or any(not any(p.match(t) for p in GENERAL_REST) for t in texts[1:]):
            return None
        day = day_of(DATE.search(first.group(1)))
        return (day, parts[0].get("IdURI").split("/id/")[1].rstrip("/")) if day >= self.assent else None

    def subject(self):
        """(day, clause, excluded) where "This Act comes into force on [day], subject to subsection (N)" and the
        rest of the one commencement section names every provision it treats differently."""
        tops = [n for n in self.clauses if n.tag == LEG + "P1"]
        if len(tops) != 1 or not self.assent:
            return None
        parts = [n for n in tops[0].iter() if n.tag == LEG + "P2"]
        texts = [re.sub(r"^\w+ ", "", targets.squash(" ".join(n.itertext()))) for n in parts]
        lead = next((i for i, t in enumerate(texts) if t.startswith("This Act comes into force ")), None)
        if lead is None or len(parts) < 2:
            return None
        said = re.sub(r"\bthat on which it is passed\b", "the day on which this Act is passed", texts[lead])
        said = re.sub(r"\bon which it is passed\b", "on which this Act is passed", said)
        rest, days = own_day(said, self.assent)
        rest = re.sub(r"\s+([.,)])", r"\1", rest)
        fixed = {day_of(m) for m in DATE.finditer(rest)}
        days = (days or set()) | fixed
        rest = DATE.sub(" ", rest)
        if len(days) != 1 or not SUBJECT.fullmatch(re.sub(r"\s+", " ", rest).strip()):
            return None
        excluded = set()
        for i, text in enumerate(texts):
            if i == lead or HARMLESS.match(text):
                continue
            named = self.tops(text)
            for m in re.finditer(r"(?<!of )\bParts? ((?:\d+[A-Z]*(?:, | and | to )?)+)(?! of (?:[Ss]chedule|the [Ss]chedule))", text):
                toks = tokens(m.group(1))
                if "to" in toks or any(t not in self.parts for t in toks if t != "and"):
                    return None
                named |= {q for t in toks if t != "and" for q in self.parts[t]}
            if not named or UNNAMED.search(text):
                return None
            excluded |= named
        day = days.pop()
        return (day, parts[lead].get("IdURI").split("/id/")[1].rstrip("/"), excluded) if day >= self.assent else None

    def unprovided(self):
        """Sections and Schedules of an Act with no commencement section that no commencement wording touches.
        Interpretation Act 1978, section 4(b), starts these at the beginning of the day of Royal Assent."""
        if self.clauses or not self.assent or not self.act.startswith("ukpga/"):
            return set()
        units, blocked = {}, set()
        for path in self.order:
            bits = path.split("/")
            if bits[3] == "section" and len(bits) == 5 or bits[3] == "schedule" and len(bits) == (5 if bits[4:] else 4):
                units[path] = ""
        if f"{self.act}/schedule" in units and any(u.startswith(f"{self.act}/schedule/") for u in units):
            return set()
        for node in self.root.iter():
            uri = node.get("IdURI", "") if targets.is_prov(node) or node.tag == LEG + "Schedule" else ""
            path = uri.split("/id/")[-1].rstrip("/")
            if path in units:
                units[path] = targets.squash(" ".join(node.itertext()))
        for unit, text in units.items():
            if not text:
                return set()
            if SAYS_WHEN.search(text):
                named = self.tops(text)
                if named is None or WIDER.search(text):
                    return set()
                blocked |= named | {unit}
        return {u for u in units if u not in blocked}

    def cover(self, path):
        """(day, clause, bound) when exactly one day is fixed for the address by the Act's own clauses."""
        read_ok, contested, blocked = self.starts()
        if self.whole is False:
            self.whole = self.general()
        if self.whole:
            return (*self.whole, True)
        top = "/".join(path.split("/")[:5]) if path.split("/")[4:5] != ["paragraph"] else "/".join(path.split("/")[:4])
        if self.rule is False:
            self.rule = self.subject()
            self.free = self.unprovided()
        if self.rule and top not in self.rule[2] and top.split("/")[3] in ("section", "schedule"):
            return self.rule[0], self.rule[1], True
        if top in self.free:
            return self.assent, "ukpga/1978/30/section/4/b", False
        if self.act.startswith("ukpga/") and self.assent and not self.clauses:
            if self.silent is None:
                self.silent = not SAYS_WHEN.search(targets.squash(" ".join(self.root.itertext())))
            if self.silent:
                # Interpretation Act 1978, section 4(b): an Act making no provision starts on the day of Royal Assent.
                return self.assent, "ukpga/1978/30/section/4/b", False
        if blocked:
            return "actClauseUnread"
        hits = [(clause, found) for clause, found in read_ok if any(under(path, r) for r in found[1])]
        if any(under(path, x) or under(x, path) for _, found in hits for x in found[3]):
            return "actClausesCompete"
        if not hits:
            return "noFeedStageOrActClause"
        top = "/".join(path.split("/")[:5]) if path.split("/")[4:5] != ["paragraph"] else "/".join(path.split("/")[:4])
        if top in contested or len({found[0] for _, found in hits}) != 1:
            return "actClausesCompete"
        return hits[0][1][0], hits[0][0], any(found[2] for _, found in hits)

    def tops(self, text, parts_only=False):
        """Sections and Schedules named in a passage, or only those of which a part is named. None if unread."""
        found = set()
        for m in PARAGRAPHS.finditer(text):
            found.add(f"{self.act}/schedule/{m.group(2)}" if m.group(2) else f"{self.act}/schedule")
        for m in re.finditer(r"\bPart \w+ of (?:[Ss]chedule (\d+[A-Z]*)|the [Ss]chedule)", text):
            found.add(f"{self.act}/schedule/{m.group(1)}" if m.group(1) else f"{self.act}/schedule")
        for kind, pattern in REFS[:2]:
            for m in pattern.finditer(PARAGRAPHS.sub(" ", text)):
                toks = tokens(m.group(1))
                for i, tok in enumerate(toks):
                    if tok in ("to", "and"):
                        if tok == "to" and not parts_only and 0 < i < len(toks) - 1:
                            span = self.span(f"{self.act}/{kind}", toks[i - 1].split("(")[0], toks[i + 1].split("(")[0])
                            if span is None:
                                return None
                            found |= set(span)
                    elif "(" in tok or not parts_only:
                        found.add(f"{self.act}/{kind}/{tok.split('(')[0]}")
        if not parts_only and SOLE.search(text):
            found.add(f"{self.act}/schedule")
        return found

    def span(self, prefix, first, last):
        """Top-level addresses under prefix from first to last in the enacted order."""
        depth = prefix.count("/") + 1
        line = [p for p in self.order if p.startswith(prefix + "/") and p.count("/") == depth]
        a, b = f"{prefix}/{first}", f"{prefix}/{last}"
        if a not in line or b not in line or line.index(a) >= line.index(b):
            return None
        return line[line.index(a): line.index(b) + 1]

    def expand(self, prefix, listing):
        """Addresses named by a list such as '19 and 30 to 38' or '5(1)(a)'. None when any part is unread."""
        found, toks = [], tokens(listing)
        while toks and toks[-1] == "and":  # "section 113 and Schedule 9"
            toks.pop()
        if not toks or toks[0] in ("to", "and") or toks[-1] in ("to", "and"):
            return None
        for i, tok in enumerate(toks):
            if tok == "and" or (i and toks[i - 1] == "to"):
                continue
            if tok == "to":
                if "(" in toks[i - 1] or "(" in toks[i + 1]:
                    return None
                span = self.span(prefix, toks[i - 1], toks[i + 1])
                if span is None:
                    return None
                found += span
                continue
            path = prefix + "/" + "/".join(re.findall(r"\w+", tok))
            if path not in self.before:
                return None
            found.append(path)
        return found

    def roots(self, text):
        """(addresses named, words left over) for a list of provisions of this Act."""
        out, act = [], self.act

        def take(found):
            nonlocal ok
            if found is None:
                ok = False
            else:
                out.extend(found)
            return " "

        ok = True
        text = PARAGRAPHS.sub(lambda m: take(self.expand(
            f"{act}/schedule/{m.group(2)}/paragraph" if m.group(2) else f"{act}/schedule/paragraph", m.group(1))), text)
        text = INNER.sub(lambda m: take(self.inner.get((m.group(2) or "", m.group(1))) or None), text)
        if re.search(r"\bof (?:the )?[Ss]chedule|\b(?:Chapter|chapter)s? \w+ of\b", text):
            return None, text
        for kind, pattern in REFS:
            if kind == "part":
                def part(m):
                    toks = tokens(m.group(1))
                    if "to" in toks or any(t not in self.parts for t in toks if t != "and"):
                        return take(None)
                    return take([p for t in toks if t != "and" for p in sorted(self.parts[t])])
                text = pattern.sub(part, text)
            else:
                text = pattern.sub(lambda m, kind=kind: take(self.expand(f"{act}/{kind}", m.group(1))), text)
        if SOLE.search(text):
            text = SOLE.sub(lambda m: take([f"{act}/schedule"] if f"{act}/schedule" in self.before else None), text)
        return (out if ok else None), text


def chain(node, parent):
    """The clause's own words and those of each provision above it, innermost first."""
    words, x = [], node
    while x is not None:
        if targets.is_prov(x):
            words.append(targets.squash(targets.own(x)[0]))
        x = parent.get(x)
    return words


def defined(doc_text, heading, term, title):
    """The instrument defines the term as this Act, or is titled as commencing it and defines the term nowhere."""
    quoted = rf"[“\"]\s*{re.escape(term)}\s*[”\"]"
    if re.search(rf"{quoted}(?:\s*\([^()]*\))?\s*means\s+the\s+{re.escape(title)}(?![\w(])", doc_text):
        return True
    year = re.search(r"\d{4}", term)
    return (not re.search(quoted, doc_text) and heading.startswith(f"The {title} (Commencement")
            and (year is None or title.endswith(year.group(0))))


PASSED = r"(?:the day on which (?:this Act|it) (?:is passed|receives Royal Assent)|the day (?:this Act|it) is passed|Royal Assent)"
COUNT = {w: i for i, w in enumerate("one two three four five six seven eight nine ten eleven twelve".split(), 1)}
OWN_DAYS = (
    (re.compile(rf"\bat the end of (?:the period of )?(\w+) (days?|months?) beginning with {PASSED}\b", re.I), "period"),
    (re.compile(rf"\b(?:on )?the day after {PASSED}\b", re.I), 1),
    (re.compile(rf"\bon (?=the day)(?!the day after){PASSED}\b", re.I), 0),
)


def own_day(text, assent):
    """The day an Act's own clause fixes by reference to its passing, with that wording removed."""
    days = set()
    for pattern, kind in OWN_DAYS:
        for m in pattern.finditer(text):
            start = date.fromisoformat(assent)
            if kind == "period":
                n = int(m.group(1)) if m.group(1).isdigit() else COUNT.get(m.group(1).lower())
                if n is None:
                    return text, None
                if m.group(2).startswith("day"):
                    start += timedelta(days=n)
                else:
                    months = start.month - 1 + n
                    try:
                        start = start.replace(year=start.year + months // 12, month=months % 12 + 1)
                    except ValueError:
                        return text, None
            else:
                start += timedelta(days=kind)
            days.add(start.isoformat())
        text = pattern.sub(" ", text)
    return text, days


EXTENT = re.compile(r"\b(?:These Regulations|This Order|These Rules)\s+(?:extends?|appl(?:y|ies))\b[^.]*\.")
NAMES = {"England": "england", "Wales": "wales", "Scotland": "scotland", "Northern Ireland": "northernIreland"}


def reach(doc_text):
    """Territories the instrument says it extends or applies to. None means it does not say. False means the
    statement is divided between clauses or purposes and is not read."""
    limits = [m.group(0) for m in re.finditer(r"[^.]*\b(?:extends?|appl(?:y|ies))\b[^.]*\b(?:only|in relation to)\b[^.]*\.",
                                             doc_text)] + EXTENT.findall(doc_text)
    allowed = None
    for sentence in limits:
        if not EXTENT.fullmatch(sentence.strip()) or re.search(
                r"\b(regulations? \d|articles? \d|paragraph|purposes?|except|subject|so far|but)\b", sentence):
            return False
        named = {v for k, v in NAMES.items() if k in sentence} | (
            {"england", "wales", "scotland", "northernIreland"} if "United Kingdom" in sentence else set())
        if "Great Britain" in sentence:
            named |= {"england", "wales", "scotland"}
        if not named:
            return False
        allowed = named if allowed is None else allowed & named
    return allowed


def read(act, node, parent, doc_text, made, heading="", own=False):
    """(day, addresses, bound) that the clause brings wholly into force, or (None, reason)."""
    if any(k is not node and targets.is_prov(k) for k in node.iter()):
        return None, "clauseHasParts"
    words = chain(node, parent)
    if not words or not words[0]:
        return None, "noWords"
    item, lead = words[0], " ".join(reversed(words[1:]))
    here = re.search(r"/section/(\w+)", node.get("IdURI", "")) if own else None
    if here:
        item, lead = (re.sub(r"\b[Tt]his section\b", f"section {here.group(1)}", t) for t in (item, lead))
        inside = [n for n, members in act.parts.items() if f"{act.act}/section/{here.group(1)}" in members]
        if len(inside) == 1:
            item, lead = (re.sub(r"\b[Tt]his Part\b", f"Part {inside[0]}", t) for t in (item, lead))
    # Signposts and references to transitional provisions do not limit what is commenced.
    item, lead = (re.sub(r",? ?\bsubject to the (?:transitional|saving|transitory)(?:,? (?:and |or )?(?:transitional|saving|savings|"
                         r"transitory))* provisions? (?:in|of|made by) (?:articles?|regulations?) \d+[A-Z]*"
                         r"(?:(?:,| and| to) \d+[A-Z]*)*,?", " ", t) for t in (item, lead))
    lead = re.sub(r"\b[Ii]n Part \d+[A-Z]*(?: \([^()]*\))?\s*—", " ", lead)
    whole = (lead + " " + item).strip()
    named = bool(act.title) and act.title in whole
    if named:
        whole, item = whole.replace(act.title, " ACTNAMED "), item.replace(act.title, " ACTNAMED ")
    whole, bound = strip_brackets(whole)
    if whole is None:
        return None, "restrictingBracket"
    listed, _ = strip_brackets(item) if lead else (None, False)
    whole, n = ALREADY.subn(" ", whole)
    whole, more = BOUNDING.subn(" ", whole)
    bound = bound or bool(n) or bool(more)
    days = {day_of(m) for m in DATE.finditer(whole)}
    whole = re.sub(r"\bon that date\b", " ", DATE.sub(" ", whole)) if len(days) == 1 else DATE.sub(" ", whole)
    if own:
        if not act.assent:
            return None, "makingDayUnknown"
        whole, found = own_day(whole, act.assent)
        if found is None:
            return None, "noSingleDay"
        days |= found
        named = True
        whole = re.sub(r"\b[Tt]his Act\b", " ", whole)
    if m := MADE.search(whole):
        if not made:
            return None, "makingDayUnknown"
        days.add((date.fromisoformat(made) + timedelta(days=int(m.group(1) or 1))).isoformat())
        whole = MADE.sub(" ", whole)
    if len(days) != 1:
        return None, "noSingleDay"
    whole = whole.replace("ACTNAMED", " ")
    for term in re.findall(r"\bthe (?:\d{4} )?(?:Act|Measure)\b", whole):
        if not defined(doc_text, heading, term, act.title):
            return None, "actNotIdentified"
        whole, named = whole.replace(term, " "), True
    if not named:
        return None, "actNotNamed"
    if not re.search(r"\bcom(?:e|es|ing) into (?:force|operation)\b", whole):
        return None, "noCommencingWords"
    source = BOUNDING.sub(" ", ALREADY.sub(" ", listed)) if listed is not None else whole
    spared = []
    if cut := EXCEPT.search(source):
        # "Part 3 except section 147": the named exceptions are read in full or the clause is left alone.
        tail = source[cut.start():]
        names = source[cut.end():]
        if own:
            names = re.sub(r"\b[Tt]his Act\b", " ", own_day(names, act.assent)[0])
        for text in ("ACTNAMED", *re.findall(r"\bthe (?:\d{4} )?(?:Act|Measure)\b", names)):
            names = names.replace(text, " ")
        spared, rest = act.roots(DATE.sub(" ", MADE.sub(" ", names)))
        if listed is None or not spared or set(re.findall(r"[A-Za-z]+", rest)) - {"and", "of"} or re.search(r"[()\d]", rest):
            return None, "exceptionUnread"
        source = source[:cut.start()]
        cleaned = BOUNDING.sub(" ", ALREADY.sub(" ", whole))
        if tail not in cleaned:
            return None, "exceptionUnread"
        whole = cleaned.replace(tail, " ")
    if own:
        source = re.sub(r"\b[Tt]his Act\b", " ", own_day(source, act.assent)[0])
    for text in ("ACTNAMED", *re.findall(r"\bthe (?:\d{4} )?(?:Act|Measure)\b", source)):
        source = source.replace(text, " ")
    found, rest = act.roots(DATE.sub(" ", MADE.sub(" ", source)))
    if found is None:
        return None, "provisionListUnread"
    if listed is not None:
        left = set(re.findall(r"[A-Za-z]+", rest)) - {"and", "of"}
        if left:
            return None, "itemHasOtherWords"
        if not found:
            return None, "itemNamesNoProvision"
        _, whole = act.roots(whole)
    else:
        whole = rest
        if not found:
            found = [act.act]
    left = {w.lower() for w in re.findall(r"[A-Za-z]+", whole)} - ALLOWED
    if left:
        return None, "otherWords"
    return (days.pop(), found, bound, spared), "read"


REMOVED = re.compile(r"omitted|repealed|revoked|in force date removed|not applied to legislation|substituted|renumbered|"
                     r"inserted|ceased", re.I)
DIRECT = re.compile(r"(art|reg|s)\. (\d+[A-Z]*)((?:\(\w+\))*)")
POINTERS = {"wholly in force", "in force in so far as not already in force"}
LABEL = re.compile(r"(art|reg)\. (\d+[A-Z]*)(?:\(\d+\))*(?:-\(\d+\))? [Ss]ch\.")
TABLE_WORDS = ALLOWED | set("specified listed set out mentioned described column columns table schedule order regulations "
                            "subject paragraph matter subject-matter whose each opposite relation first second third "
                            "one two three hereto below therein those their respectively it".split())


def cells(row):
    return [targets.squash(" ".join(c.itertext())) for c in row if c.tag.endswith(("}td", "}th"))]


def table(act, doc, parent, label, doc_text, made, heading):
    """The whole starts set out in the instrument's one Schedule table: [(day, addresses, bound)], or (None, reason)."""
    found = LABEL.fullmatch(label or "")
    if not found:
        return None, "tableLabelUnread"
    kind = {"art": "article", "reg": "regulation"}[found.group(1)]
    nodes = [e for e in doc.root.iter() if e.tag == LEG + "P1" and e.get("IdURI", "").endswith(f"/{kind}/{found.group(2)}")]
    schedules = [e for e in doc.root.iter(LEG + "Schedule")]
    tables = [e for sch in schedules for e in sch.iter() if e.tag.endswith("}table")]
    if len(nodes) != 1 or len(schedules) != 1 or len(tables) != 1:
        return None, "noSingleTable"
    rows = [cells(r) for r in tables[0].iter() if r.tag.endswith("}tr")]
    rows = [r for r in rows if r]
    if len(rows) < 2:
        return None, "noSingleTable"
    head, width = [c.lower() for c in rows[0]], len(rows[0])
    column = {name: [i for i, c in enumerate(head) if re.search(pattern, c)] for name, pattern in (
        ("provision", r"provision"), ("purpose", r"purpose|extent of commencement"), ("day", r"\bday\b|\bdate\b"))}
    column["provision"] = [i for i in column["provision"] if i not in column["purpose"] + column["day"]]
    if len(column["provision"]) != 1 or len(column["purpose"]) > 1 or len(column["day"]) > 1 or column["provision"][0] != 0:
        return None, "tableColumnsUnread"
    if any(len(r) != width for r in rows):
        return None, "tableRowsUneven"
    # The article: one paragraph applies the table; any other may only confine a row to its stated purpose.
    article = nodes[0]
    parts = [e for e in article.iter() if e.tag == LEG + "P2"] or [article]
    texts = [targets.squash(" ".join(e.itertext())) for e in parts]
    base = [t for t in texts if re.search(r"\b[Ss]chedule\b", t) and not re.search(r"\bpurposes?\b", t)]
    if len(base) != 1:
        return None, "tableArticleUnread"
    for text in texts:
        if text is not base[0] and re.search(r"\bparagraph \(|\b[Ss]chedule\b|\bcolumn\b", text) and not (
                column["purpose"] and re.search(r"\bpurposes?\b", text) and re.search(r"\bcolumn\b", text)
                and not re.search(r"\bexcept|\bsave\b|\bbut\b|\barea|\bunless\b", text)):
            return None, "tableArticleUnread"
    whole = re.sub(r"\((?:the )?subject[- ]matter of which is (?:specified|described|set out|mentioned) in column \d"
                   r"(?: of (?:that|the) (?:table|[Ss]chedule))?\)", " ", base[0])
    named = bool(act.title) and act.title in whole
    whole = whole.replace(act.title, " ") if named else whole
    whole, bound = strip_brackets(whole)
    if whole is None:
        return None, "restrictingBracket"
    whole, n = ALREADY.subn(" ", whole)
    bound = bound or bool(n)
    days = {day_of(m) for m in DATE.finditer(whole)}
    whole = DATE.sub(" ", whole)
    if m := MADE.search(whole):
        if not made:
            return None, "makingDayUnknown"
        days.add((date.fromisoformat(made) + timedelta(days=int(m.group(1) or 1))).isoformat())
        whole = MADE.sub(" ", whole)
    if len(days) != (0 if column["day"] else 1):
        return None, "noSingleDay"
    for term in re.findall(r"\bthe (?:\d{4} )?(?:Act|Measure)\b", whole):
        if not defined(doc_text, heading, term, act.title):
            return None, "actNotIdentified"
        whole, named = whole.replace(term, " "), True
    if not named:
        return None, "actNotNamed"
    if not re.search(r"\bcom(?:e|es|ing) into (?:force|operation)\b", whole):
        return None, "noCommencingWords"
    if {w.lower() for w in re.findall(r"[A-Za-z]+(?:-[a-z]+)?", whole)} - TABLE_WORDS:
        return None, "otherWords"
    out = []
    for row in rows[1:]:
        if column["purpose"] and row[column["purpose"][0]].strip():
            continue
        day = days
        if column["day"]:
            day = {day_of(m) for m in DATE.finditer(row[column["day"][0]])}
            if len(day) != 1 or DATE.sub(" ", row[column["day"][0]]).strip(" .,"):
                continue
        item = row[0].replace(act.title, " ") if act.title else row[0]
        for term in re.findall(r"\bthe (?:\d{4} )?(?:Act|Measure)\b", item):
            item = item.replace(term, " ")
        item, limited = strip_brackets(item)
        if item is None:
            continue
        item, n = ALREADY.subn(" ", item)
        names, rest = act.roots(item)
        if not names or set(re.findall(r"[A-Za-z]+", rest)) - {"and", "of"}:
            continue
        out.append((next(iter(day)), names, bound or limited or bool(n)))
    return (out, "read") if out else (None, "tableRowsUnread")


BACK = re.compile(r"\b(?:articles?|regulations?) ((?:\d+[A-Z]*(?:\(\w+\))*|to|and|or|,|\s)+)")
LIMITING = re.compile(r"\bnothing in\b|\b(?:does|do|shall|is|are) not\b|\bsubject to\b|\bexcept\b|\bonly\b|\bsave\b"
                      r"|\bhas effect\b|\bhave effect\b|\bcontinues? to\b|\bdespite\b|\bnotwithstanding\b|\buntil\b", re.I)
REWRITES = re.compile(r"\b(?:is|are) (?:repealed|omitted|revoked|amended)\b|\binsert—|\bsubstitute—|\bomit\b")


def siblings(doc):
    """Articles that another article of the instrument limits, and whether the instrument rewrites an enactment.

    A saving such as "Nothing in regulation 2 brings a provision into force for ..." sits apart from the clause it
    limits. An instrument that also repeals or inserts text can start a provision other than the one enacted."""
    tops = {}
    for e in doc.root.iter():
        if targets.is_prov(e) and re.search(r"/(?:article|regulation)/\d+[A-Z]*$", e.get("IdURI") or ""):
            tops[e.get("IdURI").rsplit("/", 1)[1]] = targets.squash(" ".join(e.itertext()))
    limited, rewrites = set(), False
    for number, words in tops.items():
        rewrites |= bool(REWRITES.search(words))
        if LIMITING.search(words):
            for listing in BACK.findall(words):
                named = {re.match(r"\d+[A-Z]*", t).group(0) for t in re.findall(r"\d+[A-Z]*(?:\(\w+\))*", listing)}
                if "to" in listing.split():
                    named = set(tops)
                limited |= named - {number}
    return limited, rewrites


CHANGED = re.compile(r"(?:art|reg)\. (\d+[A-Z]*)(?:\(\w+\))*")


def untouched(capture, clause):
    """No later change recorded on the instrument reaches the clause, its opening articles or the whole instrument."""
    if len(capture) == 3:
        return True
    bits = clause.split("/")
    if len(bits) < 5 or bits[3] not in ("article", "regulation"):
        return len(bits) > 3 and bits[3] == "none"
    for label in capture[3]:
        m = CHANGED.fullmatch(label)
        if not m or m.group(1) in (bits[4], "1", "2"):
            return False
    return True


def stage_files():
    return sorted(p for p in ROOT.glob("primary-20*/**/stages.jsonl.gz") if "territorial-reassessment" not in p.parts
                  and "initial-provisions" not in p.parts)


def provision_files():
    return sorted(p for p in ROOT.glob("primary-20*/**/provisions.jsonl.gz") if "territorial-reassessment" not in p.parts
                  and "initial-provisions" not in p.parts)


def orders():
    """Instruments the annual review captured with no later effect recorded on them."""
    found = {}
    for path in sorted(ROOT.glob("primary-20*/**/coverage.json")):
        if "territorial-reassessment" in path.parts or "initial-provisions" in path.parts:
            continue
        receipt = json.loads(path.read_bytes())
        for act in receipt.get("acts", []) if isinstance(receipt.get("acts"), list) else []:
            for order in act.get("orders", []) if isinstance(act, dict) else []:
                if order.get("status") == "read" and order.get("authority_status") == "noLaterOrderEffectRecorded":
                    found[order["item"]] = (order["order_xml"]["sha256"], order.get("made"), str(path))
                elif (order.get("status") == "read" and order.get("authority_status") == "laterOrderEffectsNeedReview"
                      and order.get("order_change_feed", {}).get("complete") and order.get("later_order_effects")):
                    # Later changes to the instrument are listed in full: a clause none of them touches can be read.
                    found[order["item"]] = (order["order_xml"]["sha256"], order.get("made"), str(path),
                                            tuple(e.get("affected_label") or "" for e in order["later_order_effects"]))
    return found


def derive():
    files = {str(f): digest(f) for f in (SELF, Path("audit/amendment_targets.py"), Path("audit/territory_reopenings.py"),
                                         reopen.RULES, targets.NAMES, targets.SOURCES)}
    base = tp.span.read(BASE / "coverage.json")
    files[str(BASE / "coverage.json")] = digest(BASE / "coverage.json")
    files[str(BASE / "profiles.json.gz")] = digest(BASE / "profiles.json.gz")
    require(base["outputs"]["profiles.json.gz"] == files[str(BASE / "profiles.json.gz")], "Base profiles changed")
    with gzip.open(BASE / "profiles.json.gz") as stream:
        data = json.load(stream)
    open_pairs, editions = defaultdict(set), {}
    for path, idx in data["rows"]:
        for territory, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            result = data["results"][cell]
            if result[0] == OPEN and result[1:3] == ["", "startNeedsReview"] and result[4] == "annual":
                open_pairs[path].add(territory)
    stages = defaultdict(list)
    for path in stage_files():
        files[str(path)] = digest(path)
        with gzip.open(path) as stream:
            for row in map(json.loads, stream):
                if row["claim"].get("path"):
                    record = row["stage_record"]
                    # The Act's own clause that leaves the day to be appointed is not a start.
                    if (record.get("result") == "undatedProspective" and not record.get("day")
                            and under(row["claim"].get("clause") or "", row["act"])):
                        continue
                    marks = row.get("attributes") or {}
                    said = (record.get("attributes") or {}).get("Qualification")
                    if REMOVED.search(f"{marks.get('Comments') or ''} {marks.get('Notes') or ''}"):
                        said = None  # a hedge about repeal or omission is never cleared by reading the clause
                    extra = {"dated": record.get("day"), "said": said}
                    if not row["claim"].get("clause") and marks.get("AffectingURI") and LABEL.fullmatch(
                            marks.get("AffectingProvisions") or ""):
                        item = marks["AffectingURI"].split("/id/")[-1]
                        extra |= {"clause": f"{item}/schedule", "label": marks["AffectingProvisions"]}
                    elif not row["claim"].get("clause") and marks.get("AffectingURI") and (
                            m := DIRECT.fullmatch(marks.get("AffectingProvisions") or "")):
                        # "reg. 2(1)(b)" names one clause; it is read like any other, or found missing.
                        item = marks["AffectingURI"].split("/id/")[-1]
                        kind = {"art": "article", "reg": "regulation", "s": "section"}[m.group(1)]
                        extra["clause"] = "/".join([item, kind, m.group(2), *re.findall(r"\((\w+)\)", m.group(3))])
                    stages[row["claim"]["path"]].append(row["claim"] | extra)
    original, shown = set(), set()
    for path in provision_files():
        files[str(path)] = digest(path)
        with gzip.open(path) as stream:
            for line in stream:
                row = json.loads(line)
                if row.get("in_original"):
                    original.add(row["path"])
                if row.get("edition_reading") == "displayed":
                    shown.add((row["path"], row["territory"]))
    captured = orders()
    sources = OfficialSources(CACHE / "official", offline=True)
    _, _, _, verified, _, _ = reopen.survey()
    acts, docs, readings, reaches, hedges, why = {}, {}, {}, {}, {}, Counter()

    def act_of(name):
        if name not in acts:
            acts[name] = Act(name, sources.document(name, "enacted"))
        return acts[name]

    def reading(act, clause):
        key = act, clause
        if key not in readings:
            item = "/".join(clause.split("/")[:3])
            if item == act:
                statute = act_of(act)
                nodes = [e for e in statute.root.iter() if targets.is_prov(e) and e.get("IdURI").endswith("/id/" + clause)]
                readings[key] = (read(statute, nodes[0], statute.parent, "", None, own=True) if len(nodes) == 1
                                 else (None, "clauseNotFound"))
            elif item.split("/")[0] not in INSTRUMENTS:
                readings[key] = (None, "notAnInstrument")
            elif item not in captured or not untouched(captured[item], clause):
                readings[key] = (None, "instrumentNotReviewed")
            else:
                if item not in docs:
                    doc = sources.document(item, "made")
                    require(doc.digest == captured[item][0], f"Instrument changed at {item}")
                    docs[item] = (doc, {c: p for p in doc.root.iter() for c in p},
                                  targets.squash(" ".join(doc.root.itertext())),
                                  targets.squash(next((e.text for e in doc.root.iter(
                                      "{http://purl.org/dc/elements/1.1/}title") if e.text), "")))
                    reaches[item] = reach(docs[item][2])
                    hedges[item] = siblings(doc)
                doc, parent, text, heading = docs[item]
                nodes = [e for e in doc.root.iter() if targets.is_prov(e) and e.get("IdURI").endswith("/id/" + clause)]
                bits = clause.split("/")
                if hedges[item][1]:
                    readings[key] = (None, "instrumentRewritesText")
                elif len(bits) > 4 and bits[4] in hedges[item][0]:
                    readings[key] = (None, "otherArticleLimits")
                else:
                    readings[key] = (read(act_of(act), nodes[0], parent, text, captured[item][1], heading)
                                     if len(nodes) == 1 else (None, "clauseNotFound"))
        return readings[key]

    def tabled(act, stage, path):
        item = stage["clause"].rsplit("/", 1)[0]
        key = act, item, stage["label"]
        if key not in readings:
            if item not in captured or len(captured[item]) > 3:
                readings[key] = (None, "instrumentNotReviewed")
            else:
                reading(act, item + "/none")  # loads and pins the instrument
                doc, parent, text, heading = docs[item]
                readings[key] = ((None, "instrumentRewritesText") if hedges[item][1] else (None, "otherArticleLimits")
                                 if hedges[item][0] else
                                 table(act_of(act), doc, parent, stage["label"], text, captured[item][1], heading))
        rows, why_not = readings[key]
        if rows is None:
            return None, why_not
        hits = [r for r in rows if r[0] == stage["day"] and any(under(path, a) or under(a, path) for a in r[1])]
        if len(hits) != 1 or not any(under(path, a) for a in hits[0][1]) or sum(
                any(under(path, a) or under(a, path) for a in r[1]) for r in rows) != 1:
            return None, "tableRowNotFound"
        return hits[0], "read"

    def touching(path, territory):
        """Every feed stage on the address, above it or below it, for the territory."""
        found, q = [], path
        while q.count("/") >= 3:
            found += [s for s in stages.get(q, ()) if s["territories"] is None or territory in s["territories"]]
            q = q.rsplit("/", 1)[0]
        return found

    below = defaultdict(list)
    for path in stages:
        q = path.rsplit("/", 1)[0]
        while q.count("/") >= 3:
            below[q].append(path)
            q = q.rsplit("/", 1)[0]
    records = []
    for path in sorted(open_pairs):
        act = "/".join(path.split("/")[:3])
        for territory in sorted(open_pairs[path], key=tp.TERRITORIES.index):
            seen = touching(path, territory)
            # A stage the feed calls whole but hedges with a note is only a pointer: the clause itself is then read.
            whole = [s for s in seen if s["day"] and (s["quality"] in ("whole", "remainder")
                                                      or s["quality"] == "qualified" and s["said"] in POINTERS)]
            if whole:
                # Only the last such day can complete the provision; an earlier whole stage would contradict a later one.
                last = max(s["day"] for s in whole)
                if any(s["quality"] == "whole" and s["day"] != last for s in whole):
                    why["severalWholeDays"] += 1
                    continue
                whole = [s for s in whole if s["day"] == last]
            lower = [s for q in below.get(path, ()) for s in stages[q]
                     if s["territories"] is None or territory in s["territories"]]
            if not whole:
                if seen or lower:
                    why["noWholeStage"] += 1
                    continue
                # The feed is silent: look for the Act's own clause that starts the provision.
                found = act_of(act).cover(path)
                if isinstance(found, str):
                    why[found] += 1
                    continue
                whole = [{"day": found[0], "clause": found[1], "path": path, "territories": [territory]}]
                readings[act, found[1]] = ((found[0], [path], found[2], []), "read")
            if len({s["day"] for s in whole}) != 1:
                why["severalWholeDays"] += 1
                continue
            claim = whole[0]
            # Where the annual review left the stage's territories unsettled, the instrument's own extent words, its
            # maker and the Act's division of commencement between authorities are checked below instead.
            if any(not s["clause"] for s in whole):
                why["stageNotLinked"] += 1
                continue
            unsettled = any(s["territories"] is None for s in whole)
            if path not in original:
                why["notInOriginal"] += 1
                continue
            if (path, territory) not in shown:
                # A sweeping clause can name a provision repealed before the day: only text still shown is dated.
                why["notShownInForce"] += 1
                continue
            others = [s for s in seen + lower if (s["day"] or s["dated"]) != claim["day"]]
            if any(not (s["day"] or s["dated"]) or (s["day"] or s["dated"]) > claim["day"] for s in others):
                why["laterOrUndatedStage"] += 1
                continue
            outcomes = [tabled(act, s, path) if s.get("label") else reading(act, s["clause"]) for s in whole]
            good = [o for o, _ in outcomes if o and o[0] == claim["day"] and any(under(claim["path"], r) for r in o[1])
                    and not any(under(path, x) or under(x, path) for x in (o[3] if len(o) > 3 else ()))]
            if not good:
                reason = next((r for o, r in outcomes if not o), None)
                why[reason or ("dayDiffers" if all(o[0] != claim["day"] for o, _ in outcomes) else "provisionNotListed")] += 1
                continue
            kind = claim["clause"].split("/")[0]
            if unsettled and (kind not in INSTRUMENTS or act_of(act).staged is not False):
                why["stageNotLinked"] += 1
                continue
            if kind in INSTRUMENTS and INSTRUMENTS[kind] and act.split("/")[0] not in DEVOLVED[kind] and territory != INSTRUMENTS[kind]:
                why["devolvedInstrumentOtherTerritory"] += 1
                continue
            limits = [reaches.get("/".join(s["clause"].split("/")[:3])) for s in whole]
            if any(x is False or (x is not None and territory not in x) for x in limits):
                why["instrumentReachesElsewhere"] += 1
                continue
            statute = act_of(act)
            top = "/".join(path.split("/")[:5]) if path.split("/")[4:5] != ["paragraph"] else "/".join(path.split("/")[:4])
            if statute.unread or top in statute.split:
                why["actDividesProvision"] += 1
                continue
            if path in statute.amending and territory not in verified.get(path, {}).get("extends", ()):
                why["amendingProvision"] += 1
                continue
            if claim["day"] > str(tp.span.AS_OF) or int(act.split("/")[1]) > int(claim["day"][:4]):
                why["dayOutsideReview"] += 1
                continue
            exact = (not others and not any(o[2] for o in good) and statute.staged is False
                     and all(s.get("quality", "whole") == "whole" for s in whole))
            why["read"] += 1
            records.append({"act": act, "basis": claim["clause"], "path": path, "prior": [OPEN],
                            "start": ["wholeStarted" if exact else "fullyStartedBy", claim["day"]],
                            "territory": territory})
    readings = {k: v for k, v in readings.items() if not k[1].endswith("/none")}
    clauses = Counter(v[1] for v in readings.values() if v[0] is None)
    clauses["read"] = sum(v[0] is not None for v in readings.values())
    used = {r["basis"] for r in records}
    inv = {
        "as_of": tp.DAY, "in_force_denominator": None, "dependencies": dict(sorted(files.items())),
        "resolved": len(records), "counts": dict(Counter(r["start"][0] for r in records)),
        "territories": dict(Counter(r["territory"] for r in records)),
        "by_act": dict(sorted(Counter(r["act"] for r in records).items())),
        "addresses": len({r["path"] for r in records}), "clauses_used": len(used),
        "days": len({r["start"][1] for r in records}),
        "pair_readings": dict(why.most_common()), "clause_readings": dict(clauses.most_common()),
        "instruments": {k: captured[k][0] for k in sorted({"/".join(b.split("/")[:3]) for b in used}) if k in captured},
        "own_clause_pairs": sum(under(r["basis"], r["act"]) for r in records),
        "enacted": {k: acts[k].digest for k in sorted({r["act"] for r in records})},
    }
    return records, inv


LABELS = {
    "noWholeStage": "The feed records stages but no dated whole start",
    "noFeedStageOrActClause": "The feed is silent and no clause of the Act read here starts the provision",
    "actClauseUnread": "The feed is silent and a clause of the Act's commencement section names provisions that could not be matched",
    "actClausesCompete": "The feed is silent and another clause of the Act also names the section or Schedule",
    "stageNotLinked": "The feed entry does not point to one clause, or gives no territory",
    "notAnInstrument": "The feed points to a clause of an Act, not of an instrument",
    "instrumentNotReviewed": "Instrument not captured, or a later change to it is recorded",
    "otherWords": "The clause has words this reader does not accept, such as a condition or an area",
    "itemHasOtherWords": "The list item says more than which provisions start",
    "clauseHasParts": "The clause is divided further",
    "provisionListUnread": "A provision named in the clause could not be matched to the Act as enacted",
    "notInOriginal": "The address is not in the Act as enacted",
    "amendingProvision": "Amending provision whose amended provision is not verified for the territory",
    "actNotNamed": "The clause does not name the Act",
    "actNotIdentified": "The instrument does not define the Act it refers to as this Act",
    "restrictingBracket": "A bracket limits what is commenced",
    "noSingleDay": "No single stated day",
    "clauseNotFound": "Clause not found in the instrument as made",
    "provisionNotListed": "The clause does not list the provision the feed names",
    "dayDiffers": "The clause states a different day from the feed",
    "laterOrUndatedStage": "The feed also records a later or undated stage",
    "noCommencingWords": "No words bringing a provision into force",
    "severalWholeDays": "The feed records whole starts on different days",
    "itemNamesNoProvision": "The list item names no provision",
    "devolvedInstrumentOtherTerritory": "Devolved instrument for a UK Act, other territory",
    "makingDayUnknown": "Start counted from a making day that is not recorded",
    "noWords": "Clause has no words of its own",
    "instrumentReachesElsewhere": "The instrument's own extent or application is divided or leaves out the territory",
    "actDividesProvision": "The Act divides the provision's commencement or extent",
    "tableLabelUnread": "The feed points to a Schedule in a form not read here",
    "noSingleTable": "The instrument does not have exactly one Schedule holding one table",
    "tableColumnsUnread": "The table's columns could not be identified",
    "tableRowsUneven": "The table has merged or uneven rows",
    "tableArticleUnread": "The article applying the table has further paragraphs or conditions",
    "tableRowsUnread": "No row of the table names a whole provision",
    "tableRowNotFound": "No single row of the table starts the provision whole on the recorded day",
    "dayOutsideReview": "The day read is after the review day or before the Act's year",
    "notShownInForce": "The dated edition does not show the provision as text in force",
    "instrumentRewritesText": "The instrument also repeals, inserts or amends text, so the provision started may not be the one enacted",
    "otherArticleLimits": "Another article of the instrument limits the clause relied on",
    "exceptionUnread": "The clause excepts provisions that could not be matched",
    "read": "Read and dated",
}


def report(inv):
    pairs = "\n".join(f"| {LABELS[k]} | {v:,} |" for k, v in inv["pair_readings"].items())
    top = "\n".join(f"| [{a}](https://www.legislation.gov.uk/{a}/enacted) | {n:,} |"
                    for a, n in sorted(inv["by_act"].items(), key=lambda kv: (-kv[1], kv[0]))[:15])
    c = inv["counts"]
    return f"""# Starts read from commencement instrument clauses

[Resolutions](resolutions.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean) · [Reader](../../../audit/order_clauses.py)

This review dates **{inv['resolved']:,}** open pairs at {inv['addresses']:,} addresses of {len(inv['by_act']):,} Acts. It gives {c.get('wholeStarted', 0):,} an exact whole start and {c.get('fullyStartedBy', 0):,} a date by which the whole provision had started. Each result rests on one of {inv['clauses_used']:,} clauses in {len(inv['instruments']):,} commencement instruments, read as made.

The legislation.gov.uk changes feed says which clause of which instrument started a provision. The feed is used only to find the clause. The date comes from the instrument's own words, and it is accepted only when all of these hold:

- the clause, with the words above it, brings provisions into force on one stated day, and that day is the feed's day;
- the Act is named in the clause, or the instrument defines the term it uses as this Act;
- the provision is in the list the clause gives, matched against the Act as enacted;
- once the day, the Act and the provision list are taken out, only ordinary commencing words remain, so a purpose, an exception, an area or a condition stops the reading;
- the annual review captured the instrument and found no later change to it;
- the address is in the Act as enacted, and the feed records no later or undated stage for it;
- where a clause excepts named provisions ("Part 3 except section 147"), the exceptions are matched in full and nothing excepted, inside an exception or containing one is dated;
- a stage the feed marks as completing the provision ("so far as not already in force") gives an upper bound only;
- where the feed points to the instrument's Schedule, the Schedule holds one table, the applying article is read in full, and a row with a stated purpose is passed over;
- an Act of Parliament that says nothing anywhere about its commencement starts on the day of Royal Assent (Interpretation Act 1978, section 4(b));
- where the feed records no stage at all, a clause of the Act's own commencement section starts the provision on a day fixed by reference to the passing of the Act or by date, and no other clause of that section names the same section or Schedule;
- the instrument does not confine its extent or application to other territories, or divide it between clauses;
- the Act's commencement section does not start the section or Schedule for a purpose, a function or an area only, and its extent section does not single out part of it.

A date is exact only when the clause does not say "so far as not already in force", the feed records no other stage on the address or its parts, and the Act's own commencement section has no wording that starts a provision for a purpose or to an extent. Otherwise the result is the date by which the whole provision had started. An instrument made by the Welsh or Scottish Ministers or a Northern Ireland department for a UK Act is read only for its own territory. Amending provisions are dated only where the [earlier check](../territory-reopenings/REPORT.md) verified the provision amended for the territory.

| Reading of an open pair | Pairs |
| --- | ---: |
{pairs}

| Act (largest 15) | Pairs dated |
| --- | ---: |
{top}

Not read here: appointments set out in a table or Schedule to an instrument, clauses of Acts, clauses divided into parts, and any clause with a qualification. These are historical starts. They say nothing about later amendment, repeal or present force.
"""


def proof(inv):
    c, t = inv["counts"], inv["territories"]
    acts = list(inv["by_act"].values())
    lines = ["/-! Counts for the starts read from commencement instrument clauses. Lean checks the arithmetic only. -/",
             f"example : {c.get('wholeStarted', 0)} + {c.get('fullyStartedBy', 0)} = {inv['resolved']} := by decide +kernel",
             "example : " + " + ".join(str(t.get(k, 0)) for k in tp.TERRITORIES) + f" = {inv['resolved']} := by decide +kernel"]
    for i in range(0, len(acts), 40):
        lines.append(f"def acts{i // 40} : Nat := " + " + ".join(map(str, acts[i:i + 40])))
    lines.append("example : " + " + ".join(f"acts{i // 40}" for i in range(0, len(acts), 40))
                 + f" = {inv['resolved']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        records, inv = derive()
        with gzip.GzipFile(work / LEDGER, "wb", mtime=0) as stream:
            for record in records:
                stream.write((json.dumps(record, sort_keys=True, separators=(",", ":")) + "\n").encode())
        (work / "Checked.lean").write_text(proof(inv))
        (work / "REPORT.md").write_text(report(inv))
        subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    inv = run(args.output, args.expect)
    print(inv["resolved"], inv["counts"])
