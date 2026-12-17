"""Verify two wording omissions in the original Scottish road orders."""

import json
import re
import subprocess
from pathlib import Path
from urllib.parse import urlsplit

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import OUT, WORK
from .instrument_date_audit import day_term
from .instrument_dates import DAY, calendar_day, title_key
from .published_inventory import AS_OF

REVIEWED = {
    "ssi/2026/32": ("2b88e4d1f934f627a65bd4dcc50a2581493ab7e6909693140358833ab472b86e",
                    "2026-02-02", "2026-09-30"),
    "ssi/2026/59": ("16a2ad05fd42c6fc6dc71f55b003f2ac4403738040184b3be07a7fa6b2a09d28",
                    "2026-02-11", "2026-02-28"),
}


def main() -> None:
    sources = json.loads((OUT / "sources.json").read_bytes())
    rows = {row["act"]: row for row in sources["items"]}
    results = []
    for act, (fingerprint, first, last) in REVIEWED.items():
        row = rows[act]
        asset = next(a for a in row["assets"] if a["kind"] == "mirror_pdf_text")
        url = asset["source_url"]
        path = WORK / "official-prints" / (act.replace("/", "-") + "--" + Path(urlsplit(url).path).name)
        if digest(path) != fingerprint:
            raise ValueError(f"Original print differs from its receipt for {act}")
        page = subprocess.check_output(["pdftotext", "-f", "1", "-l", "1", "-layout", str(path), "-"], text=True)
        text = " ".join(page.split())
        match = re.search(rf"\b1\. This Order may be cited as (?P<title>.+?\d{{4}}) comes into force on "
                          rf"(?P<start>{DAY}) and ceases to have effect on (?P<end>{DAY})\.", text)
        if (match is None or title_key(match["title"]) != title_key(row["title"])
                or calendar_day(match["start"]) != first or calendar_day(match["end"]) != last):
            raise ValueError(f"Reviewed clause and date readings are missing from the original print for {act}")
        results.append({"act": act, "title": row["title"], "official_url": url, "official_sha256": fingerprint,
                        "mirror_sha256": asset["sha256"], "page": 1, "start": first, "cessation": last,
                        "observation": "No punctuation or conjunction separates the citation from the commencement wording."})
    dates = "\n".join(f"  ({day_term(row['start'])}, {day_term(row['cessation'])})," for row in results)
    proof = OUT / "ReviewedRoadDates.lean"
    proof.write_text(f"""import UKLaw.Interpretation.InstrumentDates

open Std.Time UKLaw.Interpretation.InstrumentDates

private def asOf : PlainDate := {day_term(str(AS_OF))}
private def dates : List (PlainDate × PlainDate) := [
{dates}
]

theorem bothPrintsGiveAnEarlierStartAndAnEndBeforeTheAudit :
    dates.all (fun (start, ended) => (compare start ended == .lt && compare ended asOf == .lt)) = true :=
  by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    json_file(OUT / "reviewed-road-prints.json", {"as_of": str(AS_OF), "observations": results,
              "proof_sha256": digest(proof)})
    print(f"Verified {len(results)} wording omissions in original prints and checked their written dates in Lean.")


if __name__ == "__main__":
    main()
