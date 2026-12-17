import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"68", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"69", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"7", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"70", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"71", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"72", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Not prin…", true, []⟩,
  ⟨"75", "Restrict…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Stock Ex…", false, []⟩,
  ⟨"77", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"8", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"80", "Herring …", false, []⟩,
  ⟨"81", "Not prin…", true, []⟩,
  ⟨"82", "Coroners…", false, []⟩,
  ⟨"83", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"84", "Urban Cl…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Roads (C…", true, ["- rev. 198…"]⟩,
  ⟨"86", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"87", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"89", "Matrimon…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Not prin…", true, []⟩,
  ⟨"90", "Crown Co…", false, ["Arrangem…", "Forms 5 …", "Rule 2 a…", "Rule 3 a…", "Rule 12 …", "Rule 20 …", "Rule 32 …", "Rule 34 …", "Rule 36 …", "Rule 36A…", "Rule 44 …", "Rule 44A…", "Rules 44…", "Rule 44B…", "Rule 44C…", "Rule 44E…", "Rule 44F…", "Rule 44G…", "Rule 44P…", "Rule 46 …", "Rules 47…", "Rule 47A…", "Rule 47B…", "Rule 48 …", "Rule 54 …", "Rule 55 …", "Rule 58 …", "Rules 58…", "Rules 60…", "Rule 61 …", "Rule 62A…", "Rule 62B…", "Rules 62…", "Rule 62O…", "Rule 62P…", "Rule 62Q…", "Rules 66…", "Rule 74 …", "Rule 75 …", "Rule 76 …", "Rules 76…", "Rule 78 …", "Rule 79 …", "Rule 82 …", "Rule 83 …", "Rule 84 …", "Rule 86 …", "Rule 87 …", "Rule 90 …", "Rule 91 …", "Rule 96 …", "Rule 97 …", "Rule 100…", "Rule 101…", "Rule 102…", "Rule 103…", "Rule 105…", "Pt. V re…", "Pt. VII …", "Pt. VIII…", "Pt. IX r…", "Pt. IX a…", "Pt. X in…", "Pt. XI a…", "Pt. XI T…", "Sch. am.…", "Sch. For…"]⟩,
  ⟨"91", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Social S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"93", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"94", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Bulk Mil…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Social S…", false, ["Am. - 19…", "Reg. 8 r…"]⟩,
  ⟨"98", "Social S…", false, ["Am. - 19…", "Reg. 5 r…"]⟩,
  ⟨"99", "Matrimon…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["68", "69", "7", "70", "71", "72", "73", "75", "76", "77", "78", "79", "8", "80", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent] := by decide +kernel
