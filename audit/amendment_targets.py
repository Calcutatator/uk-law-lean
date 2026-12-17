"""Find the enactment an amending provision changes and the published extent of the provision amended."""
import argparse
import gzip
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources
from .tax_parts import evidence

DAY = "2026-12-11"
NAMES = Path("audit/enactment_names.json")
SOURCES = Path("audit/amendment_target_sources.json")
TERRITORY = {"E": "england", "W": "wales", "S": "scotland", "N.I.": "northernIreland"}
# A label spanning several jurisdictions may be the Act's own, or the union of a section's subsections, so it
# does not show that the words amended extend to each of them. A label naming one jurisdiction cannot be too wide.
JURISDICTION = {"E", "W", "E+W", "S", "N.I."}
PROV = {LEG + f"P{i}" for i in range(1, 8)}
QUOTED = {LEG + n for n in ("BlockAmendment", "BlockExtract", "InlineAmendment", "Pnumber", "Title", "Reference")}
BLOCKS = {LEG + n for n in ("P1group", "Pblock", "PsubBlock", "Part", "Chapter", "Schedule")}
WORD = r"(?:[A-Z][\w’'\-]*|\([^()]*\)|of|and|the|for|in|on|to|by|etc\.?|&|,)"
RUN = re.compile(rf"(?:{WORD}\s+)+(?:Act|Measure|Order|Regulations|Rules)(?:\s+\([^()]*\))*\s+\d{{4}}")
ENDING = re.compile(rf"(?:{WORD}\s+)+(?:Act|Measure|Order|Regulations|Rules)(?:\s+\([^()]*\))*\s+(\d{{4}})$")
OPENERS = {"The", "In", "Of", "Under", "Section", "Sections", "Part", "Schedule", "Chapter", "Paragraph", "Article",
           "Regulation", "Subsection", "And", "For", "After", "Before"}
LEADING = re.compile(r"^(?:(?:The|the|In|of|and|for|in|on|to|by|,)\s+)+")
NUMBERED = re.compile(r"\s*\((c\.|asp) ?(\d+)\)")
NUMBERS = re.compile(r"\(c\. ?\d+\)|\(asp \d+\)|\(S\.I\. [^)]*\)|\(N\.I\. ?\d+\)")
INTRO = re.compile(r"amended as follows|\b(is|are) (further )?amended\b|amended in accordance")
STRICT = re.compile(r"\b(is|are) (further )?(amended|repealed|revoked)\b|\bamended as follows\b|\b(substitute|insert|omit)\b")
UNNAMED = re.compile(r"\b(?<!this )(Acts?|Orders?|Regulations|Measures?|Rules|Code|Scheme|Instrument|enactment)\b"
                     r"|\b(?![IVXLC]+\b)[A-Z]{2,}[A-Za-z]*\b")
LIST = r"((?:\d+[A-Z]*(?:\(\w+\))*|to|and|or|,|\s)+)"
REFS = (("schedule", re.compile(r"\bSchedules? " + LIST)), ("section", re.compile(r"\b[Ss]ections? " + LIST)),
        ("article", re.compile(r"\b[Aa]rticles? " + LIST)), ("regulation", re.compile(r"\b[Rr]egulations? " + LIST)),
        ("part", re.compile(r"\bPart " + LIST)))
EXCEPTED = (("section", re.compile(r"\b[Ss]ections? " + LIST)), ("schedule", re.compile(r"\bSchedules? " + LIST)),
            ("part", re.compile(r"\bParts? " + LIST)))
OPERATIVE = re.compile(r"\b(substitute|insert|omit|add)\b|\b(is|are|be) (\w+ )?(amended|repealed|revoked|omitted|substituted)\b"
                       r"|\bceases? to have effect\b")
MODIFIES = re.compile(r"\b(has|have|having) effect\b[^.]*\bas if\b|\bwith (the |any |such )?modifications?\b|\bto be read as\b")
TURN = re.compile(r"\b(other than|except|subject to|but|apart from|save)\b", re.I)
CHANGE = re.compile(r"\b(amend\w*|repeal\w*|revo\w+|modif\w+)\b", re.I)
SUBSECTIONS = re.compile(r"\bsubsections? " + r"((?:\(\d+[A-Z]*\)|to|and|or|,|\s)+)")


def squash(text):
    return re.sub(r"\s+", " ", text).strip()


def is_prov(e):
    return e.tag in PROV and bool(e.get("IdURI"))


def cited(e):
    return e.get("URI", "").split("/id/")[-1]


def collect(acts, sources):
    """'Name Year' to identifier, from every marked citation in the enacted texts of the given Acts."""
    table = defaultdict(Counter)
    for act in acts:
        for el in sources.document(act, "enacted").root.iter():
            text = el.text or ""
            for k in el:
                if k.tag == LEG + "Citation" and cited(k).count("/") == 2:
                    inner = "".join(k.itertext())
                    upto = squash(text + re.sub(r"\s*\((c\.|asp|S\.I\.|N\.I\.|nawm|anaw|No\.).*$", "", inner))
                    m = ENDING.search(upto)
                    if m and m.group(1) == cited(k).split("/")[1]:
                        table[LEADING.sub("", m.group(0))][cited(k)] += 1
                text += "".join(k.itertext()) + (k.tail or "")
    names = {}
    for name, found in table.items():
        (first, n), *rest = found.most_common(2)
        if not rest or n >= 5 * rest[0][1]:
            names[name] = first
    return dict(sorted(names.items()))


def own(node):
    """A node's instruction words without quoted text, nested provisions or headings, and the ids it cites."""
    out, cites = [], []

    def walk(e, top):
        if not top and (e.tag in QUOTED or is_prov(e)):
            return
        if e.tag == LEG + "Citation" and e.get("URI"):
            cites.append(cited(e))
        if e.text:
            out.append(e.text)
        for k in e:
            walk(k, False)
            if k.tail:
                out.append(k.tail)

    walk(node, True)
    return re.sub(r"“[^”]*”", " ", re.sub(r"\s+", " ", "".join(out))), cites


class Reader:
    def __init__(self, names):
        self.names = names

    def read(self, text, cites=()):
        """Named enactments, the provisions referred to, and whether any enactment is named but not identified."""
        targets, rest = set(), text
        for m in RUN.finditer(text):
            words = m.group(0).split()
            while words and " ".join(words) not in self.names and (
                    words[0] in OPENERS or not words[0][0].isupper() or re.fullmatch(r"\d*[A-Z]{1,2}\d*", words[0])):
                words = words[1:]
            name, numbered = " ".join(words), NUMBERED.match(text, m.end())
            if name in self.names:
                targets.add(self.names[name])
                rest = rest.replace(name, " ")
            elif numbered and re.search(r"Act \d{4}$", m.group(0)):
                kind = "ukpga" if numbered.group(1) == "c." else "asp"
                targets.add(f"{kind}/{m.group(0)[-4:]}/{numbered.group(2)}")
                rest = rest.replace(m.group(0), " ")
        targets |= {c for c in cites if c.count("/") == 2}
        rest = NUMBERS.sub(" ", rest)
        while re.search(r"\((?!\w{1,4}\))[^()]*\)", rest):
            rest = re.sub(r"\((?!\w{1,4}\))[^()]*\)", " ", rest)
        refs, unread = set(), False
        for kind, pattern in REFS:
            for listing in pattern.findall(rest):
                found = numbers(listing)
                unread |= found is None
                refs |= {f"{kind}/{n}" for n in found or ()}
        refs = tuple(sorted(refs))
        while re.search(r"\([^()]*\)", rest):
            rest = re.sub(r"\([^()]*\)", " ", rest)
        return targets, refs, unread or bool(UNNAMED.search(rest))

    def subtree(self, node):
        parts = [own(d) for d in node.iter() if d is node or is_prov(d)]
        return self.read(" ".join(t for t, _ in parts), [c for _, cs in parts for c in cs])

    def heading(self, block):
        title = block.find(LEG + "Title")
        if title is None and block.find(LEG + "TitleBlock") is not None:
            title = block.find(LEG + "TitleBlock").find(LEG + "Title")
        if title is None:
            return set(), False
        targets, _, unknown = self.read(squash("".join(title.itertext())),
                                        [cited(c) for c in title.iter(LEG + "Citation") if c.get("URI")])
        return targets, unknown

    def opens(self, node):
        """An earlier provision that opens the amendments of exactly the enactments it names."""
        targets, refs, unknown = self.subtree(node)
        mine, own_refs, _ = self.read(*own(node))
        if INTRO.search(own(node)[0]) and mine and not unknown and targets == mine:
            return (mine, own_refs), True
        return None, bool(targets or unknown)

    def resolve(self, node, parent):
        """((targets, refs), how) for one leaf instruction, or (None, why) when its target is not certain."""
        targets, refs, unknown = self.read(*own(node))
        if unknown:
            return None, "namedUnknown"
        if targets:
            return (targets, refs), "own"
        x = node
        while True:
            p = parent.get(x)
            while p is not None and not is_prov(p):
                p = parent.get(p)
            if p is None:
                break
            targets, above, unknown = self.read(*own(p))
            if unknown:
                return None, "namedUnknownAbove"
            refs = refs or above
            if targets:
                return (targets, refs), "parent"
            holder = parent.get(x)
            for k in reversed(list(holder)[: list(holder).index(x)]):
                if is_prov(k):
                    found, stop = self.opens(k)
                    if found:
                        return (found[0], refs or found[1]), "sibling"
                    if stop:
                        return None, "siblingNamesAnother"
            x = p
        block, schedule = parent.get(x), None
        while block is not None:
            if block.tag in BLOCKS:
                targets, unknown = self.heading(block)
                if targets and not unknown:
                    return (targets, refs), "heading"
                if targets or unknown:
                    return None, "headingUnknown"
            if block.tag == LEG + "Schedule":
                schedule = block
            block = parent.get(block)
        if schedule is None:
            return None, "noContext"
        events = [e for e in schedule.iter() if (e.tag == LEG + "P1" and is_prov(e)) or e.tag in BLOCKS]
        for e in reversed(events[: events.index(x)]):
            if e.tag in BLOCKS:
                if any(self.heading(e)):
                    return None, "blockNamesAnother"
                continue
            found, stop = self.opens(e)
            if found:
                return (found[0], refs), "lead"
            if stop:
                return None, "earlierNamesAnother"
        return None, "noContext"


def territories(label):
    parts = label.split("+")
    return frozenset(TERRITORY[p] for p in parts) if parts and all(p in TERRITORY for p in parts) else None


class Extents:
    """Published extent labels from the dated contents listing of each pinned target."""

    def __init__(self, sources, pins):
        self.sources, self.pins, self.cache = sources, pins, {}

    def table(self, act):
        if act not in self.cache:
            self.cache[act] = None
            if act in self.pins:
                doc = self.sources.document(f"{act}/contents", DAY)
                require(doc.digest == self.pins[act], f"Target listing changed for {act}")
                found = defaultdict(set)
                parent = {c: p for p in doc.root.iter() for c in p}
                for e in doc.root.iter():
                    if e is not doc.root and e.get("RestrictExtent"):
                        x = e
                        while x is not None and x is not doc.root:
                            if x.get("IdURI"):
                                found[x.get("IdURI").split("/id/")[-1]].add(e.get("RestrictExtent"))
                            x = parent.get(x)
                        found[""].add(e.get("RestrictExtent"))
                self.cache[act] = dict(found)
        return self.cache[act]

    def of(self, act, refs):
        """Territories in which every named provision of the target is published as extending, or None.

        The answer is None unless one label covers every provision named and that label is specific to them."""
        table = self.table(act)
        if not table:
            return None
        labels, every = set(), table.get("") or set()
        for ref in refs or ("",):
            labels |= table.get(f"{act}/{ref}" if ref else "") or every
        if len(labels) != 1:
            return None
        label = next(iter(labels))
        return territories(label) if label in JURISDICTION else None


def numbers(listing):
    """Expand '3, 5 to 7 and 9A' into its members. Ranges are expanded only between plain numbers."""
    tokens = re.findall(r"\d+[A-Z]*|to", re.sub(r"\(\w+\)", "", listing))
    while tokens and tokens[-1] == "to":
        tokens.pop()
    while tokens and tokens[0] == "to":
        tokens.pop(0)
    out = set()
    for i, tok in enumerate(tokens):
        if tok == "to":
            if 0 < i < len(tokens) - 1 and tokens[i - 1].isdigit() and tokens[i + 1].isdigit():
                out |= {str(n) for n in range(int(tokens[i - 1]), int(tokens[i + 1]) + 1)}
            else:
                return None
        else:
            out.add(tok)
    return out


def excepted(act, spec, doc, before):
    """Sections and schedules for which the Act's extent section states its own extent for an amendment.

    Returns None when a stated exception cannot be read, so that nothing in the Act is confirmed."""
    roots, sections = set(), {ref.split("/")[1] for ref in spec["rules"]}
    for number in sections:
        top = f"{act}/section/{number}"
        units = {p: squash(own(v[0][0])[0]) for p, v in before.items()
                 if (p == top or p.startswith(top + "/")) and v[0][0] is not None}
        named = set()
        for ref in spec["rules"]:
            if ref.split("/")[1] == number and (m := TURN.search(units[f"{act}/{ref}"])):
                for listing in SUBSECTIONS.findall(units[f"{act}/{ref}"][m.start():]):
                    if (found := numbers(listing.replace("(", " ").replace(")", " "))) is None:
                        return None
                    named |= found
        for path, text in units.items():
            rel = path.removeprefix(act + "/")
            if rel in spec["rules"]:
                m = TURN.search(text)
                text = text[m.start():] if m else ""
                if m and m.start() < 5:
                    text = text.split(",")[0]
            elif not (CHANGE.search(text) or any(rel == f"section/{number}/{n}" or rel.startswith(f"section/{number}/{n}/")
                                                  for n in named)):
                continue
            if re.search(r"\bthe Schedule\b", text):
                roots.add("schedule")
            for kind, pattern in EXCEPTED:
                for listing in pattern.findall(text):
                    if (found := numbers(listing)) is None:
                        return None
                    if kind == "part":
                        for n in found:
                            for part in doc.root.iter(LEG + "Part"):
                                if part.get("IdURI", "").endswith(f"/id/{act}/part/{n}"):
                                    roots |= {"/".join(e.get("IdURI").split("/id/")[-1].split("/")[3:5])
                                              for e in part.iter(LEG + "P1") if e.get("IdURI")}
                    else:
                        roots |= {f"{kind}/{n}" for n in found}
    return roots


def survey(act, spec, doc, held, reader, extents):
    """For each held address, the territories to which every amended provision is published as extending."""
    before = evidence(doc, act)
    parent = {c: p for p in doc.root.iter() for c in p}
    roots = excepted(act, spec, doc, before)
    out, why = {}, Counter()
    for path in sorted(held):
        node = before[path][0][0]
        rel = path.removeprefix(act + "/").split("/")
        root = "/".join(rel[:2]) if rel[0] != "schedule" or (len(rel) > 1 and rel[1] != "paragraph") else "schedule"
        if roots is None or root in roots or (rel[0] == "schedule" and "schedule" in roots):
            why["statedException"] += 1
            continue
        if node is None:
            why["noSingleText"] += 1
            continue
        leaves = [d for d in node.iter() if (d is node or is_prov(d)) and not any(k is not d and is_prov(k) for k in d.iter())]
        common, reason, targets = None, None, set()
        for leaf in leaves:
            if leaf.get("IdURI").split("/id/")[-1] not in held:
                continue
            found, how = reader.resolve(leaf, parent)
            x, words = leaf, []
            while x is not None:
                if is_prov(x):
                    words.append(own(x)[0])
                x = parent.get(x)
            if found and (not any(OPERATIVE.search(w) for w in words) or any(MODIFIES.search(w) for w in words)):
                found, how = None, "noAmendingWords"
            if not found:
                reason = how
                break
            for target in sorted(found[0]):
                where = extents.of(target, found[1])
                if where is None:
                    reason = "extentNotPublished"
                    break
                common = where if common is None else common & where
                targets.add(target)
            if reason:
                break
        if reason or common is None:
            why[reason or "noAmendingLeaf"] += 1
            continue
        why["resolved"] += 1
        out[path] = {"extends": sorted(common), "targets": sorted(targets)}
    return out, why


def wanted(rules, held_by_act, reader, sources):
    """Every target named by a resolvable held address: the listings to fetch."""
    found = Counter()
    for act, held in sorted(held_by_act.items()):
        doc = sources.document(act, "enacted")
        before, parent = evidence(doc, act), {c: p for p in doc.root.iter() for c in p}
        for path in held:
            node = before[path][0][0]
            if node is None:
                continue
            for leaf in node.iter():
                if (leaf is node or is_prov(leaf)) and not any(k is not leaf and is_prov(k) for k in leaf.iter()):
                    result, _ = reader.resolve(leaf, parent)
                    for target in (result[0] if result else ()):
                        found[target] += 1
    return found


if __name__ == "__main__":
    from . import territory_reopenings as reopen

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("step", choices=("names", "fetch", "pin"))
    args = parser.parse_args()
    offline = OfficialSources(CACHE / "official", offline=True)
    if args.step == "names":
        with gzip.open(reopen.BASE / "profiles.json.gz") as stream:
            acts = sorted({"/".join(p.split("/")[:3]) for p, _ in json.load(stream)["rows"]})
        NAMES.write_text(json.dumps(collect(acts, offline), indent=0, ensure_ascii=False) + "\n")
    else:
        rules = json.loads(reopen.RULES.read_bytes())
        reader = Reader(json.loads(NAMES.read_bytes()))
        held = {act: reopen.held(act, spec, offline.document(act, "enacted")) for act, spec in rules.items()}
        targets = wanted(rules, held, reader, offline)
        online = OfficialSources(CACHE / "official", offline=args.step == "pin", timeout=60)
        pins = {}
        for target in sorted(targets):
            try:
                pins[target] = online.document(f"{target}/contents", DAY).digest
            except Exception as error:  # a target with no dated listing stays unverified
                print("skipped", target, repr(error)[:120], flush=True)
        if args.step == "pin":
            SOURCES.write_text(json.dumps(pins, indent=0, sort_keys=True) + "\n")
        print(len(targets), len(pins), digest(NAMES))
