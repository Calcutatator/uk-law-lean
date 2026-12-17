import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"78", "Firefigh…", false, ["Pt. 12 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3 i…", "Reg. 15 …", "Reg. 27 …", "Reg. 60 …", "Reg. 68 …", "Reg. 70 …", "Reg. 73 …", "Reg. 74 …", "Reg. 77 …", "Reg. 79A…", "Reg. 85 …", "Reg. 86 …", "Reg. 91 …", "Reg. 94 …", "Reg. 101…", "Reg. 104…", "Reg. 121…", "Reg. 149…", "Reg. 160…", "Reg. 161…", "Reg. 163…", "Reg. 164…", "Reg. 165…", "Reg. 168…", "Reg. 173…", "Reg. 179…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"79", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"8", "Firefigh…", false, []⟩,
  ⟨"80", "Employer…", true, ["- rev. 201…"]⟩,
  ⟨"81", "Public S…", false, ["Reg. 9A …"]⟩,
  ⟨"82", "Rates (S…", true, ["- rev. 202…"]⟩,
  ⟨"83", "Rates (T…", false, []⟩,
  ⟨"84", "Planning…", false, ["Sch. am.…"]⟩,
  ⟨"85", "Planning…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 19 …", "Reg. 20 …", "Sch. 3 a…"]⟩,
  ⟨"86", "Work and…", false, []⟩,
  ⟨"87", "Paternit…", false, []⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Statutor…", false, []⟩,
  ⟨"9", "New Fire…", false, []⟩,
  ⟨"90", "Social S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Sch. 2 a…"]⟩,
  ⟨"91", "Statutor…", false, []⟩,
  ⟨"92", "Statutor…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 19 …", "Reg. 20 …", "Reg. 20A…", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …"]⟩,
  ⟨"93", "Shared P…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 32 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Sch. am.…", "Sch. app…"]⟩,
  ⟨"94", "Statutor…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 40 …", "Sch. am.…", "Sch. app…"]⟩,
  ⟨"95", "Maternit…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"96", "Statutor…", false, []⟩,
  ⟨"97", "Employme…", false, []⟩,
  ⟨"98", "Shared P…", false, []⟩,
  ⟨"99", "Statutor…", false, []⟩
]
private def catalogueNumbers : List String := ["78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
