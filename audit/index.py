"""Use the government Lex export as a discovery index."""

from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path
import re

import duckdb

from .clml import Passage, Provision
from .references import Titles, extract
from .sources import identifier


DIVISION = re.compile(r"/(?:section|regulation|article|rule|schedule|part|chapter|crossheading)(?=/|$)")


def act_of(path: str) -> str:
    match = DIVISION.search(path)
    return path[:match.start()] if match else path


def lineage(path: str):
    act = act_of(path)
    while path != act:
        yield path
        path = path.rsplit("/", 1)[0]
    yield act


@dataclass(frozen=True)
class Effect:
    act: str
    provision: str
    target: str
    affecting_act: str
    affecting_provision: str
    kind: str


class LexIndex:
    def __init__(self, directory: Path):
        self.directory = directory
        self.connection = duckdb.connect()
        rows = self.connection.execute(
            "select id, title, year from read_parquet(?) where id is not null and title is not null",
            [str(self.directory / "legislation.parquet")],
        ).fetchall()
        self.years = {identifier(act): year for act, _, year in rows}
        self.titles = Titles([(identifier(act), title) for act, title, _ in rows])
        self.partitions: set[int] = set()
        self.inventory: dict[str, set[str]] = defaultdict(set)
        self.stubs: set[str] = set()
        self.effects: dict[str, set[Effect]] = defaultdict(set)

    def text(self, acts: set[str], year: int):
        if not acts:
            return
        path = self.directory / "legislation_section" / f"{year}.parquet"
        rows = self.connection.execute(
            """select id, coalesce(text, ''), extent from read_parquet(?)
               where regexp_replace(legislation_id, '^https?://www.legislation.gov.uk/(id/)?', '') in
                     (select unnest(?)) order by id""",
            [str(path), sorted(acts)],
        ).fetchall()
        for uri, text, extent in rows:
            item = identifier(uri)
            # The export prefixes each record with a generated Markdown heading.
            if text.startswith("Section ") and "\n" in text:
                text = text.split("\n", 1)[1]
            yield Passage(Provision(item, "present", "+".join(extent or ()), "", ()), text)

    def load_targets(self, acts: set[str]) -> None:
        directory = self.directory / "legislation_section"
        files = sorted(directory.glob("*.parquet"))
        self.partitions = {int(path.stem) for path in files}
        rows = self.connection.execute(
            """select id, regexp_full_match(
                         regexp_replace(trim(text), '^Section .*?\n', ''),
                         '[ .…·\r\n\t]+'
                       )
               from read_parquet(?, union_by_name=true)
               where regexp_replace(legislation_id, '^https?://www.legislation.gov.uk/(id/)?', '') in
                     (select unnest(?))""",
            [[str(path) for path in files], sorted(acts)],
        ).fetchall()
        for uri, stub in rows:
            path = identifier(uri)
            self.inventory[act_of(path)].add(path)
            if stub:
                self.stubs.add(path)

        rows = self.connection.execute(
            """select changed_url, changed_provision, changed_provision_url,
                      affecting_url, affecting_provision_url, lower(type_of_effect)
               from read_parquet(?) where lower(type_of_effect) in ('repealed', 'omitted', 'revoked')
               and regexp_replace(changed_url, '^https?://www.legislation.gov.uk/(id/)?', '') in
                   (select unnest(?))""",
            [str(self.directory / "amendment.parquet"), sorted(acts)],
        ).fetchall()
        for act_uri, phrase, target_uri, affecting_act, affecting_provision, kind in rows:
            act = identifier(act_uri or "")
            target = identifier(target_uri or "")
            effect = Effect(act, phrase or "", target, identifier(affecting_act or ""), identifier(affecting_provision or ""), kind)
            if phrase and phrase.strip().casefold() in {"whole act", "whole instrument", "act", "regulations", "order", "rules", "whole"}:
                self.effects[act].add(effect)
            if target.startswith(act + "/"):
                self.effects[target].add(effect)
            # The export often stores only the first URI of an affected range.
            if phrase and re.match(r"^(?:ss?\.\s*|regs?\.\s*)\d", phrase, re.I):
                normalized = re.sub(r"^regs?\.\s*", "regulation ", phrase, flags=re.I)
                for mention in extract(normalized, act, act, self.titles, {}):
                    if mention.target:
                        self.effects[mention.target].add(effect)
