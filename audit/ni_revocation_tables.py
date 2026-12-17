"""Recover the governing articles and individual rows of Northern Ireland revocation schedules."""

import re
import subprocess

from .clml import plain
from .instrument_dates import DAY, calendar_day, title_key
from .recovered_appointments import require

# Governing page, schedule title page and final printed row page. The provisions
# and headings themselves are read independently, since they sometimes disagree.
PAGES = {
    "nisr/2024/182": (4, 10, 10), "nisr/2024/209": (4, 6, 6),
    "nisr/2025/97": (6, 40, 41), "nisr/2025/116": (3, 25, 30), "nisr/2026/142": (5, 14, 15),
}
START = re.compile(rf"\b1\.—\(1\) This Order may be cited as (.+?) and shall come into operation on ({DAY})\.")
GOVERNOR = re.compile(r"\bRevocations (\d+)\. The (?:Orders specified in Schedule (\d+) are revoked|"
                      r"provisions specified in column \(1\) of Schedule (\d+) are revoked to the extent "
                      r"specified in column \(3\))\.?(?= Sealed| \d+$)")
HEADING = re.compile(r"\bSCHEDULE (\d+) Article (\d+) (?:Revocations|Orders Revoked)\b", re.I)
REFERENCE = re.compile(r"S\.\s*R\.\s*(\d{4}) No\.\s*(\d+)\b")


def column_row(page, number, item):
    """Preserve the association of the cells even where the name wraps over several lines."""
    lines = page.splitlines()
    results = []
    for i, line in enumerate(lines):
        match = REFERENCE.search(line)
        if not match or f"nisr/{match[1]}/{int(match[2])}" != number:
            continue
        if not line[:match.start()].strip().startswith("The "):
            continue
        extent = plain(line[match.end():])
        if extent != "The whole Order" and (extent or item != "nisr/2024/182"):
            continue
        words = [line[:match.start()].strip()]
        for following in lines[i + 1:i + 6]:
            if re.search(r"\b\d{4}$", words[-1]) or not following.strip() or REFERENCE.search(following):
                break
            words.append(following.strip())
        if re.search(r"\b\d{4}$", words[-1]):
            results.append((plain(" ".join(words)), match[0], extent or "Orders specified in Schedule 3"))
    return results


def scheduled_row(pages, item, subject, expected):
    article_page, first, last = PAGES[item]
    start, = START.finditer(plain(pages[0]))
    governor, = GOVERNOR.finditer(plain(pages[article_page - 1]))
    heading, = HEADING.finditer(plain(pages[first - 1]))
    schedule = governor[2] or governor[3]
    require(schedule == heading[1], f"The operative article addresses another schedule in {item}")
    if item == "nisr/2024/209":
        number, = re.findall(r"^\(c\)\s+(S\.R\. 2024 No\. 23)\s*$", pages[first - 1], re.M)
        entry, = re.findall(r"\b3\. (The Waiting Restrictions .+? 2024)\(c\)\.", plain(pages[first - 1]))
        require(subject == "nisr/2024/23", "Unexpected Limavady target")
        found = [(first, entry, number, "Orders specified in Schedule 3")]
    else:
        found = [(page, *entry) for page in range(first, last + 1)
                 for entry in column_row(pages[page - 1], subject, item)]
    require(len(found) == 1, f"No unique whole revocation of {subject} in {item}")
    page, name, reference, extent = found[0]
    key = title_key(name)
    if item == "nisr/2026/142" and subject == "nisr/2024/9":
        require(key == expected.replace("andwaitingrestrictions", "") and key != expected,
                "The Dungannon title discrepancy differs")
    else:
        require(key == expected, f"Revocation row title mismatch for {subject}")
    boundary = {"day": calendar_day(start[2]), "source": "printed_commencement_clause",
                "boundary": "onDay", "clause": "article/1/1", "wording": start[0]}
    require(boundary["day"], "Invalid commencement day")
    authority = {"shape": "printed_schedule_revocation", "clause": "schedule/" + schedule,
                 "wording": name, "citation": reference, "extent": extent, "page": page,
                 "governing_clause": "article/" + governor[1], "governing_wording": governor[0],
                 "governing_page": article_page, "schedule_heading": heading[0], "heading_page": first,
                 "heading_article": "article/" + heading[2], "title_agrees": key == expected}
    return authority, boundary, title_key(start[1])


def recover_scheduled(row, work, source, titles, effect):
    item, subject = row["authority"], row["subject"]
    file = work / (item.replace("/", "-") + ".pdf")
    pages = subprocess.check_output(["pdftotext", "-layout", str(file), "-"], text=True).split("\f")
    authority, boundary, own = scheduled_row(pages, item, subject, titles[subject])
    require(own == titles[item], f"The Northern Ireland print title differs for {item}")
    if not authority["title_agrees"]:
        row["identity_review"] = {"issue": "shortened_table_title", "citation": authority["citation"],
                                  "catalogue_key": titles[subject]}
    row["publisher_address_label"] = effect["affecting_label"]
    row["publisher_addresses"] = [ref["path"] for ref in effect["affecting_refs"]]
    if authority["heading_article"] != authority["governing_clause"]:
        row["address_review"] = "printed_schedule_points_to_different_article"
    elif not row["publisher_addresses"]:
        row["address_review"] = "publisher_omitted_address"
    original = {**source, "scope": "printed_article_and_schedule",
                "pages": sorted({1, authority["governing_page"], authority["heading_page"], authority["page"]})}
    return authority, boundary, original
