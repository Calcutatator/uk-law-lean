"""Record open provisions whose start the Act leaves to an appointed day that the official record never appoints."""
import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import order_clauses as oc
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

tp = oc.tp
BASE = oc.BASE
OUTPUT = oc.ROOT / "unstarted-provisions"
SELF = Path("audit/unstarted_provisions.py")
LEDGER = "resolutions.jsonl.gz"
ANSWER = tp.UNSTARTED
# A clause that only leaves the day to be appointed under the Act itself.
PLAIN = re.compile(r"such day (?:or days )?as [^.;]{0,120}appoint|on whatever day (?:or days )?[^.;]{0,80}appoints?|"
                   r"day appointed by [^.;]{0,60}(?:order|regulations) under (?:this section|subsection)", re.I)
# Words that tie a start to anything else: another Act, a date, the passing of the Act, a purpose.
OTHER = re.compile(r"appointed under (?:section|s\.) ?\d+[^.;]{0,40}of the [A-Z]|\bAct \d{4}\b|\b\d{1,2} [A-Z][a-z]+ \d{4}\b|"
                   r"passed|Royal Assent|purposes? of|so far as|to the extent", re.I)
SWEEPS = re.compile(r"\bChapter\b|\b[Tt]his Act (?:comes|shall come)\b|\bprovisions of this Act come\b|"
                    r"\bremaining provisions\b|\bother provisions\b")
COMES = re.compile(r"com(?:e|es|ing) into (?:force|operation)|ha(?:s|ve) effect (?:on|from|as from)|treated as having come",
                   re.I)
POWER = re.compile(r"\bregulations?\b|\borders?\b|\brules\b|\bprescribed?\b|\bdirections?\b|\bscheme\b|"
                   r"\bby statutory instrument\b", re.I)
AUTO = re.compile(r"(?:power|purposes?)[^.;]{0,160}(?:regulations|orders?|rules|subordinate legislation|instrument)|"
                  r"(?:regulations|orders?|rules|subordinate legislation)[^.;]{0,80}(?:power|purposes?)", re.I)
DEFINES = re.compile(r"\binterpretation\b|\bmeaning of\b|\bdefinitions?\b", re.I)
MEANS = re.compile(r"\bmeans\b|\bhas the (?:same )?meaning\b")
PARTS = re.compile(r"\bParts? ((?:\d+[A-Z]*(?:, | and | to )?)+)")
LABELS = {
    "recorded": "No day appointed on the official record",
    "instrumentUnread": "A cached instrument citing the Act names provisions that could not be matched",
    "namedByInstrument": "A cached instrument citing the Act names the section or Schedule, or its introducing section",
    "notProspective": "The dated edition does not mark the provision as not yet in force",
    "feedStage": "The changes feed records a start, or a stage it does not date",
    "actClause": "The Act's own commencement section starts or disputes the provision",
    "noAppointingWords": "The commencement section has no appointed-day clause",
    "commencementClauseUnread": "A commencement clause other than a plain appointed-day clause could not be matched",
    "namedByOtherClause": "Another commencement clause names the section or Schedule",
    "notSectionOrSchedule": "The address is not in a section or Schedule",
    "textMissing": "The enacted text of the address was not found",
    "unitSaysWhen": "The section or Schedule has commencement wording of its own",
    "definition": "The provision defines terms that provisions in force may rely on",
    "powerStartsOnPassing": "The Act starts powers on passing and the provision mentions one",
    "inducingUnread": "The section introducing the Schedule was not identified",
    "inducingSaysWhen": "The section introducing the Schedule has commencement wording",
    "inducingStarted": "The section introducing the Schedule is not itself unstarted",
}


SECONDARY = re.compile(rb"<dc:identifier>http://www\.legislation\.gov\.uk/((?:uksi|ssi|wsi|nisr|ukci)/\d{4}/\d+)")
TAGS = re.compile(rb"<[^>]+>")


def citing(titles):
    """Sections and Schedules each cached instrument names, per Act whose title it cites. None where unread."""
    pattern = re.compile("|".join(re.escape(t) for t in sorted(titles, key=len, reverse=True)))
    found, seen, files = defaultdict(set), 0, []
    for path in sorted((CACHE / "official").glob("*.xml")):
        raw = path.read_bytes()
        files.append(f"{path.name}:{len(raw)}")
        item = SECONDARY.search(raw[:20000])
        if not item:
            continue
        seen += 1
        text = None
        for title in set(pattern.findall(raw.decode("utf-8", "replace"))):
            text = text or oc.targets.squash(TAGS.sub(b" ", raw).decode("utf-8", "replace"))
            found[titles[title]].add(text)
    return found, seen, digest_of(files)


def digest_of(lines):
    import hashlib
    return hashlib.sha256("\n".join(lines).encode()).hexdigest()


class Screen:
    def __init__(self, files):
        self.sources = OfficialSources(CACHE / "official", offline=True)
        self.acts, self.shown, self.original, self.cited = {}, {}, set(), {}
        for path in oc.provision_files():
            files[str(path)] = digest(path)
            with gzip.open(path) as stream:
                for row in map(json.loads, stream):
                    self.shown[row["path"], row["territory"]] = row.get("edition_reading")
                    if row.get("in_original"):
                        self.original.add(row["path"])
        self.stages = defaultdict(list)
        for path in oc.stage_files():
            files[str(path)] = digest(path)
            with gzip.open(path) as stream:
                for row in map(json.loads, stream):
                    claim, record = row["claim"], row["stage_record"]
                    if claim.get("path"):
                        self.stages[claim["path"]].append(
                            (claim.get("day") or record.get("day"), record.get("result"), claim.get("territories")))
        self.below = defaultdict(list)
        for path in self.stages:
            q = path
            while q.count("/") >= 3:
                self.below[q].append(path)
                q = q.rsplit("/", 1)[0]

    def title(self, name):
        doc = self.sources.document(name, "enacted")
        return oc.targets.squash(next((e.text for e in doc.root.iter("{http://purl.org/dc/elements/1.1/}title") if e.text), ""))

    def scan(self, names):
        """Every cached instrument citing one of the Acts blocks the sections and Schedules it names."""
        titles = {self.title(n): n for n in names}
        require(all(len(t) > 12 for t in titles), "Act title too short to search for")
        texts, self.instruments, self.cache_digest = citing(titles)
        for name in names:
            statute, blocked = self.act(name)[0], set()
            for text in texts.get(name, ()):
                got = statute.tops(re.sub(r"\bschedule\b", "Schedule", text))
                if got is None:
                    blocked = None
                    break
                blocked |= got
                for m in PARTS.finditer(text):
                    for tok in oc.tokens(m.group(1)):
                        blocked |= set(statute.parts.get(tok, ()))
            self.cited[name] = blocked

    def act(self, name):
        if name not in self.acts:
            statute = oc.Act(name, self.sources.document(name, "enacted"))
            text = {}
            for node in statute.root.iter():
                uri = node.get("IdURI", "")
                if uri and (oc.targets.is_prov(node) or node.tag == oc.LEG + "Schedule"):
                    text.setdefault(uri.split("/id/")[-1].rstrip("/"), oc.targets.squash(" ".join(node.itertext())))
            heads = [n for n in statute.clauses if n.tag == oc.LEG + "P1"]
            clause = " ".join(oc.targets.squash(" ".join(n.itertext())) for n in heads)
            here = {n.get("IdURI").split("/id/")[-1].rstrip("/") for n in heads}
            induce, unread = defaultdict(set), False
            for path, words in text.items():
                bits = path.split("/")
                if bits[3] == "section" and len(bits) == 5 and path not in here:
                    found = statute.tops(re.sub(r"\bschedule\b", "Schedule", words))
                    if found is None:
                        induce["?"].add(path)
                    for item in found or ():
                        if "/schedule" in item:
                            induce[item].add(path)
            named = set()
            for node in statute.clauses:
                if any(k is not node and oc.targets.is_prov(k) for k in node.iter()):
                    continue
                words = oc.targets.squash(" ".join(reversed(oc.chain(node, statute.parent))))
                if PLAIN.search(words) and not OTHER.search(words):
                    continue
                found = statute.tops(words)
                if found is None or SWEEPS.search(words) and not PLAIN.search(words):
                    unread = True
                    continue
                named |= found
                for m in PARTS.finditer(words):
                    toks = oc.tokens(m.group(1))
                    if "to" in toks or any(t not in statute.parts for t in toks if t != "and"):
                        unread = True
                    else:
                        named |= {q for t in toks if t != "and" for q in statute.parts[t]}
            basis = sorted(here)[0] if len(here) == 1 else None
            self.acts[name] = (statute, text, clause, induce, bool(AUTO.search(clause)), named, unread, basis)
        return self.acts[name]

    def silent(self, path, territory):
        """Why the feed and the dated edition do not leave the address unstarted, or None."""
        if self.shown.get((path, territory)) != "prospective" or path not in self.original:
            return "notProspective"
        seen, q = [], path
        while q.count("/") >= 3:
            seen += self.stages.get(q, [])
            q = q.rsplit("/", 1)[0]
        seen += [s for p in self.below.get(path, ()) if p != path for s in self.stages[p]]
        if any(s[0] or s[1] != "undatedProspective" for s in seen if s[2] is None or territory in s[2]):
            return "feedStage"
        return None

    def reason(self, path, territory):
        if why := self.silent(path, territory):
            return why
        name = "/".join(path.split("/")[:3])
        statute, text, clause, induce, auto, named, unread, basis = self.act(name)
        if statute.cover(path) != "noFeedStageOrActClause" or basis is None:
            return "actClause"
        if not re.search(r"\bappoint", clause):
            return "noAppointingWords"
        bits = path.split("/")
        if bits[3] not in ("section", "schedule"):
            return "notSectionOrSchedule"
        top = "/".join(bits[:4] if bits[4:5] in (["paragraph"], ["part"]) else bits[:5])
        own = text.get(path)
        if own is None or top not in text:
            return "textMissing"
        if unread:
            return "commencementClauseUnread"
        introducing = induce.get(top, set()) if bits[3] == "schedule" else set()
        if top in named or introducing & named:
            return "namedByOtherClause"
        if COMES.search(text[top]):
            return "unitSaysWhen"
        if DEFINES.search(text[top][:160]) or "”" in own and MEANS.search(own):
            return "definition"
        if auto and POWER.search(own):
            return "powerStartsOnPassing"
        if bits[3] == "schedule":
            if not introducing or induce.get("?"):
                return "inducingUnread"
            if any(COMES.search(text[s]) for s in introducing):
                return "inducingSaysWhen"
            if any(self.silent(s, territory) or statute.cover(s) != "noFeedStageOrActClause" for s in introducing):
                return "inducingStarted"
        return "recorded"


def derive():
    files = {str(f): digest(f) for f in (SELF, oc.SELF)}
    for name in ("coverage.json", "profiles.json.gz"):
        files[str(BASE / name)] = digest(BASE / name)
    base = tp.span.read(BASE / "coverage.json")
    require(base["outputs"]["profiles.json.gz"] == files[str(BASE / "profiles.json.gz")], "Base profiles changed")
    with gzip.open(BASE / "profiles.json.gz") as stream:
        data = json.load(stream)
    screen, records, why, passed = Screen(files), [], Counter(), []
    for path, idx in sorted(map(tuple, data["rows"])):
        for territory, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            result = data["results"][cell]
            if result[0] != oc.OPEN or result[1:3] != ["", "startNeedsReview"] or result[4] != "annual":
                continue
            found = screen.reason(path, territory)
            if found == "recorded":
                passed.append((path, territory))
            else:
                why[found] += 1
    screen.scan(sorted({"/".join(p.split("/")[:3]) for p, _ in passed}))
    for path, territory in passed:
            name = "/".join(path.split("/")[:3])
            bits = path.split("/")
            top = "/".join(bits[:4] if bits[4:5] in (["paragraph"], ["part"]) else bits[:5])
            cited = screen.cited[name]
            found = ("instrumentUnread" if cited is None else "namedByInstrument"
                     if top in cited or screen.act(name)[3].get(top, set()) & cited else "recorded")
            why[found] += 1
            if True:
              if found == "recorded":
                records.append({"act": name, "basis": screen.act(name)[7], "path": path, "prior": [oc.OPEN],
                                "start": [ANSWER], "territory": territory})
    by_act = Counter(r["act"] for r in records)
    inv = {"as_of": tp.DAY, "in_force_denominator": None, "resolved": len(records),
           "addresses": len({r["path"] for r in records}), "counts": {ANSWER: len(records)},
           "territories": dict(Counter(r["territory"] for r in records)),
           "by_act": dict(sorted(by_act.items())),
           "pair_readings": dict(sorted(why.items(), key=lambda kv: (-kv[1], kv[0]))),
           "instruments_scanned": screen.instruments, "cache_listing": screen.cache_digest,
           "enacted": {k: screen.acts[k][0].digest for k in sorted(by_act)},
           "dependencies": dict(sorted(files.items()))}
    return records, inv


def report(inv):
    pairs = "\n".join(f"| {LABELS[k]} | {v:,} |" for k, v in inv["pair_readings"].items())
    top = "\n".join(f"| [{a}](https://www.legislation.gov.uk/{a}/enacted) | {n:,} |"
                    for a, n in sorted(inv["by_act"].items(), key=lambda kv: (-kv[1], kv[0]))[:15])
    return f"""# Provisions with no start day appointed

[Resolutions](resolutions.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean) · [Screen](../../../audit/unstarted_provisions.py)

This review records **{inv['resolved']:,}** open pairs at {inv['addresses']:,} addresses of {len(inv['by_act']):,} Acts as having **no start day appointed** on the official record at 11 December 2026.

The finding is about formal commencement. It says that the Act leaves the start of the provision to a day to be appointed under the Act itself, and that the official record holds no appointment for the provision, anything containing it, the section introducing its Schedule, or any part of it. It does not say that nothing in the provision has practical effect, and it cannot exclude an appointment missing from the publisher's own record. A pair is recorded only where

- the dated edition marks the provision as not yet in force, and the provision is in the Act as enacted;
- the changes feed records no start, dated or undated, for the address, anything above it or anything below it in that territory;
- the Act has one commencement section, it has an appointed-day clause, and no clause of it starts the address by its own words;
- every other clause of that section — a date, a period after passing, a purpose, a link to another Act — was matched to the provisions it names, and none names the section or Schedule, or the section introducing the Schedule;
- the section or Schedule has no commencement wording of its own, and for a Schedule nor does its introducing section, which must itself be unstarted on the same tests;
- no instrument in the official cache that cites the Act by title names the section or Schedule, or the section introducing the Schedule, for any purpose or any day, past, future or defined by an event ({inv['instruments_scanned']:,} instruments scanned);
- the provision does not define terms, and where the Act starts powers on passing, does not mention regulations, orders, rules, directions or schemes.

| Reading of an open pair | Pairs |
| --- | ---: |
{pairs}

| Act (largest 15) | Pairs recorded |
| --- | ---: |
{top}
"""


def proof(inv):
    t, acts = inv["territories"], list(inv["by_act"].values())
    lines = ["import UKLaw.Interpretation.TerritoryProfiles", "open UKLaw.Interpretation.TerritoryProfiles", "",
             "/-! A start not yet appointed is no past start, is not pending and lies ahead of the review date. -/",
             "example : Reading.unappointed.pastDay = none := by decide +kernel",
             "example : Reading.unappointed.pending = false := by decide +kernel",
             "example : Reading.unappointed.ahead = true := by decide +kernel",
             "example : (classify ⟨.unappointed, .unappointed, .outside, .outside⟩).unresolved = 0 := by decide +kernel",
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
    print(inv["resolved"], inv["pair_readings"])
