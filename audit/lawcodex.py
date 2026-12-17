"""Import LawCodex editions as separately attributed, whole-item discovery text."""

import json
import re
import tarfile
from datetime import date
from pathlib import Path

from .bulk_inputs import ACT_ID, canonical, digest

REVISION = "af30e9b9ac0ac80f320f24829da8ef5a3c7a9d9c"
URL = f"https://codeload.github.com/LawCodex/gb/tar.gz/{REVISION}"
SHA256 = "19669b46a165d304bf87d9a3f55eb8ca3f537d91e44e32f0fd02517a18f72e8d"
FIELD = re.compile(r"([a-z_]+): (.*)")


def fields_of(header: str) -> dict[str, str]:
    fields = {}
    for line in header.splitlines():
        match = FIELD.fullmatch(line)
        if match is None:
            raise ValueError(f"Unexpected LawCodex header line {line!r}")
        key, value = match.groups()
        fields[key] = json.loads(value) if value.startswith('"') else value
    return fields


def read_editions(archive: Path):
    with tarfile.open(archive, "r|gz") as members:
        for member in members:
            if not member.isfile() or not member.name.endswith(".md"):
                continue
            entry = members.extractfile(member)
            if entry is None or entry.readline().strip() != b"---":
                continue
            header = []
            for line in entry:
                if line.strip() == b"---":
                    break
                header.append(line.decode("utf-8"))
            else:
                raise ValueError(f"No front matter delimiter in {member.name}")
            fields = fields_of("".join(header))
            act = fields["identifier"]
            language = fields["language"]
            if ACT_ID.fullmatch(act) is None or language not in {"en", "enm", "cy"}:
                raise ValueError(f"Unsupported LawCodex edition {act} ({language}) in {member.name}")
            if canonical(fields["source"]) != act + ("/welsh" if language == "cy" else ""):
                raise ValueError(f"Source URI does not identify {act} ({language})")
            if (fields["version"] not in {"revised", "enacted"}
                    or fields["status"] not in {"repealed", "in_force", "unknown"}):
                raise ValueError(f"Unexpected mirror status for {act}")
            date.fromisoformat(fields["retrieved"])
            # The converter appends the editorial notes after a Markdown thematic break.
            body = entry.read().decode("utf-8").split("\n---\n\n[^", 1)[0].strip()
            if body:
                yield {
                    "act": act, "language": language, "source": fields["source"],
                    "version": fields["version"], "mirror_status": fields["status"],
                    "retrieved": fields["retrieved"], "source_modified": fields.get("source_modified"),
                    "title": fields["title"], "item_date": fields.get("date", ""), "text": body,
                    "year_token": act.split("/")[1],
                }


def stage_lawcodex(con, archive: Path, scratch: Path) -> dict:
    if digest(archive) != SHA256:
        raise ValueError(f"Archive differs from the pinned LawCodex edition: {archive}")
    data = scratch / "lawcodex.jsonl"
    count = 0
    with data.open("w", encoding="utf-8") as handle:
        for row in read_editions(archive):
            handle.write(json.dumps(row, ensure_ascii=False) + "\n")
            count += 1
    con.execute("""
        create temp table lawcodex_import as select * from read_json(
            ?, format='newline_delimited', maximum_object_size=67108864, columns={
                'act':'VARCHAR', 'language':'VARCHAR', 'source':'VARCHAR', 'version':'VARCHAR',
                'mirror_status':'VARCHAR', 'retrieved':'VARCHAR', 'source_modified':'VARCHAR',
                'title':'VARCHAR', 'item_date':'VARCHAR', 'text':'VARCHAR', 'year_token':'VARCHAR'
            });
    """, [str(data)])
    con.execute("""
        create table lawcodex_editions as
        select * exclude (text), not exists (select 1 from units u where u.act = l.act
            and length(trim(coalesce(u.text, ''))) >= 3) as extra_text_item
        from lawcodex_import l;
    """)
    if con.execute("select count(*), count(distinct (act, language)) from lawcodex_editions").fetchone() != (count, count):
        raise ValueError("Missing or duplicate LawCodex editions")
    con.execute("""
        insert into catalogue
        select act, split_part(act,'/',1), try_cast(min(year_token) as bigint),
               try_cast(min(item_date) as date), coalesce(min(title) filter (language = 'en'),min(title)),
               min(version)
        from lawcodex_editions l where not exists (select 1 from catalogue c where c.act = l.act)
        group by act;
        insert into units select act, act, text, 'lawcodex_' || language, year_token from lawcodex_import;
        drop table lawcodex_import;
    """)
    editions = con.execute("""
        select language, version, mirror_status, count(*), count(*) filter (extra_text_item)
        from lawcodex_editions group by all order by all
    """).fetchall()
    extra = con.execute("select count(distinct act) from lawcodex_editions where extra_text_item").fetchone()[0]
    return {"lawcodex": {"revision": REVISION, "url": URL, "sha256": SHA256, "editions": count,
                         "additional_text_items": extra, "by_type": [dict(zip(
                             ("language", "version", "mirror_status", "editions", "additional_editions"), row, strict=True
                         )) for row in editions]}}
